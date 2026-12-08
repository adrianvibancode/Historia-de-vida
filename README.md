# Historia de vida

**Proyecto de legado**

Este repositorio guarda la historia de vida de Adrian Vibanco Rosales: su autobiografía,
convertida en un proyecto de programación, y la base de datos con su línea de tiempo,
personas, lugares y verificación de continuidad.

El documento central es la autobiografía (1997–2025), escrita originalmente en Word
(`Autobiografia_2025.pdf`, 28 páginas). Aquí se reconstruye con **Pollen**, un lenguaje
de publicación programable, para que el texto no sea solo un archivo: sea un programa
que entiende su propia estructura.

## Contenido

| Archivo | Descripción |
| --- | --- |
| `Historia_de_vida.md` | Base de datos: línea de tiempo 1997–2025, personas, lugares, verificación de continuidad, preguntas pendientes y apuntes de vida. |
| `pollen.rkt` | Definición de las etiquetas del documento. Cada etiqueta es una función de Racket. |
| `capitulo-1997.pm` | Primer capítulo de muestra (nacimiento, 1997) escrito en Pollen. |

## Introducción a Pollen

### ¿Qué es Pollen?

Pollen es un sistema de publicación programable creado por Matthew Butterick, construido
sobre el lenguaje Racket. A diferencia de un procesador de texto tradicional, Pollen no
trabaja con botones ni formato visual directo: el documento se escribe como texto con
etiquetas, y un programa lo convierte en su salida final (HTML, PDF, entre otros).

### La idea central: el documento es un programa

En Pollen, un documento es un programa en Racket. Las etiquetas no son adornos: son
funciones. Cada etiqueta define qué significa una parte del documento y cómo se
presenta. La semántica —qué es un capítulo, qué es un año, qué es un evento— vive en
el código que define esas etiquetas, no en el programa que renderiza.

Ejemplo: la etiqueta `year` se define en `pollen.rkt` así:

```racket
(define (year y . elems)
  `(section ((class "year")) (h2 ,y) ,@elems))
```

Recibe el año y su contenido, y produce el HTML correspondiente. Si la presentación de
todos los años debe cambiar, se modifica una sola función y el cambio se aplica a todo
el documento. El contenido y su significado quedan separados de su presentación.

### Sintaxis básica

Un archivo Pollen (`.pm`) comienza con la línea `#lang pollen`. El texto se escribe de
forma normal y las etiquetas se marcan con el rombo `◊` (U+25CA):

```
◊chapter{Un nacimiento inesperado}

◊year{1997}

Nací el 16 de mayo de 1997 en la ciudad de Pachuca, Hidalgo...
```

Las etiquetas pueden anidarse y combinarse como funciones, aceptar atributos
(`◊etiqueta[#:atributo "valor"]{...}`) y ejecutar código Racket directamente en el
texto (`◊(...)`).

### Etiquetas de este proyecto

| Etiqueta | Uso | Define |
| --- | --- | --- |
| `root` | Automática | Envuelve el documento completo en HTML. |
| `chapter` | `◊chapter{Título}` | Un capítulo del libro. |
| `year` | `◊year{1997}` | El año de una sección, con su contenido. |
| `note` | `◊note{...}` | Una nota al margen o aclaración. |

Para añadir un capítulo, crea un archivo `capitulo-XXXX.pm` con `#lang pollen` en la
primera línea y escribe con estas etiquetas.

### Flujo de trabajo

1. Escribe o edita los archivos `.pm`.
2. Previsualiza con el servidor de proyecto (`raco pollen start`) en el navegador.
3. Genera la salida final con `raco pollen render`.

### Por qué Pollen para este proyecto

La autobiografía ya tiene una estructura real: capítulos por año, eventos, personas y
lugares. En Pollen, cada uno de esos elementos puede ser una etiqueta con significado
(`◊evento{}`, `◊persona{}`, `◊lugar{}`), y desde las mismas definiciones se pueden
generar el libro en HTML, un índice automático o una línea de tiempo. El documento
"sabe" qué es cada cosa, y ese conocimiento es código, no formato.

## Instalación

1. Descarga e instala Racket (incluye DrRacket) desde https://racket-lang.org/ y agrega
   Racket al PATH.
2. Instala Pollen:

   ```sh
   raco pkg install pollen
   ```

3. Verifica la instalación:

   ```sh
   raco pollen test
   ```

   Debe responder: `raco pollen is installed correctly`

## Uso

Desde la raíz del repositorio:

- Previsualizar en el navegador:

  ```sh
  raco pollen start
  ```

- Generar el HTML final:

  ```sh
  raco pollen render
  ```

## Fuente

Autobiografía original: `Autobiografia_2025.pdf` (28 páginas, ~10,921 palabras, Word).
La base de datos `Historia_de_vida.md` documenta la línea de tiempo, las personas, los
lugares y las preguntas pendientes de verificación.

## Estado

Documento vivo: las preguntas pendientes se resuelven con las respuestas del autor y la
línea de tiempo se corrige y se amplía con cada capítulo convertido a Pollen.
