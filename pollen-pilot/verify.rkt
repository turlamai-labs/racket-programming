#lang racket/base
(require racket/file racket/list racket/path racket/string folio/publication "book-directory.rkt")
(provide verify-book)

;; Chapter numbers are public URL components and must stay in their original volumes.
(define volumes
  '(("part-1" 1 5)
    ("part-2" 6 13)
    ("part-3" 14 22)
    ("part-4" 23 26)
    ("part-5" 27 34)
    ("part-6" 35 42)
    ("part-7" 43 60)
    ("appendix" 1 6)))
(define chapter-routes
  (cons "book/preface/"
        (append-map
         (lambda (volume)
           (for/list ([chapter (in-inclusive-range (cadr volume) (caddr volume))])
             (format "book/~a/chapter/~a/" (car volume) chapter)))
         volumes)))
(define sitemap-routes
  (append (list "") (map (lambda (volume) (format "book/~a/" (car volume))) volumes)
          chapter-routes))

(define (verify-book root entries)
  (check (equal? chapter-routes (map (lambda (entry) (hash-ref entry 'url)) entries))
         "Chapter order or public routes changed")
  (for ([route (in-list sitemap-routes)])
    (check (file-exists? (build-path root (string-append route "index.html")))
           "Missing published route /~a" route))
  (define urls (regexp-match* #px"<loc>([^<]+)</loc>"
                              (file->string (build-path root "sitemap.xml"))
                              #:match-select cadr))
  (check (equal? urls (map (lambda (route) (string-append "https://racket.jrtx.site/" route))
                           sitemap-routes))
         "Sitemap differs from the published routes")
  (define home (file->string (build-path root "index.html")))
  (define toc (regexp-match #px"(?s:<nav id=\"book-toc\"[^>]*>(.*?)</nav>)" home))
  (check (and toc (equal? (cadr toc) (book-directory entries)))
         "Homepage directory differs from canonical volume order")
  (define links (regexp-match* #px"href=\"([^\"]+)\"" (cadr toc) #:match-select cadr))
  (check (equal? links chapter-routes)
         "Homepage directory must link every chapter exactly once in reading order")
  (check (= 8 (length (regexp-match* #rx"<details>" (cadr toc))))
         "Homepage must have exactly seven volumes and one appendix")
  (check (not (regexp-match? #px"五大知识部分|生态库选修索引|按原章节顺序阅读" home))
         "Retired homepage navigation reappeared")
  ;; Folio checks the legacy heading anchors named by the manifest.
  (for ([entry (in-list entries)])
    (define slug (hash-ref entry 'slug))
    (define html (file->string (build-path root slug "index.html")))
    (check (string-contains? html (string-append "data-slug=\"" slug "\""))
           "Missing explicit route identity for ~a" slug))
  (check (file-exists? (build-path root "404.html")) "Missing recovery page"))
