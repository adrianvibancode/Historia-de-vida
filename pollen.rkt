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
