# Render the SSH book from R ------------------------------------------------
# Requirements: Quarto (https://quarto.org) and the R package {quarto}.
# install.packages("quarto")

library(quarto)

# Run from the project root (the folder containing _quarto.yml)
quarto_render(output_format = "epub")    # ebook  -> _book/*.epub
quarto_render(output_format = "html")    # website -> _book/index.html
# quarto_render(output_format = "pdf")   # needs LaTeX: run quarto install tinytex in a terminal
# quarto_render()                         # all formats at once

# Live preview while editing
# quarto_preview()

# Publish the HTML version (free) -------------------------------------------
# quarto_publish_site(server = "quartopub.com")   # Quarto Pub
# or, in a terminal:  quarto publish gh-pages      # GitHub Pages
