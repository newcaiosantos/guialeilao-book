pandoc \
  $(find . -type f -name "*.md" | sort) \
  -o compiled.docx \
  -s \
  -t docx \
  -f markdown \
  --metadata title="Segredos dos Leilões Imobiliários" \
  --metadata author="Caio Santos" \
