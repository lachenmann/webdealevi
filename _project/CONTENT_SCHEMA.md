# Content Schema

Estado: esquema incremental. Los subesquemas `musical-work`, `short-story`, `workshop`, `application` y `essay` quedan fijados respectivamente en ALEVI-WEB-0003, ALEVI-WEB-0005, ALEVI-WEB-0006, ALEVI-WEB-0007 y ALEVI-WEB-0008; las demás familias siguen provisionales hasta su primera migración real.

## Tipos editoriales

- `musical-work`
- `recording`
- `short-story`
- `poem`
- `essay`
- `theatre`
- `workshop`
- `research`
- `application`

## Estados editoriales

- `draft`
- `review`
- `published`
- `archived`

`published` significa que la pieza ya pertenece al catálogo público autoral. No implica por sí mismo que una rama de trabajo o un build de staging haya sido publicado.

## Campos comunes

Todo documento editorial debe declarar al menos:

- `title`
- `type`
- `status`
- `description`

Cuando corresponda, también puede declarar:

- `author`
- `categories`
- `license`

La licencia se declara por pieza o colección y no se infiere de un footer global.

# `musical-work` v1

Campos obligatorios:

- `title`
- `type: musical-work`
- `status`
- `author`
- `year`
- `instrumentation`
- `score`
- `description`
- `license`

Campos opcionales:

- `year-end`: último año de un período de composición.
- `revision-year`: año de una revisión posterior.
- `dedication`: persona o conjunto destinatario de la dedicatoria.
- `commission`: entidad o contexto de encargo.
- `premiere-year`: año del estreno.
- `premiere-performer`: intérprete o conjunto del estreno.
- `premiere-status: unpremiered`: para obras sin estreno registrado.
- `source-text`: texto o fuente literaria explícitamente asociada.
- `audio`: recurso sonoro local asociado.
- `video`: registro audiovisual externo asociado.

## Convenciones

- `year` registra el año inicial o único de composición.
- No se inventan día ni mes cuando la fuente sólo proporciona un año.
- `score` conserva las rutas históricas `/partituras/*.pdf` mientras exista compatibilidad con el sitio anterior.
- El cuerpo Markdown puede ampliar los metadatos con contexto, dedicatorias, estrenos y enlaces a registros.
- El contenido público nuevo se escribe preferentemente en Markdown estándar compatible con Obsidian y Quarto.

# `short-story` v1

Campos obligatorios:

- `title`
- `type: short-story`
- `status`
- `author`
- `year`
- `description`
- `license`

Campos opcionales:

- `year-end`: último año cuando la fuente declara explícitamente un período o rango de composición.
- `revision-year`: año de una revisión posterior explícitamente documentada.
- `legacy-url`: ruta pública histórica que se conserva por compatibilidad.
- `dedication`: persona destinataria de una dedicatoria explícita.
- `categories`: clasificación editorial para navegación y búsqueda.

## Convenciones

- La migración conserva el texto literario sin reescritura ni corrección silenciosa; sólo se normalizan artefactos mecánicos de extracción o maquetación cuando sean inequívocos.
- `year` registra el año inicial o único declarado por la pieza.
- `year-end` registra el final de un rango explícito y no implica por sí mismo una revisión.
- `revision-year` se usa únicamente cuando la fuente documenta una revisión posterior.
- Si una página histórica contiene una declaración de derechos específica, ésta prevalece sobre declaraciones globales contradictorias del sitio antiguo salvo que una instrucción autoral posterior y explícita la sustituya.
- Para nuevas obras literarias públicas, la licencia editorial por defecto es `CC BY-NC-ND 4.0`, conforme a `_project/EDITORIAL_POLICY.md`.
- La ruta histórica puede seguir disponible como recurso estático aunque el Markdown pase a ser la fuente editorial canónica.
- El contenido público nuevo se escribe preferentemente en Markdown estándar compatible con Obsidian y Quarto.

# `essay` v1

Campos obligatorios:

- `title`
- `type: essay`
- `status`
- `author`
- `description`
- `license`

Campos opcionales:

- `year`: año sólo cuando esté documentado por la fuente canónica.
- `categories`: clasificación editorial para navegación y búsqueda.

## Convenciones

- No se inventa una fecha cuando la fuente canónica no la proporciona.
- La migración conserva el texto, las notas al pie, las referencias y la estructura argumentativa de la fuente canónica sin reescritura silenciosa.
- Sólo se normalizan artefactos mecánicos de extracción o maquetación cuando sean inequívocos.
- Para nuevas obras literarias públicas, la licencia editorial por defecto es `CC BY-NC-ND 4.0`, conforme a `_project/EDITORIAL_POLICY.md`.
- El contenido público se mantiene en Markdown estándar compatible con Obsidian, Pandoc y Quarto.
- `status: published` significa pertenencia al catálogo público autoral; no implica por sí mismo despliegue del branch de migración.

# `workshop` v1

Campos obligatorios:

- `title`
- `type: workshop`
- `status`
- `event-status`
- `author`
- `year`
- `start-date`
- `end-date`
- `sessions`
- `session-duration`
- `modality`
- `description`

Campos opcionales:

- `categories`: clasificación editorial para navegación y búsqueda.
- `legacy-url`: ruta pública histórica preservada por compatibilidad.
- `license`: sólo cuando la pieza o colección tenga una declaración explícita de licencia.

Valores iniciales de `event-status`:

- `upcoming`
- `open`
- `completed`
- `cancelled`

## Convenciones

- `status` describe el estado editorial de la ficha; `event-status` describe el estado temporal de la edición del taller.
- Cada edición fechada se conserva como documento propio para no sobrescribir el registro histórico cuando exista una nueva convocatoria.
- Las fechas se registran en formato ISO `YYYY-MM-DD` y sólo cuando están documentadas por una fuente pública o registro editorial confiable.
- Una edición completada no debe presentar una llamada a inscripción como si siguiera abierta.
- `legacy-url` puede conservar una página histórica aunque la ficha Markdown pase a ser la fuente editorial canónica.
- Los encuadres éticos y límites declarados en la fuente original se preservan de manera visible en la migración.

# `application` v1

Campos obligatorios:

- `title`
- `type: application`
- `status`
- `author`
- `application-url`
- `runtime`
- `description`

Campos opcionales:

- `year`: año de creación o publicación sólo cuando esté documentado inequívocamente.
- `version`: versión explícita de la aplicación.
- `categories`: clasificación editorial para navegación y búsqueda.
- `license`: declaración de licencia específica de la aplicación, cuando exista.
- `historical-basis`: obra, autor o tradición que sirve de base o inspiración documentada.
- `external-dependencies`: recursos externos que la aplicación carga en tiempo de ejecución.

## Convenciones

- La capa editorial Markdown documenta y cataloga la aplicación, pero no sustituye al ejecutable autónomo.
- `application-url` conserva la ruta estable del recurso ejecutable cuando éste ya forma parte del sitio público.
- No se infieren `year`, `version` ni licencia a partir de un footer ambiguo, una fecha de copyright compuesta o una convención visual.
- Las dependencias externas relevantes se registran para QA y preservación futura.
- Una aplicación inspirada en una fuente histórica no se describe como reconstrucción fiel o edición digital crítica salvo que exista documentación que lo sostenga.
- Los HTML/JS autónomos pueden permanecer como recursos estáticos aunque Quarto gestione su capa editorial.

# Tipos añadidos en el rediseño de diciembre de 2026

`poetry-book`, `poem`, `note` y `translation` usan los campos `title`, `subtitle`, `type`, `status`, `author`, `year`, `description` y `license`.

- `subtitle` es la nota que aparece junto al título en los índices ("Poemario, Editores Fantasmas", "Prólogo").
- Los cuatro poemarios declaran `license: "© Alevi Peña"` y no una licencia Creative Commons, por el proyecto de poesía reunida.
- En los poemarios, cada `:::: {.hoja}` es una página del libro.

`transcription` usa los mismos campos que `musical-work` y añade `composer`, el autor de la obra original. Se publica en `musica/transcripciones/`.
