#!/usr/bin/env bash
# Compile the historical seven-paper batch or one exact tracked problem-local source.
# Run from a clean checkout; this is presentation, not mathematical verification.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
source_path=${1:-}
out=${2:-build/manuscripts}
if [[ -n "$source_path" ]]; then
  sources=("$source_path")
else
  sources=(
    problems/ferrers-rook-gonality/results/hook-square-theorem.tex
    problems/ferrers-rook-gonality/results/rectangular-tails.tex
    problems/ferrers-rook-gonality/results/multiplicity-free-theorem.tex
    problems/triameter-minimum-degree/results/exact-bipartite-triameter.tex
    problems/multipartite-star-decomposition/results/sharp-threshold.tex
    problems/triameter-minimum-degree/results/integral-tree-metric-realization.tex
    problems/triameter-minimum-degree/results/exact-triameter.tex
  )
fi
# Validate the complete selection before any compiler runs. Paths are literal,
# regular files at HEAD; reject symlinks, traversal, globs and modified bytes.
revision=$(git rev-parse HEAD)
declare -A names=()
blobs=()
for source in "${sources[@]}"; do
  if [[ ! "$source" =~ ^problems/[A-Za-z0-9_.-]+/([A-Za-z0-9_.-]+/)*[A-Za-z0-9_.-]+\.tex$ || "/$source/" == *'/../'* || "/$source/" == *'/./'* ]]; then
    echo "Expected an exact problem-local .tex path: $source" >&2
    exit 2
  fi
  read -r mode kind blob name <<< "$(git ls-tree "$revision" -- "$source")"
  if [[ "$mode" != 100644 && "$mode" != 100755 ]] || [[ "$kind" != blob || "$name" != "$source" || ! -f "$source" || -L "$source" ]] || [[ "$(git hash-object -- "$source")" != "$blob" ]]; then
    echo "Source is not an unchanged regular tracked file: $source" >&2
    exit 2
  fi
  stem=${source##*/}; stem=${stem%.tex}
  if [[ -v 'names[$stem]' ]]; then
    echo "Duplicate output basename: $stem" >&2
    exit 2
  fi
  names[$stem]=1
  blobs+=("$blob")
done
# Never mix outputs from an earlier run with this revision.
mkdir -p "$(dirname -- "$out")"
mkdir -- "$out"
printf '%s\n' "$revision" > "$out/source-revision.txt"
printf 'path\tblob\n' > "$out/source-manifest.tsv"
for i in "${!sources[@]}"; do
  printf '%s\t%s\n' "${sources[i]}" "${blobs[i]}" >> "$out/source-manifest.tsv"
done
for source in "${sources[@]}"; do
  stem=${source##*/}; stem=${stem%.tex}
  for pass in 1 2; do
    pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error -output-directory="$out" "$source" > "$out/$stem.pass$pass.txt" 2>&1 || { tail -n 40 "$out/$stem.pass$pass.txt" >&2; exit 1; }
  done
  if grep -Eq 'LaTeX Warning: (There were undefined references|Reference .* undefined|Citation .* undefined)' "$out/$stem.log"; then
    echo "Unresolved references: $source" >&2
    exit 1
  fi
  test -s "$out/$stem.pdf"
done
