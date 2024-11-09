pandoc \
  $(find . -type f -name "*.md" | sort) \
  -o compiled.pdf \
  --metadata title="Segredos dos Leilões Imobiliários" \
  --metadata author="Caio Santos" \
  --template=template.latex \
  --pdf-engine=xelatex \
  --lua-filter=chapter-break.lua