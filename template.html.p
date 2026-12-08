<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Historia de vida</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
◊(define chapter-page? (regexp-match? #rx"^capitulo-" (symbol->string here)))
◊(define previous-page (and chapter-page? (previous here)))
◊(define next-page (and chapter-page? (next here)))
◊when/splice[chapter-page?]{
<nav class="chapter-top-nav" aria-label="Navegación principal">
  <a href="index.html">← Todos los años</a>
</nav>
}
◊(->html doc)
◊when/splice[chapter-page?]{
<nav class="chapter-navigation" aria-label="Navegación entre capítulos">
  ◊when/splice[previous-page]{
  <a class="chapter-step chapter-step-previous" href="◊|previous-page|">
    <span>← Capítulo anterior</span>
    <strong>◊(select 'h1 previous-page)</strong>
  </a>
  }
  ◊when/splice[next-page]{
  <a class="chapter-step chapter-step-next" href="◊|next-page|">
    <span>Siguiente capítulo →</span>
    <strong>◊(select 'h1 next-page)</strong>
  </a>
  }
</nav>
}
<script src="index.js" defer></script>
</body>
</html>
