#!/usr/bin/env bash
set -e

file=$1
base=${file%.tex}

pdflatex "$file"
pdflatex "$file"

rm -f -- \
  "$base.aux" \
  "$base.log" \
  "$base.nav" \
  "$base.out" \
  "$base.snm" \
  "$base.toc" \
  "$base.fdb_latexmk" \
  "$base.fls" \
  "$base.gz"
