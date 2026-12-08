#lang racket/base

; pollen.rkt — etiquetas de "Historia de vida" (Pollen + Racket)
; Cada etiqueta es una función de Racket: la semántica del documento es código
; que tú escribes. Si cambias lo que hace una etiqueta, cambia el significado
; de todo el documento.

(require pollen/tag
         racket/list
         racket/string)

(provide (all-defined-out))

; root: envuelve el contenido del documento. Pollen ya pone su propia
; envoltura <html><head><body> al renderizar, así que root solo devuelve
; el cuerpo (si root también emitiera <html>, el documento saldría anidado).
(define (root . elems)
  `(main ,@elems))

(define (home . elems)
  `(div ((class "home")) ,@elems))

(define (hero . elems)
  `(header ((class "home-hero")) ,@elems))

(define (eyebrow . elems)
  `(p ((class "eyebrow")) ,@elems))

(define (home-intro . elems)
  `(p ((class "home-intro")) ,@elems))

(define (home-meta . elems)
  `(div ((class "home-meta")) ,@elems))

(define (home-action href . elems)
  `(a ((class "hero-action") (href ,href)) ,@elems))

(define (meta-item . elems)
  `(span ((class "meta-item")) ,@elems))

(define (section-heading . elems)
  `(header ((class "section-heading")) ,@elems))

(define (section-title . elems)
  `(h2 ((class "section-title")) ,@elems))

(define (chapter-grid . elems)
  `(nav ((class "chapter-grid") (aria-label "Capítulos por año")) ,@elems))

(define (chapter-search)
  `(label ((class "chapter-search") (for "chapter-search-input"))
     (span "Buscar por edad, persona, lugar o tema")
     (input ((id "chapter-search-input")
             (type "search")
             (placeholder "Ej. 14 años, Norma, música, salud")
             (autocomplete "off")))))

(define (chapter-filters . elems)
  `(div ((class "chapter-filters")
         (role "group")
         (aria-label "Filtrar capítulos por etapa de vida"))
     ,@elems))

(define (chapter-filter stage selected . elems)
  `(button ((class "filter-chip")
            (type "button")
            (data-stage ,stage)
            (aria-pressed ,selected))
     ,@elems))

(define (chapter-count . elems)
  `(p ((class "chapter-count") (id "chapter-count") (aria-live "polite")) ,@elems))

(define (chapter-index-status . elems)
  `(p ((class "chapter-index-status")
       (id "chapter-index-status")
       (aria-live "polite"))
     ,@elems))

(define (no-results . elems)
  `(p ((class "no-results") (id "chapter-empty") (hidden "hidden")) ,@elems))

(define (chapter-link href year age stage tags . elems)
  (define tag-list (string-split tags "|"))
  (define visible-tags (take tag-list (min 3 (length tag-list))))
  `(a ((class "chapter-card")
       (href ,href)
       (data-year ,year)
       (data-age ,age)
       (data-stage ,stage)
       (data-tags ,tags))
      (span ((class "card-year")) ,year)
      (span ((class "card-age"))
            ,age ,(if (string=? age "1") " año · " " años · ") ,stage)
      (span ((class "card-title")) ,@elems)
      (span ((class "card-tags"))
            ,@(for/list ([tag (in-list visible-tags)])
                `(span ((class "card-tag")) ,tag)))
      (span ((class "card-arrow") (aria-hidden "true")) "→")))

(define (home-footer . elems)
  `(footer ((class "home-footer")) ,@elems))

; chapter: capítulo principal (ej. "Un nacimiento inesperado").
(define (chapter . elems)
  `(section ((class "chapter")) (h1 ,@elems)))

; year: año del capítulo, con su contenido debajo.
(define (year y . elems)
  `(section ((class "year")) (h2 ,y) ,@elems))

; note: nota al margen / aclaración.
(define (note . elems)
  `(aside ((class "note")) ,@elems))

; Etiquetas semánticas para eventos y entidades de la línea de vida.
(define (evento . elems)
  `(article ((class "evento")) ,@elems))

(define (fecha iso . elems)
  `(time ((class "fecha") (datetime ,iso)) ,@elems))

(define (categoria . elems)
  `(span ((class "categoria")) ,@elems))

(define (estado tipo . elems)
  `(span ((class "estado") (data-estado ,tipo)) ,@elems))

(define (persona . elems)
  `(strong ((class "persona")) ,@elems))

(define (animal . elems)
  `(span ((class "animal")) ,@elems))

(define (lugar . elems)
  `(span ((class "lugar")) ,@elems))

(define (frase . elems)
  `(q ((class "frase")) ,@elems))

(define (institucion . elems)
  `(span ((class "institucion")) ,@elems))

(define (obra . elems)
  `(cite ((class "obra")) ,@elems))

(define (logro . elems)
  `(strong ((class "logro")) ,@elems))

(define (link href . elems)
  `(a ((href ,href)) ,@elems))
