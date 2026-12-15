#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export SOURCE_DATE_EPOCH=1797292800 FORCE_SOURCE_DATE=1
for pass in 1 2; do
  "${PDFLATEX:-pdflatex}" -interaction=nonstopmode -halt-on-error \
    -output-directory="$tmp" main.tex > "$tmp/pass.out" ||
    { cat "$tmp/pass.out"; exit 1; }
done
if grep -E 'Overfull|undefined references|undefined citations' "$tmp/main.log"; then
  exit 1
fi
cp "$tmp/main.pdf" main.pdf
sed -nE 's@^Output written on .*main.pdf@Output written on main.pdf@p' "$tmp/pass.out"
