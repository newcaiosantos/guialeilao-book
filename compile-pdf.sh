pandoc --top-level-division=chapter \
  $(find . -type f -name "*.md" | sort) \
  -o compiled.pdf \
  --metadata title="Guia Definitivo Para Leilão de Imóveis" \
  --metadata author="Caio Santos" \
  --template=template-hotmart.latex \
  --pdf-engine=xelatex \
  --lua-filter=filter.lua