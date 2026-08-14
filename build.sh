#!/bin/bash
# Monta o produto inteiro: capa + miolo + ultima pagina -> final.pdf
set -e

cd "$(dirname "$0")"

# confere as ferramentas antes de comecar, pra nao falhar no meio
faltando=""
for programa in pandoc xelatex gs pdftk; do
  command -v "$programa" >/dev/null || faltando="$faltando $programa"
done
if [ -n "$faltando" ]; then
  echo "faltam estes programas:$faltando"
  echo "instale com: brew install pandoc ghostscript pdftk-java"
  echo "             brew install --cask mactex   (traz o xelatex)"
  exit 1
fi

echo "1/3  capa e ultima pagina..."
./build-cover.sh

echo "2/3  miolo..."
./compile-pdf.sh

echo "3/3  juntando tudo..."
pdftk capa.pdf compiled.pdf last-page.pdf cat output final.pdf

echo
echo "pronto: final.pdf ($(pdftk final.pdf dump_data | grep NumberOfPages | cut -d' ' -f2) paginas)"
