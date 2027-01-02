#lang racket/base
;; Manuscript, README directory, image and link checks. Exits with status 1
;; when a check fails and reports every failure it can find.
(require racket/file racket/list racket/path racket/set racket/string)

(define root (simplify-path (build-path (find-system-path 'run-file) 'up 'up)))
(define content (build-path root "content"))
(define failures '())

(define (fail message)
  (set! failures (cons message failures))
  (eprintf "[content-check] ~a\n" message))

(define (relative file)
  (path->string (find-relative-path root file)))

(define (chapter-title file)
  (define m (regexp-match #px"(?m:^#\\s+([^\r\n]+?)[ \t]*\r?$)" (file->string file)))
  (and m (string-trim (cadr m))))

(define (chapter-number slug)
  (and (regexp-match? #px"^[1-9][0-9]*$" slug) (string->number slug)))

(define volume-ranges '((1 5) (6 13) (14 22) (23 26) (27 34) (35 42) (43 60)))

;; Main chapters: every file must be a positive number inside its volume.
(define main
  (append-map
   (lambda (part range)
     (define directory (build-path content (format "part-~a" part)))
     (for/list ([entry (in-list (directory-list directory))]
                #:when (regexp-match? #px"[.]mdx?$" (path->string entry)))
       (define slug (path->string (path-replace-extension entry #"")))
       (define number (chapter-number slug))
       (unless (and number (<= (car range) number (cadr range)))
         (fail (format "part-~a: invalid chapter filename ~a; expected ~a–~a"
                       part entry (car range) (cadr range))))
       (hasheq 'part (format "part-~a" part) 'slug slug 'number number
               'title (chapter-title (build-path directory entry)))))
   (range 1 8) volume-ranges))
(set! main (sort main < #:key (lambda (chapter) (hash-ref chapter 'number))))

(define appendix-directory (build-path content "appendix"))
(define appendix
  (for/list ([entry (in-list (directory-list appendix-directory))]
             #:when (regexp-match? #px"[.]mdx?$" (path->string entry)))
    (define slug (path->string (path-replace-extension entry #"")))
    (hasheq 'part "appendix" 'slug slug 'number (chapter-number slug)
            'title (chapter-title (build-path appendix-directory entry)))))
(set! appendix (sort appendix < #:key (lambda (chapter) (hash-ref chapter 'number))))

(unless (and (file-exists? (build-path content "preface.mdx"))
             (chapter-title (build-path content "preface.mdx")))
  (fail "missing preface or its H1 title"))
(when (check-duplicates (map (lambda (chapter) (hash-ref chapter 'number)) main))
  (fail "duplicate chapter number"))
(when (check-duplicates (map (lambda (chapter) (hash-ref chapter 'number)) appendix))
  (fail "duplicate appendix number"))
(for ([article (in-list appendix)])
  (unless (regexp-match? #px"^[1-6]$" (hash-ref article 'slug))
    (fail (format "invalid appendix filename ~a" (hash-ref article 'slug)))))
(unless (= 60 (length main)) (fail (format "expected 60 main chapters, found ~a" (length main))))
(unless (= 6 (length appendix))
  (fail (format "expected 6 appendix articles, found ~a" (length appendix))))
(for ([n (in-range 1 61)])
  (unless (member n (map (lambda (chapter) (hash-ref chapter 'number)) main))
    (fail (format "missing main chapter ~a" n))))
(for ([n (in-range 1 7)])
  (unless (member n (map (lambda (chapter) (hash-ref chapter 'number)) appendix))
    (fail (format "missing appendix article ~a" n))))
(for ([chapter (in-list (append main appendix))])
  (unless (hash-ref chapter 'title)
    (fail (format "missing H1 title in ~a/~a" (hash-ref chapter 'part) (hash-ref chapter 'slug)))))

(define (appendix-heading text)
  (regexp-match-positions #px"(?m:^### (?:Appendix \\(附录\\)|附录)[ \t]*\r?$)" text))

;; Rows of a Markdown table with a number in the first cell.
(define (table-rows text)
  (for/fold ([rows '()] #:result (reverse rows))
            ([m (in-list (regexp-match* #px"(?m:^\\|[ \t]*([0-9]+)[ \t]*\\|[ \t]*(.*?)[ \t]*\\|[ \t]*\r?$)"
                                       text #:match-select values))])
    (define n (string->number (cadr m)))
    (when (assoc n rows) (fail (format "duplicate chapter row ~a" n)))
    (cons (cons n (string-trim (caddr m))) rows)))

(define (chapter-title/ table n)
  (cond [(assoc n table) => cdr] [else #f]))

(for ([filename (in-list '("README.md" "README.zh-CN.md"))])
  (define text (file->string (build-path root filename)))
  (define heading (appendix-heading text))
  (define main-text (if heading (substring text 0 (car (car heading))) text))
  (define rows (table-rows main-text))
  (unless (equal? (map car rows) (map (lambda (chapter) (hash-ref chapter 'number)) main))
    (fail (format "~a: main chapter numbers/order differ from manuscript" filename)))
  (when (string=? filename "README.md")
    (unless (string-contains? text "60 chapters")
      (fail (format "~a: missing 60 chapter summary" filename)))
    (unless (string-contains? text "appendix (6 articles)")
      (fail (format "~a: appendix count is not 6" filename))))
  (cond
    [heading
     (define appendix-text
       (car (string-split (substring text (car (car heading))) #px"\n## ")))
     (define appendix-rows (table-rows appendix-text))
     (unless (equal? (map car appendix-rows)
                     (map (lambda (chapter) (hash-ref chapter 'number)) appendix))
       (fail (format "~a: appendix numbers/order differ from manuscript" filename)))
     (for ([article (in-list appendix)])
       (unless (equal? (chapter-title/ appendix-rows (hash-ref article 'number))
                       (hash-ref article 'title))
         (fail (format "~a: appendix ~a title mismatch: README=~s content=~s" filename
                       (hash-ref article 'number)
                       (chapter-title/ appendix-rows (hash-ref article 'number))
                       (hash-ref article 'title)))))]
    [else (fail (format "~a: missing appendix section" filename))])
  (for ([chapter (in-list main)])
    (unless (equal? (chapter-title/ rows (hash-ref chapter 'number)) (hash-ref chapter 'title))
      (fail (format "~a: chapter ~a title mismatch: README=~s content=~s" filename
                    (hash-ref chapter 'number)
                    (chapter-title/ rows (hash-ref chapter 'number))
                    (hash-ref chapter 'title))))))

;; The bilingual chapter-title checks above cover the canonical book directory.
(for ([filename (in-list '("README.md" "README.zh-CN.md"))])
  (when (regexp-match? #px"Five knowledge areas|五大知识部分"
                       (file->string (build-path root filename)))
    (fail (string-append filename ": retired parallel table of contents"))))

;; Every Markdown source of the manuscript, in path order.
(define (walk directory)
  (sort (find-files (lambda (p) (regexp-match? #px"[.](md|mdx)$" (path->string p))) directory)
        string<? #:key path->string))
(define sources (walk content))

;; Retired framework names may remain in historical anchor compatibility
;; data, not in the published manuscript or the two reader-facing README files.
(for ([file (in-list (append (map (lambda (name) (build-path root name))
                                  '("README.md" "README.zh-CN.md"))
                            sources))])
  (when (regexp-match? #px"(?i:gui-easy|racket/gui/easy)" (file->string file))
    (fail (string-append (relative file) ": retired GUI tutorial reference"))))

(define valid-routes
  (list->set (append (map (lambda (chapter)
                            (format "/book/~a/chapter/~a"
                                    (hash-ref chapter 'part) (hash-ref chapter 'slug)))
                          main)
                     (map (lambda (article)
                            (format "/book/~a/chapter/~a"
                                    (hash-ref article 'part) (hash-ref article 'slug)))
                          appendix))))

;; True when `path` lies inside `directory` after both are simplified.
(define (inside? path directory)
  (define (components p) (explode-path (simplify-path p)))
  (define expected (components directory))
  (define actual (components path))
  (and (>= (length actual) (length expected))
       (equal? (take actual (length expected)) expected)))

(define image-root (build-path root "public" "images"))
(define referenced-images (mutable-set))

(for ([file (in-list sources)])
  (define text (file->string file))
  (for ([m (in-list (regexp-match* #px"!\\[([^\\]\n]*)\\]\\(/images/([^\\s)]+)\\)" text
                                       #:match-select values))])
    (define alt (cadr m))
    (define image (caddr m))
    (set-add! referenced-images image)
    (define asset (simplify-path (build-path image-root image)))
    (unless (and (inside? asset image-root) (file-exists? asset))
      (fail (format "~a: missing image /images/~a" (relative file) image)))
    (when (string=? (string-trim alt) "")
      (fail (format "~a: empty image alt text" (relative file))))
    (void))
  (for ([m (in-list (regexp-match* #px"/book/(part-[0-9]+|appendix)/chapter/([^\\s)\"'#?]+)/?" text
                                       #:match-select values))])
    (define route (format "/book/~a/chapter/~a" (cadr m)
                          (regexp-replace #px"/$" (caddr m) "")))
    (unless (set-member? valid-routes route)
      (fail (format "~a: broken internal chapter link ~a" (relative file) route)))))

;; Repository-relative reader and documentation entry links. Network URLs are
;; deliberately not fetched here; their availability is a separate check.
(for ([name (in-list '("README.md" "README.zh-CN.md" "docs/READING.md" "docs/READING.zh-CN.md"))])
  (define file (build-path root name))
  (define prose
    (regexp-replace* #px"(?ms:^```[^\n]*\n[\\s\\S]*?^```[ \t]*\r?$)" (file->string file) ""))
  (for ([href (in-list (regexp-match* #px"!?\\[[^\\]\n]*\\]\\(([^\\s)]+)\\)" prose #:match-select cadr))])
    (unless (regexp-match? #px"(?i:^[a-z][a-z0-9+.-]*:|[/#])" href)
      (define target
        (simplify-path (build-path (path-only file) (car (string-split href #px"[?#]")))))
      (unless (and (inside? target root) (file-exists? target))
        (fail (format "~a: missing repository-relative target ~a" name href))))))

(define image-files
  (sort (filter (lambda (entry)
                  (and (file-exists? (build-path image-root entry))
                       (regexp-match? #px"(?i:[.](svg|png|jpe?g|webp|gif)$)" (path->string entry))))
                (directory-list image-root))
        string<? #:key path->string))
(printf "[content-check] images: ~a assets, ~a distinct Markdown image references\n"
        (length image-files) (set-count referenced-images))
(for ([asset (in-list image-files)]
      #:unless (set-member? referenced-images (path->string asset)))
  ;; Reported separately; an asset may still be referenced by MDX or site code.
  (eprintf "[content-check] no Markdown image reference: ~a\n" (path->string asset)))

(if (null? failures)
    (printf "[content-check] OK: ~a chapters + ~a appendix articles; README titles and internal chapter links are consistent.\n"
            (length main) (length appendix))
    (exit 1))
