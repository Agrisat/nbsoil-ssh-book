# SSH – proyecto Quarto (ebook, web y PDF)

Proyecto de libro Quarto generado a partir de `SSH_Annex1_revised_v2.docx`. El contenido está en inglés británico.

## Requisitos
1. R y RStudio (o Positron).
2. Quarto: <https://quarto.org/docs/get-started/>.
3. Paquete R `quarto`, que se instala con `install.packages("quarto")`.
4. Solo para el PDF: LaTeX, que se instala desde la terminal con `quarto install tinytex`.

## Generar el libro
Abre `ssh-book.Rproj` en RStudio y ejecuta `R/render.R`, o bien usa la terminal:

```bash
quarto preview              # vista previa en vivo en el navegador
quarto render --to epub     # ebook  -> _book/*.epub
quarto render --to html     # web    -> _book/index.html
quarto render               # todos los formatos
```

## Estructura
| Archivo | Contenido |
|---|---|
| `_quarto.yml` | Configuración: orden de capítulos, partes, formatos, portada e idioma |
| `index.qmd` | Introducción al curso (antigua Parte 2) |
| `about-handbook.qmd` | Plan de desarrollo del manual (antigua Parte 1) |
| `level1.qmd` … `level3.qmd` | Página de entrada de cada nivel (partes del libro) |
| `ch01-…qmd` … `ch12-…qmd` | Capítulos 1–12 |
| `glossary.qmd`, `references.qmd` | Glosario y referencias |
| `annex-a-…qmd` … `annex-g-…qmd` | Anexos A–G (antes I–VII; las referencias del texto ya están actualizadas) |
| `images/` | Figuras (comprimidas: anchura máxima de 1600 px) |
| `cover.png` | Portada provisional (1600 × 2560 px, el formato que piden las tiendas) |
| `styles.scss`, `epub.css` | Estilos de la web y del ebook (color corporativo #A02B93) |

## Convenciones aplicadas
- **Numeración automática.** Quarto numera capítulos, secciones, figuras y tablas, por eso se han quitado los números escritos a mano. Las secciones de quiz, ejercicios y actividades prácticas no llevan número (`{.unnumbered}`), así que la numeración coincide con la del Word revisado.
- **Resultados de aprendizaje.** Aparecen en un recuadro (`callout-note`) al inicio de cada capítulo y nivel.
- **Respuestas de los quizzes.** Están ocultas en bloques desplegables («Show answer»).
- **Figuras.** Llevan pie e identificador (`#fig-…`). Para citarlas en el texto, usa `@fig-…`.

## Pendiente antes de publicar
- Sustituir los marcadores `Soil Sensing Handbook`, `Pareja-Serrano, Elena; Spiralski, Marcin; Kubiak, Katarzyna; De Petris, Samuele; Corrado Borgogno, Enrico; Wawer, Rafal; Olivas del Rey, Almudena; Latorre Pastor, Guayente; Coblinski, Joao / NBSOIL consortium` y «NBSOIL» en `_quarto.yml`, `cover.png` y el texto.
- Pasar las referencias a un archivo `references.bib` (Zotero lo exporta) y citar con `[@autor2020]`. Ahora están como texto.
- Revisar las tablas grandes de los anexos en el EPUB: en pantallas pequeñas pueden quedar estrechas.
- Confirmar los derechos de las imágenes de terceros y validar el EPUB con EPUBCheck antes de subirlo a una tienda (Amazon KDP, Google Play Books, Apple Books, Kobo).
- Publicar la web gratis con `quarto publish quarto-pub` o `quarto publish gh-pages`. Para obtener un DOI, deposita el EPUB y el PDF en Zenodo.

## Añadir código R
Cualquier capítulo puede incluir bloques de R que se ejecutan al renderizar. Por ejemplo, una figura reproducible:

````markdown
```{r}
#| label: fig-ndvi-ejemplo
#| fig-cap: "Example NDVI time series."
library(ggplot2)
d <- data.frame(day = 1:30, ndvi = 0.3 + 0.4 * sin((1:30) / 10))
ggplot(d, aes(day, ndvi)) + geom_line(colour = "#A02B93")
```
````
