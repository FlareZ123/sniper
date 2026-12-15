#!/usr/bin/env bash
set -euo pipefail
ROOT="problems/forest-quiver-zeta-residues/sims"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
shopt -s nullglob
for src in "$ROOT"/*.cpp.gz "$ROOT"/*.py.gz; do
  base="$(basename "${src%.gz}")"
  gzip -dc "$src" > "$WORK/$base"
done
cd "$WORK"
g++ -O3 -std=c++17 forest_adjacent_short_lookup75.cpp -lgmpxx -lgmp -o adjlookup75
./adjlookup75 113 113 > adjacent-113.txt
./adjlookup75 116 121 > adjacent-116-121.txt
python3 forest_adjacent_sparse_replay75.py adjacent-113.txt adjacent-116-121.txt
