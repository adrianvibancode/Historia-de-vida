(() => {
  const grid = document.querySelector(".chapter-grid");
  const search = document.querySelector("#chapter-search-input");
  const filters = document.querySelector(".chapter-filters");
  const count = document.querySelector("#chapter-count");
  const empty = document.querySelector("#chapter-empty");
  const indexStatus = document.querySelector("#chapter-index-status");

  if (!grid || !search || !filters || !count || !empty || !indexStatus) return;

  const cards = Array.from(grid.querySelectorAll(".chapter-card"));
  const buttons = Array.from(filters.querySelectorAll(".filter-chip"));
  let activeStage = "all";
  const semanticSelector = ".persona, .lugar, .categoria, .fecha, .obra, .institucion, .logro, .animal, .frase, .estado";

  const normalize = (value) => value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLocaleLowerCase("es");

  const updateResults = () => {
    const query = normalize(search.value.trim());
    const queryTerms = query.split(/\s+/).filter(Boolean);
    const exactAge = query.match(/^(?:edad\s+)?(\d{1,2})(?:\s+anos?)?$/);
    let visible = 0;

    for (const card of cards) {
      const searchableText = normalize([
        card.textContent,
        card.dataset.year,
        "edad",
        `${card.dataset.age} años`,
        card.dataset.stage,
        card.dataset.tags,
        card.dataset.content,
      ].join(" "));
      const matchesStage = activeStage === "all" || activeStage === card.dataset.stage;
      const matchesQuery = exactAge
        ? card.dataset.age === exactAge[1]
        : queryTerms.every((term) => searchableText.includes(term));
      card.hidden = !(matchesStage && matchesQuery);
      if (!card.hidden) visible += 1;
    }

    count.textContent = `${visible} ${visible === 1 ? "capítulo" : "capítulos"}`;
    empty.hidden = visible !== 0;
  };

  search.addEventListener("input", updateResults);

  for (const button of buttons) {
    button.addEventListener("click", () => {
      activeStage = button.dataset.stage;
      for (const item of buttons) {
        item.setAttribute("aria-pressed", String(item === button));
      }
      updateResults();
    });
  }

  const indexChapter = async (card) => {
    const response = await fetch(card.getAttribute("href"));
    if (!response.ok) {
      throw new Error(`No se pudo leer ${card.getAttribute("href")}: ${response.status}`);
    }

    const markup = await response.text();
    const chapter = new DOMParser().parseFromString(markup, "text/html");
    const main = chapter.querySelector("main");
    if (!main) {
      throw new Error(`El capítulo ${card.dataset.year} no contiene un elemento main.`);
    }

    const semanticLabels = Array.from(chapter.querySelectorAll(semanticSelector))
      .map((element) => [
        element.className,
        element.getAttribute("datetime"),
        element.getAttribute("data-estado"),
        element.textContent,
      ].filter(Boolean).join(" "))
      .join(" ");

    card.dataset.content = `${main.textContent} ${semanticLabels}`;
  };

  updateResults();
  Promise.all(cards.map(indexChapter))
    .then(() => {
      indexStatus.textContent = "Lista para buscar edades, personas, lugares, categorías y eventos.";
      updateResults();
    })
    .catch((error) => {
      indexStatus.textContent = "No se pudieron cargar todas las etiquetas. Las etiquetas visibles siguen disponibles.";
      console.error(error);
      updateResults();
    });
})();
