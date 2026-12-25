#lang racket/base
;; Run explicit, self-contained teaching examples from the actual book.
;; Every entry names a chapter, an example, and the text that identifies each
;; of its ```racket blocks; a multi-file entry also names the files to write
;; and the module to run.
(require racket/file racket/format racket/list racket/path racket/string racket/system)

(define root (simplify-path (build-path (find-system-path 'run-file) 'up 'up)))
(define timeout-seconds 30)

(define manifest
  (list
   (list "appendix/6" "counter-state-view" '("(define (counter-step state event)"))
   (list 24 "event-results" '("(define (await-message timeout evt)"))
   (list 25 "event-state-machine" '("(struct transition-ok (state)"))
   (list 36 "continuation-state" '("(define state-tag (make-continuation-prompt-tag 'state-demo))"))
   (list 40 "promise-kinds" '("(define uncached (delay/name (next-value)))"))
   (list 41 "strict-json-dsl" '("(define (eval-json/strict expr)"))
   (list 14 "recursion-invariant" '("(define (sum-to/checked n)"))
   (list 15 "partial-application" '("(define left10 (curry difference 10))"))
   (list 16 "binding-rules" '("(define outer-x 10)"))
   (list 20 "church-boolean" '("(define (church-if/force p then-thunk else-thunk)"))
   (list 6 "evaluation-order" '("(define (record! value)"))
   (list 7 "equality" '("(define text-a (string-copy"))
   (list 7 "crc8-reference" '("(define (crc8-reference data)"))
   (list 8 "list-boundaries" '("(define extended (cons 1 tail))"))
   (list 11 "datum-and-eval" '("(define datum (read (open-input-string"))
   (list 12 "safe-composition" '("(define (parse-inc/safe text)"))
   (list 13 "list-combinators" '("(check-equal? (foldl - 0 '(1 2 3))"))
   (list 35 "syntax-context" '("(define form #'(+ 1 2))"))
   (list 35 "macro-semantics"
         '("(define-syntax-rule (my-or a b)\n  (let ([tmp a]) (if tmp tmp b)))"))
   (list 23 "task-title-validation" '("(define (parse-task-title raw)"))
   (list 24 "worker-messages" '("(define (run-worker-demo)"))
   (list 24 "shared-counter" '("(define (count-with-workers)"))
   (list 26 "port-streams" '("(define (read-two-lines)"))
   (list 26 "task-json-file" '("(define (read-tasks in)"))
   (list 10 "task-function-design"
         '("(define (complete-task t)" "(define (reopen-task t)"))
   (list 10 "lexical-scope" '("(define (call-with-offset offset)"))
   (list 13 "for-list" '("(define (double-evens/for xs)"))
   (list 7 "data-collections" '("(define readings (vector"))
   (list 9 "first-task-model" '("(struct task (id title done?)" "(define second-task (task 2"))
   (list 22 "mini-interpreter"
         '("(struct num (value)" "(struct bool (value)" "(define (parse datum)" "(module+ test"))
   (list 25 "traffic-light" '("(define (duration state)" "(module+ test"))
   (list 38 "module-entry" '("(provide twice)"))
   (list 14 "tail-recursion" '("(define (reverse-tail lst)"))
   (list 17 "multiple-values" '("(define (division-summary n d)"))
   (list 19 "pattern-matching" '("(require rackunit)"))
   (list 20 "lambda-calculus"
         '("(struct Var (name))" "(define (free-in? name expr)" "(define (step expr)" "(module+ test"))
   (list 21 "fixed-point" '("(module+ test"))
   (list 23 "exceptions" '("(define (safe-divide n d)"))
   (list 24 "custodian" '("(define parent (make-custodian))"))
   (list 27 "class-state" '("(define counter%"))
   (list 29 "task-state" '("(define milk" "(define (reopen t)"))
   (list 36 "generator" '("(define g\n  (generator ()"))
   (list 36 "dynamic-wind" '("(make-continuation-prompt-tag 'wind-demo)"))
   (list 37 "generator-state" '("(define sample"))
   (list 40 "promise-cache" '("(define failures 0)"))
   (list 43 "print-roundtrip" '("(define original"))
   (list 47 "raco-entry" '("(define (double n)"))
   (list 51 "port-validation" '("(define (string->safe-port-number" "(module+ test"))
   (list 52 "sqlite-rollback" '("(check-exn exn:fail:sql?"))
   (list 54 "http-response" '("(define (missing)"))
   (list 57 "xexpr-escape" '("(define (items xs)"))
   (list 59 "task-model" '("(define (add-task tasks title)"))))

;; (chapter name ((file anchors) ...) entry [expected stdout]). Without an
;; expected output the entry runs with `raco test`; with one, `racket` runs it
;; and its standard output must match.
(define multi
  (list
   (list 38 "module-instance"
         '(("shared-counter.rkt" "(provide next-count! current-count)")
           ("module-instance-test.rkt" "(prefix-in a: \"shared-counter.rkt\")"))
         "module-instance-test.rkt")
   (list 39 "include-context"
         '(("expression.rkti" "(+ x 1)")
           ("include-test.rkt" "(let ([x 10]) (include \"expression.rkti\"))"))
         "include-test.rkt")
   (list 38 "phase-imports"
         '(("phase-helper.rkt" "(provide twice-number)")
           ("phase-demo.rkt" "(define-syntax (twice-literal stx)"))
         "phase-demo.rkt")
   (list 46 "typed-task-boundary"
         '(("typed-task.rkt" "(struct typed-task ([id : Positive-Integer]")
           ("typed-task-test.rkt" "(require rackunit \"typed-task.rkt\")"))
         "typed-task-test.rkt")
   (list 46 "typed-task-rejection"
         '(("typed-task.rkt" "(struct typed-task ([id : Positive-Integer]")
           ("typed-task-bad.rkt" "(complete-typed-task 42)")
           ("typed-rejection-test.rkt" "(define-runtime-path bad-module"))
         "typed-rejection-test.rkt")
   (list 13 "task-core-module"
         '(("task-core.rkt" "(provide (struct-out task)")
           ("task-core-test.rkt" "(require rackunit \"task-core.rkt\")"))
         "task-core-test.rkt")
   (list 18 "case-lambda-contract"
         '(("report.rkt" "(define report-cost")
           ("report-test.rkt" "(require rackunit \"report.rkt\")"))
         "report-test.rkt")
   (list 46 "module-contract"
         '(("temperature.rkt" "(define (celsius->fahrenheit c)")
           ("temperature-test.rkt" "(require rackunit \"temperature.rkt\")"))
         "temperature-test.rkt")
   (list 42 "local-language"
         '(("hello.rkt" "(define-syntax-rule (hello-module-begin")
           ("main.rkt" "#lang s-exp \"hello.rkt\""))
         "main.rkt" "你好\n世界\n(+ 1 2)\n")))

(define (part-of chapter)
  (cond [(<= chapter 5) 1] [(<= chapter 13) 2] [(<= chapter 22) 3]
        [(<= chapter 26) 4] [(<= chapter 34) 5] [(<= chapter 42) 6] [else 7]))

(define (source chapter)
  (if (string? chapter)
      (build-path root "content" (string-append chapter ".mdx"))
      (build-path root "content" (format "part-~a" (part-of chapter))
                  (format "~a.mdx" chapter))))

;; Blocks of a chapter, with line endings normalized as in the repository.
(define (racket-blocks file)
  (regexp-match* #px"(?m:^```racket[ \t]*\r?\n(?s:(.*?))^```[ \t]*\r?$)"
                 (regexp-replace* #rx"\r\n" (file->string file) "\n")
                 #:match-select cadr))

;; The one block of the chapter that carries the text.
(define (snippets blocks anchor)
  (define matches (filter (lambda (block) (string-contains? block anchor)) blocks))
  (unless (= 1 (length matches)) (error 'book-examples "Expected one block for anchor: ~a" anchor))
  (car matches))

;; Runs a command in `directory` and returns its status, output and error
;; text as bytes; a command that runs past the timeout is killed and yields #f.
;; The streams go through files, which Racket subprocess accepts directly.
(define (run program arguments directory)
  (define out-file (build-path directory "example.stdout"))
  (define err-file (build-path directory "example.stderr"))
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
                process)))))))
  (define done (make-channel))
  (thread (lambda () (subprocess-wait process) (channel-put done #t)))
  (define finished (sync/timeout timeout-seconds done))
  (define result
    (and finished
         (list (subprocess-status process)
               (file->bytes out-file) (file->bytes err-file))))
  (custodian-shutdown-all custodian)
  result)

(define (execute program arguments directory expected)
  (define result (run program arguments directory))
  (unless result (error 'book-examples "~a timed out" program))
  (define status (list-ref result 0))
  (define stdout (list-ref result 1))
  (define stderr (list-ref result 2))
  (write-bytes stdout)
  (write-bytes stderr (current-error-port))
  (unless (= 0 status) (error 'book-examples "raco test exited ~a" status))
  (when expected
    (define output (bytes->string/utf-8 (regexp-replace* #"\r\n" stdout "\n")))
    (unless (string=? output expected)
      (error 'book-examples "Unexpected language output: ~s" output))))

;; One ```racket file, assembled from the blocks an entry anchors, tested with raco.
(define (single-example chapter name anchors temp)
  (define blocks (racket-blocks (source chapter)))
  (define text (string-join (map (lambda (anchor) (snippets blocks anchor)) anchors) "\n"))
  (unless (string-prefix? text "#lang ") (error 'book-examples "Example lacks #lang"))
  (define folder (make-temporary-file (string-append name "-~a") 'directory temp))
  (define file (build-path folder (string-append name ".rkt")))
  (display-to-file text file)
  (execute (find-executable-path "raco") (list "test" (file-name-from-path file)) folder #f))

;; Several files that a book example spreads over modules.
(define (multi-example chapter name files entry expected temp)
  (define blocks (racket-blocks (source chapter)))
  (define folder (make-temporary-file (string-append name "-~a") 'directory temp))
  (for ([spec (in-list files)])
    (display-to-file
     (string-join (map (lambda (anchor) (snippets blocks anchor)) (cdr spec)) "\n")
     (build-path folder (car spec))))
  (if expected
      (execute (find-executable-path "racket") (list entry) folder expected)
      (execute (find-executable-path "raco") (list "test" entry) folder #f)))

(define temp (make-temporary-file "racket-book-~a" 'directory))
(define results
  (dynamic-wind
    void
    (lambda ()
      (for/list ([example (in-list (append manifest multi))])
        (define chapter (first example))
        (define name (second example))
        (define ok
          (with-handlers ([exn:fail?
                           (lambda (e)
                             (eprintf "[book-examples] FAIL chapter ~a: ~a: ~a\n"
                                      chapter name (exn-message e))
                             #f)])
            (if (= 3 (length example))
                (single-example chapter name (third example) temp)
                (multi-example chapter name (third example) (fourth example)
                               (and (= 5 (length example)) (fifth example)) temp))
            #t))
        (when ok (printf "[book-examples] PASS chapter ~a: ~a\n" chapter name))
        ok))
    (lambda () (delete-directory/files temp))))
(define failed (count not results))
(printf "[book-examples] ~a passed, ~a failed, ~a selected examples\n"
        (- (length results) failed) failed (length results))
(unless (zero? failed) (exit 1))
