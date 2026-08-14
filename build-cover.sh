#!/bin/bash
# Gera capa.pdf e last-page.pdf a partir do design da marca em guia-leilao.pdf.
# Cores e tipografia ficam em cover/brand.tex; o texto de cada pagina, em cover/*.tex.
set -e

cd "$(dirname "$0")/cover"

# 1) Isola o logotipo: descarta o fundo rasterizado e os preenchimentos vetoriais
#    do design, preservando apenas o texto "Guia Leilao" na fonte Garet original.
gs -q -dNOPAUSE -dBATCH -sDEVICE=pdfwrite \
   -dFILTERIMAGE -dFILTERVECTOR \
   -sOutputFile=logotipo.pdf ../guia-leilao.pdf

# 2) Compila as duas paginas (duas passadas: o tikz so conhece as coordenadas
#    da pagina depois de ler o .aux).
for arquivo in capa last-page; do
  xelatex -interaction=batchmode -halt-on-error "$arquivo.tex" >/dev/null
  xelatex -interaction=batchmode -halt-on-error "$arquivo.tex" >/dev/null
  mv "$arquivo.pdf" "../$arquivo.pdf"
  rm -f "$arquivo.aux" "$arquivo.log" "$arquivo.out"
  echo "gerado: $arquivo.pdf"
done
