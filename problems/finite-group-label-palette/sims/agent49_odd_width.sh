#!/usr/bin/env bash
set -euo pipefail
src="$1"
work="$2"
mkdir -p "$work"
cd "$work"
for name in palette_width_glue20_fast palette_width_glue20_seed palette_width_decor_basis20 palette_width_decor_verify20 palette_width_parallel_close20 palette_width_parallel_middle20; do
  g++ -O3 -mavx2 -std=c++17 "$src/$name.cpp" -o "$name"
done
# This is a new odd-mode test, not a replay of even mode 4.
# Seed from the already established odd root-join invariant, then independently check
# every transition of the expanded mode-4 invariant.
./palette_width_glue20_fast 1 1
./palette_width_decor_basis20 1 pw20-1-1.txt
./palette_width_glue20_seed 1 4 0 pw20-1-1.txt decor-missing-1.txt
./palette_width_decor_verify20 1 pw20-1-4.txt 4 decor-missing-1.txt
sha256sum pw20-1-4.txt decor-missing-1.txt
