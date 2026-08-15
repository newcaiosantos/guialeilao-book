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

# O "pdftk cat" descarta o Info do PDF, e o final.pdf sairia sem titulo nem
# autor, que e o que aparece na aba do leitor de PDF. Devolvemos os
# metadados copiando os do miolo, que ja vem do compile-pdf.sh.
pdftk compiled.pdf dump_data_utf8 | grep '^Info' > .info.txt
pdftk final.pdf update_info_utf8 .info.txt output .final-info.pdf
mv .final-info.pdf final.pdf
rm -f .info.txt

echo
echo "pronto: final.pdf ($(pdftk final.pdf dump_data | grep NumberOfPages | cut -d' ' -f2) paginas)"
