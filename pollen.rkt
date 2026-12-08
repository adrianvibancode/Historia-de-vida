#lang racket/base

; pollen.rkt — etiquetas de "Historia de vida" (Pollen + Racket)
; Cada etiqueta es una función de Racket: la semántica del documento es código
; que tú escribes. Si cambias lo que hace una etiqueta, cambia el significado
; de todo el documento.

(require pollen/tag)

(provide (all-defined-out))

; root: envuelve el contenido del documento. Pollen ya pone su propia
; envoltura <html><head><body> al renderizar, así que root solo devuelve
; el cuerpo (si root también emitiera <html>, el documento saldría anidado).
(define (root . elems)
  `(main ,@elems))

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
