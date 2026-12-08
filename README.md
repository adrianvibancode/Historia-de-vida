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
| `index.html.pm` | Portada e índice anual de capítulos. |
| `index.ptree` | Orden cronológico usado por los enlaces anterior y siguiente. |
| `index.js` | Búsqueda y filtros interactivos del índice. |
| `styles.css` | Estilos adaptables para la portada y los capítulos. |
| `capitulo-1997.html.pm` | Ejemplo de capítulo escrito en Pollen. |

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
| `evento` | `◊evento{...}` | Un evento narrativo como bloque semántico `<article>`. |
| `fecha` | `◊fecha["1997-05-16"]{16 de mayo de 1997}` | Una fecha visible y normalizada en `<time>`. |
| `categoria` | `◊categoria{Familia / salud}` | La categoría del evento. |
| `estado` | `◊estado["confirmado"]{Confirmado}` | El estado del dato, visible y disponible como `data-estado`. |
| `persona` | `◊persona{Herminia Rosales Celedonio}` | Una persona identificada dentro de la narración. |
| `animal` | `◊animal{La Catrina}` | Un animal identificado dentro de la narración. |
| `lugar` | `◊lugar{Pachuca, Hidalgo}` | Un lugar identificado dentro de la narración. |
| `frase` | `◊frase{Una frase recordada}` | Una cita o expresión destacada. |
| `institucion` | `◊institucion{Nombre de la escuela}` | Una escuela, organización o medio. |
| `obra` | `◊obra{Título de una canción}` | Una obra o título. |
| `logro` | `◊logro{Obtuve el segundo lugar}` | Un logro dentro de la narración. |

Hay un archivo `capitulo-AAAA.html.pm` por cada año de 1997 a 2025. Pollen los renderiza
como páginas `.html`. Para añadir información, edita el archivo del año correspondiente;
si la fecha solo es aproximada o está en duda, indícalo en el texto en lugar de
presentarla como confirmada.

Un evento puede combinar estos elementos sin reemplazar la voz narrativa:

```pollen
◊evento{
◊fecha["1997-05-16"]{16 de mayo de 1997}
◊categoria{Nacimiento · familia y salud}
◊estado["confirmado"]{Confirmado}
Nací en ◊lugar{Pachuca, Hidalgo}, durante el cumpleaños de
◊persona{Herminia Rosales Celedonio}.
}
```

La fecha ISO permite ordenar eventos de forma fiable; la categoría y el estado hacen
posible generar después una cronología filtrable o índices de datos confirmados y por
verificar. Los capítulos están organizados de forma cronológica, uno por año.

### Flujo de trabajo

1. Escribe o edita los archivos `.html.pm`.
2. Previsualiza con el servidor de proyecto (`raco pollen start`) en el navegador.
3. Genera la salida final con `raco pollen render`.

El índice presenta los capítulos como tarjetas adaptables e incluye búsqueda semántica
por edad, etapa de vida, personas, lugares, categorías y eventos, además de filtros por
etapa; la interacción está en `index.js`.
Dentro de cada capítulo, la plantilla ofrece regreso al índice y navegación al capítulo
anterior o siguiente, ordenados en `index.ptree`.

### Publicar en GitHub Pages

El HTML final es generado por Pollen y no se guarda en Git. Para publicar el sitio:

1. En GitHub, abre **Settings → Pages** y elige **GitHub Actions** como origen de
   publicación.
2. Sube los cambios a la rama `main`. El flujo `.github/workflows/pages.yml` instalará
   Pollen, generará las páginas y las publicará automáticamente.
3. Consulta el enlace del sitio en **Settings → Pages** o en el resumen del flujo.

La página del repositorio (`github.com/adrianvibancode/Historia-de-vida`) muestra el
`README`; el sitio publicado está en `https://adrianvibancode.github.io/Historia-de-vida/`.

### Por qué Pollen para este proyecto

La autobiografía ya tiene una estructura real: capítulos por año, eventos, personas y
lugares. En Pollen, cada uno de esos elementos puede ser una etiqueta con significado
(`◊evento{}`, `◊persona{}`, `◊lugar{}`), y desde las mismas definiciones se pueden
generar el libro en HTML, un índice automático o una línea de tiempo. El documento
"sabe" qué es cada cosa, y ese conocimiento es código, no formato.

## Tabla cronológica de eventos

Esta tabla reúne los hechos confirmados, probables y pendientes de verificar. Su propósito
es facilitar la edición del libro y separar la narrativa completa de los datos todavía
confusos. Edad calculada desde el 16 de mayo de 1997.

| Fecha | Año | Lugar | Evento | Categoría | Edad | Estado |
|---|---|---|---|---|---|---|
| 16-05-1997 | 1997 | Pachuca, Hidalgo | Nacimiento en el callejón Terreros 103 durante el festejo del cumpleaños 24 de su madre. | Familia / Salud | 0 | Confirmado |
| 1997 | 1997 | Pachuca, Hidalgo | Nace en una casa de una amiga; el parto lo atienden mujeres sin experiencia y la ambulancia llega tarde. | Salud / Familia | 0 | Confirmado |
| 1997 | 1997 | Pachuca, Hidalgo | La madre queda hospitalizada por complicaciones. | Salud | 0 | Confirmado |
| Aprox. 1997 | 1997 | Pachuca, Hidalgo | Dice sus primeras palabras a los tres meses: “¡Guapo, yo!”. | Desarrollo | 0 | Solo anécdota familiar |
| 1997–1998 | 1997–1998 | Pachuca, Hidalgo | Trabaja en costura junto a su madre y sufre una cicatriz al meter la mano en una máquina. | Infancia / Familia | 0–1 | Confirmado |
| 1997–1998 | 1997–1998 | Pachuca, Hidalgo | Aprende a caminar a los 14 meses con una pelota de plástico. | Desarrollo | 0–1 | Confirmado |
| 1997–1998 | 1997–1998 | Pachuca, Hidalgo | Paseos por El Cedral, Comercial Mexicana y juegos con dulces borrachitos. | Infancia | 0–1 | Confirmado |
| 1998 | 1998 | Oaxaca | Mudanza por invitación del abuelo paterno. Su madre y su familia venden ropa. | Mudanza / Trabajo | 1 | Confirmado |
| 1998 | 1998 | Oaxaca | Su padre trabaja como chofer de Pepsi y le corta el cabello “de hongo”. | Familia / Trabajo | 1 | Confirmado |
| 1998–1999 | 1998–1999 | Pánuco, Veracruz | La familia sale de Oaxaca y se establece temporalmente en Pánuco. | Mudanza | 1–2 | Confirmado |
| 1999 | 1999 | Pánuco, Veracruz | Recolecta mango, chicozapote, naranja, ciruela, guayaba y tamarindo. | Infancia / Naturaleza | 2 | Confirmado |
| 1999–2000 | 1999–2000 | Pánuco / Tamos | Su madre queda embarazada de Rosselly. | Familia | 2–3 | Confirmado |
| 2000 | 2000 | Tamos, Veracruz | Nace Rosselly Hernández Rosales. | Familia | 3 | Confirmado |
| 2000 | 2000 | Tamos, Veracruz | Asiste al kínder Luz María Serra del Romero y queda oyente antes de inscribirse formalmente. | Educación | 3 | Por confirmar inicio exacto |
| 2000 | 2000 | Tamos, Veracruz | Conoce a Norma Narahi González Rojas y a Ricardo. | Amistad | 3 | Confirmado |
| 2000 | 2000 | Tamos, Veracruz | Ricardo le clava un lápiz en la cabeza. | Infancia | 3 | Confusión con el incidente del espejo |
| 2001 | 2001 | Tamos, Veracruz | Ve maratones de películas, especialmente Volver al Futuro y X-Men. | Infancia / Cultura | 4 | Confirmado |
| 2001 | 2001 | Tamos, Veracruz | Experiencias con parálisis de sueño, sueños intensos y temores nocturnos. | Salud emocional | 4 | Confirmado por apuntes |
| 2002 | 2002 | Tamos, Veracruz | Su madre da clases de aeróbics y él recibe pláticas sobre respeto hacia las mujeres. | Familia / Educación | 5 | Confirmado |
| 2002 | 2002 | Tamos, Veracruz | Vive en una casa de madera con lámina y enfrenta víboras, arañas y alacranes. | Hogar / Naturaleza | 5 | Confirmado |
| 2002 | 2002 | Tamos, Veracruz | Ayudantes familiares: Flor hace el quehacer y la familia vive junto a los tíos Tavia y Cuauhtémoc. | Familia | 5 | Confirmado |
| 2002 | 2002 | Tamos, Veracruz | Entierra su ombligo en el patio y queman fotos donde aparece su padre biológico. | Ritual / Confusión familiar | 5 | Por aclarar significado |
| 24-12-año por confirmar | 2002 aprox. | Curva hacia Zacualtipán | Accidente de camioneta; su madre resulta lesionada de la pierna. | Salud / Familia | 5 aprox. | Año por confirmar |
| 2002 | 2002 | Tamos, Veracruz | Rompe un espejo; la maestra Olga lo lleva al centro de salud. | Salud emocional | 5 | Confusión con el lápiz |
| 2003 | 2003 | Tamos, Veracruz | Nace Danely Hernández Rosales. | Familia | 6 | Confirmado |
| 2003 | 2003 | Tamos, Veracruz | Su madre es diagnosticada con cáncer cervicouterino y se recupera tras un año. | Salud / Familia | 6 | Confirmado |
| 2003 | 2003 | Tamos, Veracruz | Sale leyendo del kínder y se gradúa con vals, escolta y corte de mesa. | Educación | 6 | Confirmado |
| 2003 | 2003 | Tamos, Veracruz | Ingresa a la primaria “21 de Marzo”. | Educación | 6 | Confirmado |
| 2003 | 2003 | Tamos, Veracruz | Lee “Sangre de campeón” en casa de su primo Josh o de su tía Marlen, según el recuerdo. | Educación / Literatura | 6 | Detalle por confirmar |
| 2004 | 2004 | Tamos / Pánuco | Inicia segundo grado y su familia lleva comida al receso. | Educación / Familia | 7 | Confirmado |
| 2004 | 2004 | Tamos, Veracruz | Santiago le enseña guitarra en el catecismo. | Educación / Música | 7 | Confirmado |
| 2004 | 2004 | Tamos, Veracruz | Adelfa lo cuida y ve películas como “Yo, Robot” y “La casa del árbol”. | Hogar / Familia | 7 | Confirmado |
| 2004 | 2004 | San Luis Potosí | Su padre y su abuelo compran la yegua Catrina. | Familia / Campo | 7 | Confirmado |
| 2005 | 2005 | Tamos, Veracruz | Asiste a cultos en la palapa y come mixiote preparado por sus tías. | Religión / Familia | 8 | Confirmado, año por conciliar |
| 2005 | 2005 | Tamos, Veracruz | Su abuelo se convierte al cristianismo. | Religión / Familia | 8 | Confirmado |
| 2005 | 2005 | Tamos, Veracruz | Cursa tercer grado y participa poco en una sección escolar propia. | Educación | 8 | Hueco narrativo |
| 2006 | 2006 | Tamos, Veracruz | Cursa cuarto grado con la maestra San Juana. | Educación | 9 | Confirmado |
| 2006 | 2006 | Altamira / Tamos | Conoce de manera más estable a pastores y jóvenes cristianos. | Religión | 9 | Confirmado |
| 2006 | 2006 | Tamos, Veracruz | Su tío Tino le enseña a usar correo electrónico y crea adrianvr06@hotmail.com. | Tecnología | 9 | Confirmado |
| 30-04-2006 | 2006 | Ciudad de México | Viaja con su padre y su familia, visita la Basílica y se despide de su abuelo materno. | Familia / Viaje | 9 | Confirmado |
| Invierno 2006–2007 aprox. | 2006–2007 | Lugar por confirmar | Fallece su abuelo materno, a los 98 años. | Familia | 9–10 | Año exacto por confirmar |
| 2006 | 2006 | Monterrey | Participa en el Congreso de Jóvenes “Jesucristo es la respuesta”. | Religión / Juventud | 9 | Confirmado |
| 2007 | 2007 | Tamos, Veracruz | Vive inundaciones y pierde pertenencias dos veces. | Desastre / Hogar | 10 | Confirmado |
| 2007 | 2007 | Tamos, Veracruz | Cursa quinto grado y participa en oratoria a nivel zona. | Educación | 10 | Confirmado |
| 2006–2007 | 2007 aprox. | Tamos, Veracruz | Muere Faustino, abuelo paterno, atropellado por el tren. | Familia / Salud | 10 aprox. | Confirmado el hecho; fecha exacta por confirmar |
| 2008 | 2008 | Tamos / Papantla | Se unen los grupos A y B de sexto grado y vuelve a verse con Norma. | Educación | 11 | Confirmado |
| 2008 | 2008 | Pueblo Viejo / Papantla | Compite por oratoria estatal y visita El Tajín. | Educación / Cultura | 11 | Confirmado |
| 2009 | 2009 | Tamos, Veracruz | Termina primaria y participa en el certamen “Niño presidente por un Día”. | Educación / Política juvenil | 12 | Año confirmado; detalles por ajustar |
| 2009 | 2009 | Tamos, Veracruz | Inicia el curso de computación ITCEN con duración de dos años. | Tecnología / Educación | 12 | Confirmado |
| 2009 | 2009 | Tamos, Veracruz | Inicia la Secundaria General #1 Francisco Nicodemo en turno matutino. | Educación | 12 | Confirmado |
| 2010 | 2010 | Tamos / República Mexicana | Viaja con su padre en tráiler por varios estados y aprende a manejar. | Familia / Trabajo | 13 | Confirmado |
| 2010 | 2010 | Península de Yucatán | Viaja con la familia en Tsuru y visita zoológicos y Chetumal. | Familia / Viaje | 13 | Confirmado |
| 2011 | 2011 | Tamos, Veracruz | Forma parte del “grupo del silencio” con Rafael, Ángela y Alethia. | Amistad / Educación | 14 | Confirmado |
| 2011 | 2011 | Tamos, Veracruz | Se refugia en concursos de letras, poesía, rap, internet y lectura. | Salud emocional / Cultura | 14 | Confirmado |
| 2011 | 2011 | Tamos / escuela militar | Primer intento de ingreso al ejército mexicano. | Aspiración personal | 14 | No aceptado por índice de masa |
| 2012 | 2012 | Mérida / Tamos | Asiste a la boda del tío Ángel y visita playa, cenotes y manglares. | Familia / Viaje | 15 | Confirmado |
| 2012 | 2012 | Tamos, Veracruz | Obtiene uno de los puntajes más altos en el examen pre-ENLACE. | Educación | 15 | Confirmado |
| 2012 | 2012 | Tamos, Veracruz | Se gradúa de secundaria y inicia el CETis No. 109. | Educación | 15 | Confirmado |
| 2012 | 2012 | Tamos, Veracruz | Tiene su primer noviazgo formal con Ana del Carmen Gallardo Castillo. | Relaciones | 15 | Confirmado |
| 2012 | 2012 | Minera Autlán / Tamos | Vende pan de elote para el negocio de su madre o para la señora Nayeli. | Trabajo / Familia | 15 | Año discutido; otras notas dicen 2014 |
| 2013 | 2013 | Tamos, Veracruz | Conoce a Orlando Cruz Rocha y nace el proyecto Renovación Cristiana. | Música / Religión | 16 | Confirmado |
| 2013 | 2013 | Tamos, Veracruz | Inicia el programa de radio “El Renuevo del Águila”. | Medios / Música | 16 | Confirmado |
| 08-08-2014 | 2014 | Tamos, Veracruz | Hace la primera presentación de Renovación Cristiana en una quinceañera. | Música | 17 | Confirmado |
| 2014 | 2014 | Matamoros / ENAC | Gana el concurso inter-escolar de canción inédita y participa en Matamoros con Bryan. | Música / Educación | 17 | Confirmado |
| 2014 | 2014 | Tamos, Veracruz | Practica Lima Lama y deja las artes marciales tras una patada de caballo. | Deporte | 17 | Confirmado |
| 2014 | 2014 | Ciudad de México | Segundo intento de ingreso al ejército; no supera los últimos filtros. | Aspiración personal | 17 | Confirmado |
| 2015 | 2015 | Tampico, Tamaulipas | Concluye el CETis No. 109 y hace su inscripción universitaria. | Educación | 18 | Confirmado |
| 2015 | 2015 | Tampico, Tamaulipas | Asalto justo al inscribirse a la universidad. | Seguridad | 18 | Confirmado |
| 2015 | 2015 | Tampico, Tamaulipas | Inicia Ingeniería en Sistemas Computacionales en la UAT. | Educación | 18 | Confirmado |
| 2015 | 2015 | Tampico, Tamaulipas | Participa en UAT-ACM y conoce a mentores y compañeros. | Educación / Tecnología | 18 | Confirmado |
| 2016 | 2016 | Tampico / CDMX | Pausa Renovación Cristiana y viaja a CDMX con ACM. | Música / Educación / Viaje | 19 | Confirmado |
| 2016 | 2016 | Jalisco / Tampico | Secuestro de su padre; pagan rescate y él regresa de raite desde Jalisco. | Familia / Seguridad | 19 | Confirmado el hecho; mes por confirmar |
| 2017 | 2017 | Tampico / Zacualtipán | Trabaja con su padre y visita a familiares en Zacualtipán. | Familia / Trabajo | 20 | Confirmado |
| 2017 | 2017 | Tampico, Tamaulipas | Trabaja con Orlando Cruz en Climas RCR durante vacaciones. | Trabajo | 20 | Confirmado |
| 2017–2018 aprox. | 2017–2018 | Tampico, Tamaulipas | Realiza servicio social en Pemex. | Trabajo / Educación | 20–21 | Año discutido |
| 2017 | 2017 | Tampico, Tamaulipas | Vende dulces y pan de elote dentro de la universidad. | Trabajo / Estudios | 20 | Detalle por ajustar al semestre |
| 2018 | 2018 | Tampico, Tamaulipas | Inicia o continúa su relación con Alaska, su futura esposa. | Relaciones | 21 | Año aproximado |
| 2019 | 2019 | Tampico, Tamaulipas | Se casa con Alaska SanJuana Urbina Hernández. | Familia / Relaciones | 22 | Confirmado |
| 2019 | 2019 | Tampico, Tamaulipas | Empieza a trabajar en la FCAT. | Trabajo / Educación | 22 | Confirmado |
| 2019 | 2019 | Tampico, Tamaulipas | Vive una recaída en el consumo de sustancias. | Salud / Confidencial | 22 | Registrar solo si desea publicarlo |
| 2021 | 2021 | Tampico, Tamaulipas | Se gradúa virtualmente de la universidad por la pandemia. | Educación | 24 | Confirmado |
| 2021 | 2021 | Tampico / Zacualtipán | Viaja con su esposa y comienza terapia psicológica. | Familia / Salud emocional | 24 | Confirmado |
| 2022 | 2022 | Tampico, Tamaulipas | Su esposa comienza a trabajar en el mismo lugar y nace su sobrino. | Familia / Trabajo | 25 | Confirmado |
| 2022 | 2022 | Tampico, Tamaulipas | Se reintegra a Renovación Cristiana y produce el programa de televisión. | Música / Medios | 25 | Confirmado |
| 2022 | 2022 | Tampico, Tamaulipas | Se divorcia de Alaska. | Familia / Relaciones | 25 | Confirmado |
| 16-05-2023 | 2023 | Monterrey | Viaja solo a Macrofest en su cumpleaños y se reencuentra con Diana. | Personal / Viaje | 26 | Confirmado |
| 05-07-2023 | 2023 | Tamos / transporte | Conoce a Karla en una parada de transporte. | Relaciones | 26 | Confirmado |
| 2023 | 2023 | Taninul / El Tajín | Viaja a El Tajín y Taninul durante su proceso de reconstrucción. | Viaje / Bienestar | 26 | Confirmado |
| 28-03-2024 | 2024 | Feria del pueblo | Le pide a Karla que sea su novia. | Relaciones | 27 | Confirmado |
| 2024 | 2024 | Varios destinos | Viaja a Xilitla, Huasca, Pachuca, Mineral del Monte, Tamasopo y Reynosa. | Viaje / Bienestar | 27 | Confirmado |
| 2024 | 2024 | Tampico, Tamaulipas | Consolida el grupo musical y abre un negocio de consultorías con Karla. | Música / Trabajo | 27 | Confirmado |
| 2024 | 2024 | Tampico, Tamaulipas | Asiste al concierto de fin de año con Porter y Kudai. | Música / Cultura | 27 | Confirmado |
| 01-01-2025 | 2025 | Tamos, Veracruz | Sufre un accidente de motocicleta y pasa cinco meses en cama. | Salud | 28 | Confirmado |
| 2025 | 2025 | Tamos, Veracruz | Atiende el terreno recibido de su padre y retoma correr, meditar y hacer música. | Salud / Familia / Trabajo | 28 | Confirmado |

## Huecos, confusiones y fechas por verificar

| Tema | Versiones encontradas | Qué falta confirmar | Estado |
|---|---|---|---|
| Inicio del kínder | Libro: 2000, a los 3 años; notas: 2001. | Confirmar si “Luz María Serra del Romero” fue 2000 o 2001. | Pendiente |
| Embarazo de Rosselly | El texto adjunto dice que su madre estaba embarazada en Oaxaca; la base indica embarazo en 1999. | Distinguir si fue embarazo real en Oaxaca, viaje familiar o confusión de fechas. | Parcialmente resuelto |
| Danely y el accidente de 2002 | El accidente ocurre el 24 de diciembre bajo 2002, pero el año no está confirmado. | Confirmar año exacto y si fue antes o después del embarazo de Danely. | Pendiente |
| El lápiz en la cabeza | Ricardo habría clavado un lápiz en el kínder. | Confirmar si ocurrió así o si se mezcló con el incidente del espejo y Olga. | Confuso |
| Incidente del espejo | Se rompió un espejo y la maestra Olga lo llevó al centro de salud. | Confirmar si fue el mismo año que el lápiz o una memoria mezclada. | Confuso |
| “Padre biológico” | El texto menciona quemar fotos donde apareciera su rostro. | Añadir quién era sin interpretaciones hasta que Adrian lo explique. | Pendiente |
| Capítulo de cultos y palapa | El índice lo ubica en 2005, pero las notas dicen cuarto grado, ciclo 2006–07. | Decidir año narrativo definitivo y conservar ambas fechas como referencia. | Pendiente |
| Muerte del abuelo materno | Probable invierno 2006–07, a los 98 años. | Confirmar año, mes y lugar exactos. | Pendiente |
| Muerte del abuelo Faustino | El libro y las notas lo ubican durante el ciclo 2006–07. | Confirmar si fue a finales de 2007 o principios de 2008 y quién dio la noticia. | Parcialmente confirmado |
| Tito o Tino | El libro dice que Tito dio la noticia de Faustino. Las notas dicen “Tío Tinito”. | Confirmar si era Tito, Tino o ambos tenían la misma voz narrativa. | Pendiente |
| Concurso “Niño presidente por un Día” | El libro lo ubica en 2008 y la base confirma primavera de 2009. | Fijar el año final y conservar el contexto de la influenza. | Resuelto: 2009 |
| Curso ITCEN | El texto indica dos años después de primaria. | Confirmar cursos, fechas y si fue continuo durante secundaria. | Resuelto parcialmente |
| Pan de elote y señora Nayeli | Libro: 2012; notas: 2014. | Confirmar cuándo vendió pan en la Minera y cuándo trabajó con su madre. | Pendiente |
| Ingreso al bachillerato | Ruta continua: secundaria 2012, CETis 2012–2015. | Revisar posibles diferencias entre inicio real y año académico. | Resuelto |
| Primer álbum de Renovación Cristiana | Solo se confirma el nombre “Equilibrium” para el segundo álbum. | Recuperar nombre del primer álbum y confirmarlo con el grupo. | Pendiente |
| Secuestro del padre | Libro: 2016; notas: 2017. | Confirmar mes, año y detalles personales que Adrian quiera publicar. | Pendiente |
| Servicio social en Pemex | Libro: 2017; notas: 2018. | Confirmar semestre y año académico exacto. | Pendiente |
| Venta de dulces y pan de elote | Libro: 2017; notas: tercer semestre. | Confirmar semestre exacto dentro de la UAT. | Pendiente |
| Explosión en la Minera Autlán | Evento mencionado sin fecha. | Confirmar año y si corresponde a 2012, 2014 o otro periodo. | Pendiente |
| Matrimonio con Alaska | Base sitúa relación desde 2018 y matrimonio en 2019. | Confirmar si el proceso familiar comenzó antes del matrimonio. | Aproximado |
| Consumo de sustancias | Se registra una recaída en 2019 y conflictos posteriores. | Decidir cuánto detalle se comparte públicamente. | Confidencial |
| Nombre del sobrino de Rosselly | Nació en 2022, pero no aparece el nombre. | Confirmar si se agrega o se mantiene fuera por privacidad. | Pendiente |
| “Papá balón” | Fragmento sin contexto claro. | Preguntar si era una descripción de cómo Adrian aprendió a caminar o un juego diferente. | Pendiente |
| “Fugitivo del amor” | Proyecto narrado como recopilación abandonada. | Confirmar nombre, canciones y si debe incluirse como obra o como recuerdo. | Pendiente |

## Instalación

1. Descarga e instala Racket (incluye DrRacket) desde https://racket-lang.org/ y agrega
   Racket al PATH. En Windows también puede instalarse con:

   ```powershell
   winget install --id Racket.Racket --exact
   ```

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
