pandoc \
  $(find . -type f -name "*.md" | sort) \
  -o compiled.docx \
  -s \
  -t docx \
  -f markdown \
  --metadata title="Guia Definitivo Para Leilão de Imóveis" \
  --metadata author="Caio Santos" \
