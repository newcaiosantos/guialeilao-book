pandoc \
  $(find . -type f -name "*.md" | sort) \
  -o compiled.html \
  -s \
  -t html \
  -f markdown \
  --metadata title="Guia Definitivo Para Leilão de Imóveis" \
  --metadata author="Caio Santos"
