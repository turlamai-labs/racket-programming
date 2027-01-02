#lang racket/base
;; Real loopback transport smoke, separate from synthetic handler tests.
;; A synthetic token and a seeded task identify the server this script starts
;; on the teaching port; the port is probed first so a reader's own service is
;; never used or stopped.
(require json racket/file racket/format racket/list racket/port racket/string racket/system racket/tcp)

(define here (simplify-path (build-path (find-system-path 'run-file) 'up)))
(define port-number 8766)
(define token (format "smoke-~a-~a" (current-inexact-milliseconds) (random 1000000)))
(define temp (make-temporary-file "taskbook-http-~a" 'directory))
(define db (build-path temp "tasks.sqlite"))
(define log-file (build-path temp "server.log"))
(define server #f)
(define server-dead (make-channel))

;; Runs a command in `directory` and returns its status, output and error
;; text; a command that runs past the timeout is killed and yields #f.
(define (run program arguments directory [timeout-seconds 15])
  (define out-file (build-path temp "command.stdout"))
  (define err-file (build-path temp "command.stderr"))
  (define custodian (make-custodian))
  (define process
    (parameterize ([current-custodian custodian] [current-directory directory])
      (call-with-output-file* out-file
        (lambda (out)
          (call-with-output-file* err-file
            (lambda (err)
              (let-values ([(process out-result child-in err-result)
                            (apply subprocess out #f err program arguments)])
                (close-output-port child-in)
                process))
            #:exists 'truncate/replace))
        #:exists 'truncate/replace)))
  (define done (make-channel))
  (thread (lambda () (subprocess-wait process) (channel-put done #t)))
  (define finished (sync/timeout timeout-seconds done))
  (define result
    (and finished
         (list (subprocess-status process)
               (file->bytes out-file) (file->bytes err-file))))
  (custodian-shutdown-all custodian)
  result)

(define (cli . args)
  (define result (run (find-executable-path "racket") (list* "cli.rkt" db args) here))
  (unless result (error 'http-smoke "CLI timed out: ~a" args))
  (define status (list-ref result 0))
  (define out (list-ref result 1))
  (define err (list-ref result 2))
  (unless (zero? status) (error 'http-smoke "CLI failed (~a): ~a" status (bytes->string/utf-8 err)))
  (bytes->string/utf-8 out))

(struct response (status headers body) #:transparent)

;; Each request gets a few seconds, as a reader's browser would.
(define (within-timeout thunk)
  (define custodian (make-custodian))
  (define outcome (make-channel))
  (parameterize ([current-custodian custodian])
    (thread (lambda ()
              (channel-put outcome
                           (with-handlers ([exn:fail? (lambda (e) (list 'error e))])
                             (list 'ok (thunk)))))))
  (define result (sync/timeout 3 outcome))
  (custodian-shutdown-all custodian)
  (unless result (error 'http-smoke:timeout "request timed out"))
  (if (eq? (car result) 'ok) (cadr result) (raise (cadr result))))

;; Connection refusals and timeouts are retried while the server starts;
;; a malformed response is a failure.
(define (retry? e)
  (or (exn:fail:network? e)
      (regexp-match? #rx"http-smoke:timeout" (exn-message e))))

(define (header-value headers name)
  (cond [(assoc (string-downcase name) headers) => cdr] [else #f]))

;; Speaks HTTP/1.1 over a loopback TCP connection and closes it after one
;; response, so no proxy or library stands between the test and the server.
(define (request path #:method [method "GET"] #:body [body #f]
                 #:authorized [authorized #t] #:json [json? #t])
  (define headers
    (append (if authorized (list (format "Authorization: Bearer ~a" token)) '())
            (if (and body json?) '("Content-Type: application/json") '())))
  (within-timeout
   (lambda ()
     (define-values (in out) (tcp-connect "127.0.0.1" port-number))
     (dynamic-wind
       void
       (lambda ()
         (fprintf out "~a ~a HTTP/1.1\r\nHost: 127.0.0.1:~a\r\nConnection: close\r\n"
                  method path port-number)
         (for ([header (in-list headers)]) (fprintf out "~a\r\n" header))
         (when body (fprintf out "Content-Length: ~a\r\n" (string-length (bytes->string/utf-8 (string->bytes/utf-8 body)))))
         (fprintf out "\r\n")
         (when body (write-bytes (string->bytes/utf-8 body) out))
         (flush-output out)
         (define status-line (read-line in 'return-linefeed))
         (unless (and (string? status-line) (regexp-match? #px"^HTTP/1\\.[01] " status-line))
           (error 'http-smoke "Malformed status line: ~s" status-line))
         (define headers-out
           (for/fold ([acc '()]) ([line (in-producer (lambda () (read-line in 'return-linefeed)) #f)])
             #:break (or (eof-object? line) (string=? line ""))
             (define m (regexp-match #px"^([^:]+):[ \t]*(.*)$" line))
             (cons (cons (string-downcase (cadr m)) (string-trim (caddr m))) acc)))
         (define text (port->bytes in))
         (unless (regexp-match? #px"^application/json" (or (header-value headers-out "Content-Type") ""))
           (error 'http-smoke "Missing JSON content type for ~a" path))
         (unless (equal? "no-store" (header-value headers-out "Cache-Control"))
           (error 'http-smoke "Missing no-store cache policy for ~a" path))
         (response (string->number (second (string-split status-line)))
                   headers-out
                   (if (bytes=? text #"") (json-null) (with-input-from-bytes text read-json))))
       (lambda ()
         (close-input-port in)
         (close-output-port out))))))

(define (expect path #:method [method "GET"] #:body [body #f]
                #:authorized [authorized #t] #:json [json? #t] status [expected #f])
  (define r (request path #:method method #:body body #:authorized authorized #:json json?))
  (unless (= (response-status r) status)
    (error 'http-smoke "~a: expected ~a, got ~a" path status (response-status r)))
  (cond
    [expected (unless (equal? (response-body r) expected)
                (error 'http-smoke "~a: unexpected body ~s" path (response-body r)))]
    [else (unless (string? (hash-ref (response-body r) 'error #f))
            (error 'http-smoke "~a: expected an error string, got ~s" path (response-body r)))])
  r)

;; Starts the server and returns once it answers with the seeded tasks.
(define (start expected)
  (with-handlers ([exn:fail? (lambda (e)
                               (error 'http-smoke
                                      "Port ~a is busy; refusing to touch a running service" port-number))])
    (define probe (tcp-listen port-number 4 #t "127.0.0.1"))
    (tcp-close probe))
  (set! server-dead (make-channel))
  (set! server
        (parameterize ([current-directory here]
                       [current-environment-variables
                        (environment-variables-copy (current-environment-variables))])
          ;; The server reads its token from the environment.
          (putenv "TASKBOOK_TOKEN" token)
          (call-with-output-file* log-file
            (lambda (out)
              (let-values ([(process out-result child-in err-result)
                            (subprocess out #f out (find-executable-path "racket") "api.rkt" db)])
                (close-output-port child-in)
                process))
            #:exists 'truncate/replace)))
  (thread (lambda () (subprocess-wait server) (channel-put server-dead #t)))
  (define deadline (+ (current-inexact-milliseconds) 30000))
  (let loop ()
    (when (> (current-inexact-milliseconds) deadline)
      (error 'http-smoke "Taskbook HTTP readiness timeout"))
    (when (sync/timeout 0 server-dead)
      (error 'http-smoke "Taskbook server exited before readiness"))
    (define r (with-handlers ([exn:fail? (lambda (e) (if (retry? e) 'retry (raise e)))])
                (request "/tasks")))
    (cond
      [(eq? r 'retry) (sleep 0.2) (loop)]
      [else
       (unless (and (= (response-status r) 200) (equal? (response-body r) expected))
         (error 'http-smoke "Unexpected readiness response ~s" (response-body r)))])))

;; Stops the server and waits for it to exit.
(define (stop)
  (when server
    (define child server)
    (set! server #f)
    (subprocess-kill child #f)
    (unless (sync/timeout 3 server-dead)
      (subprocess-kill child #t)
      (sync/timeout 3 server-dead))))

(define (show-logs)
  (when (file-exists? log-file)
    (define text (bytes->string/utf-8 (file->bytes log-file) #:err-char #\?))
    (unless (string=? "" text)
      (write-string (string-append "\n" (if (> (string-length text) 8000)
                                            (substring text (- (string-length text) 8000))
                                            text))
                    (current-error-port)))))

(define task (hasheq 'id 1 'title (string-append "Read " token) 'done #f))
(define added (hasheq 'id 2 'title "Learn HTTP" 'done #f))
(define completed (hash-set added 'done #t))
(define (snapshot . tasks) (hasheq 'version 1 'tasks tasks))

(define (smoke)
  (cli "init")
  (cli "add" (hash-ref task 'title))
  (start (snapshot task))
  (define unauthorized (expect "/tasks" #:authorized #f 401))
  (unless (equal? "Bearer" (header-value (response-headers unauthorized) "WWW-Authenticate"))
    (error 'http-smoke "Missing Bearer challenge"))
  (expect "/missing" 404)
  (define method (expect "/tasks" #:method "DELETE" 405))
  (unless (equal? "GET, POST" (header-value (response-headers method) "Allow"))
    (error 'http-smoke "Missing Allow header"))
  (expect "/tasks" #:method "POST" #:body "{" 400)
  (expect "/tasks" #:method "POST" #:body "{\"title\":\"ignored\"}" #:json #f 415)
  (expect "/tasks" #:method "POST" #:body (make-string 4097 #\space) 413)
  (expect "/tasks" 200 (snapshot task))
  (expect "/tasks" #:method "POST" #:body "{\"title\":\" Learn HTTP \"}" 201 (snapshot task added))
  (expect "/tasks/2/completion" #:method "POST" #:body "{\"done\":true}" 200 (snapshot task completed))
  (expect "/tasks/99/completion" #:method "POST" #:body "{\"done\":false}" 404)
  (stop)
  (unless (equal? (string->jsexpr (cli "export")) (snapshot task completed))
    (error 'http-smoke "Export after restart differs from the HTTP state"))
  (cli "reopen" "2")
  (start (snapshot task added))
  (expect "/tasks" 200 (snapshot task added))
  (displayln "Taskbook loopback HTTP, CLI and restart smoke passed"))

(with-handlers ([exn:fail? (lambda (e) (show-logs) (raise e))])
  (dynamic-wind
    void
    smoke
    (lambda ()
      (stop)
      (delete-directory/files temp))))
