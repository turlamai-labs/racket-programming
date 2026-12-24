#lang racket/base
(require racket/file racket/path racket/list racket/string folio/publication "book-directory.rkt")
(define pilot (publication-root))
(define root "content")
(define legacy-headings (call-with-input-file "pollen-pilot/legacy-headings.rktd" read))
;; Adapt known MDX constructs that the Pollen Markdown parser handles differently.
;; The original source and search index remain untouched.
(define (publication-text text relative)
  (cond
    [(string=? relative "book/part-7/chapter/50")
     ;; List-continuation fences with one leading space are not recognized
     ;; by the current Markdown reader. Publish them as standalone blocks,
     ;; retaining every character of the original example lines.
     (regexp-replace* #px"(?m:^ ([\x60]{3,}[^\r\n]*)$)" text "\\1")]
    [(string=? relative "book/part-7/chapter/58")
     ;; The nested single backtick terminates the inline span prematurely,
     ;; exposing a literal angle bracket to the HTML parser.
     (string-replace text
                     "\x60(ffi-lib <path-or-\x60#f-or-name>)\x60"
                     "``(ffi-lib <path-or-`#f-or-name>)``")]
    [else text]))
(define (stage source relative)
  (markdown-chapter source relative (string-append relative "/")
                    (build-path pilot relative "index.html.pmd")
                    #:publication-text (lambda (text) (publication-text text relative))))
(define entries
  (cons (stage (build-path root "preface.mdx") "book/preface")
        (for*/list ([part (in-list parts)]
                    [file (in-list (sort (filter (lambda (p) (regexp-match? #px"^[0-9]+[.]mdx?$" (path->string p)))
                                                 (directory-list (build-path root part)))
                                         < #:key (lambda (p) (string->number (path->string (path-replace-extension p #""))))))])
          (define slug (path->string (path-replace-extension file #"")))
          (stage (build-path root part file) (string-append "book/" part "/chapter/" slug)))))
(write-chapter-index
 (hasheq 'title "Racket 编程入门" 'id "racket-programming"
         'repository "turlamai-labs/racket-programming" 'branch "master")
 entries)
(for ([entry (in-list entries)])
  (define slug (hash-ref entry 'slug))
  (define prefix (apply string-append (make-list (length (string-split slug "/")) "../")))
  (define template (chapter-template "Racket 编程入门 · 吉人" prefix slug #:icon "/icon.svg"))
  (define anchors
    (apply string-append
           (for/list ([id (in-list (hash-ref legacy-headings slug '()))])
             (format "<span id=\"~a\" aria-hidden=\"true\" style=\"display:block\"></span>\n"
                     (html-escape id)))))
  (display-to-file (string-replace template "◊(->html doc)"
                                   (string-append anchors "◊(->html doc)"))
                   (build-path pilot slug "template.html")))
(call-with-output-file (build-path pilot "index.html")
  (lambda (out)
    (display "<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\"><link rel=\"icon\" href=\"/icon.svg\" type=\"image/svg+xml\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><title>Racket 编程入门 · 吉人</title><link rel=\"stylesheet\" href=\"style.css\"></head><body><main><h1>Racket 编程入门</h1><p>从零基础到独立开发应用</p><p>吉人 著</p><p>从计算的基本思想出发，学习如何使用 Racket 设计程序、理解编程语言，并开发实际应用。</p><h2>目录</h2><label for=\"book-search\">搜索全书</label><input id=\"book-search\" type=\"search\"><p id=\"book-count\" role=\"status\"></p>" out)
    ;; Preserve old homepage fragments without publishing the retired directory.
    (for ([id (in-list '("learning-1" "learning-2" "learning-3" "learning-4" "learning-5" "learning-appendix" "library-index"))])
      (fprintf out "<span id=\"~a\" aria-hidden=\"true\" style=\"display:block\"></span>" id))
    (display "<nav id=\"book-toc\" aria-label=\"章节目录\">" out)
    (display (book-directory entries) out)
    (display "</nav></main><script src=\"chapters.js\" charset=\"utf-8\" defer></script><script src=\"reader.js\" charset=\"utf-8\" defer></script></body></html>" out))
  #:exists 'truncate/replace)

;; Keep original volume landing routes alongside chapter routes.
(for ([part (in-list parts)] [title (in-list part-titles)])
  (define dir (build-path pilot "book" part))
  (make-directory* dir)
  (call-with-output-file (build-path dir "index.html")
    (lambda (out)
      (fprintf out "<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\"><link rel=\"icon\" href=\"/icon.svg\" type=\"image/svg+xml\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><title>~a · Racket 编程入门</title><link rel=\"stylesheet\" href=\"../../style.css\"></head><body data-root=\"../../\"><main><nav><a href=\"../../index.html\">返回全书目录</a></nav><h1>~a</h1><ol>" (html-escape title) (html-escape title))
      (for ([entry (in-list entries)]
            #:when (string-prefix? (hash-ref entry 'slug) (string-append "book/" part "/chapter/")))
        (fprintf out "<li><a href=\"../../~a\">~a</a></li>" (hash-ref entry 'url) (html-escape (hash-ref entry 'title))))
      (display "</ol></main><script src=\"../../chapters.js\" charset=\"utf-8\" defer></script><script src=\"../../reader.js\" charset=\"utf-8\" defer></script></body></html>" out))
    #:exists 'truncate/replace))

;; Preserve the legacy site's discoverability and missing-page recovery.
(call-with-output-file (build-path pilot "sitemap.xml")
  (lambda (out)
    (display "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n" out)
    (for ([route (in-list (append (list "") (map (lambda (part) (string-append "book/" part "/")) parts)
                                 (map (lambda (entry) (hash-ref entry 'url)) entries)))])
      (fprintf out "<url><loc>https://racket.jrtx.site/~a</loc></url>\n" route))
    (display "</urlset>\n" out))
  #:exists 'truncate/replace)
(display-to-file
 "<!doctype html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><title>页面不存在 | Racket 编程入门</title><link rel=\"stylesheet\" href=\"/style.css\"><link rel=\"icon\" href=\"/icon.svg\"></head><body><main><p>404</p><h1>这一页不存在</h1><p>你找的章节可能换了地址，也可能还没写出来。</p><nav><a href=\"/\">回到首页</a> · <a href=\"/book/part-1/chapter/1/\">从第 1 章开始</a></nav></main></body></html>"
 (build-path pilot "404.html") #:exists 'truncate/replace)
