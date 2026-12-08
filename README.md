# Historia-de-vida
Proyecto de legado

Base de datos de mi historia de vida: línea de tiempo 1997–2025, personas, lugares y
verificación de continuidad, a partir de mi autobiografía.

## Contenido

- `Historia_de_vida.md` — línea de tiempo, personas, lugares, verificación de
  continuidad, preguntas pendientes y apuntes de vida.
- `pollen.rkt` + `capitulo-1997.pm` — arranque del proyecto en Pollen (Racket): un
  procesador de texto donde cada etiqueta es una función y la semántica del documento
  es código.

## Fuente

`Autobiografia_2025.pdf` (28 páginas, ~10,921 palabras, hecha en Word).

## Pollen: cómo probarlo

1. Instala Racket (https://racket-lang.org/) y agrega Racket al PATH.
2. `raco pkg install pollen`
3. Verifica: `raco pollen test`
4. Desde esta carpeta: `raco pollen start` (previsualiza en el navegador) o
   `raco pollen render` (genera el HTML).

## Nota

Es un documento vivo: las preguntas pendientes se van resolviendo con mis respuestas y
la línea de tiempo se corrige y se amplía.
