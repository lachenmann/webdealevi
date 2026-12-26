# alevipena.cl

Sitio personal de Alevi Peña, hecho con Quarto y Markdown.

## Añadir un texto

1. Crea un `.md` en la carpeta que corresponda: `literatura/poesia`, `literatura/ensayo`, `literatura/narrativa`, `literatura/apuntes`, `literatura/traduccion`, `musica/obras` o `musica/transcripciones`.
2. Copia el encabezado de una pieza del mismo tipo (`title`, `subtitle`, `type`, `year`, `description`, `license`). Los campos están en `_project/CONTENT_SCHEMA.md`.
3. Narrativa, ensayos, apuntes, traducciones y obras musicales aparecen solos en su índice, ordenados por año. Los poemarios, los poemas y los talleres se añaden a la lista que encabeza `literatura/index.md` o `talleres/index.md`.

Los versos se escriben con `| ` al comienzo de cada línea; los espacios que siguen conservan la sangría.

## Ver el sitio en el computador

```bash
quarto preview
```

## Publicación

Cada cambio en `main` se publica en `gh-pages`. Los laboratorios de `aplicaciones/` son independientes del diseño y se copian tal cual.

Las versiones anteriores del sitio y las ramas de trabajo antiguas están en las etiquetas `archivo/*`.
