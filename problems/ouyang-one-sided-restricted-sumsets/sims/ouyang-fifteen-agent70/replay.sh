#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cxx="${CXX:-g++}"
"$cxx" -O3 -std=c++17 first47match.cpp -o "$work/shapes"
"$cxx" -O3 -std=c++17 gap47.cpp -o "$work/gap"
"$cxx" -O3 -std=c++17 dual47.cpp -o "$work/dual"
"$work/shapes" > "$work/shapes.txt"
diff -u expected-shapes.txt "$work/shapes.txt"
"$work/gap" "$work/shapes.txt" > "$work/gap.txt"
diff -u expected-gap.txt "$work/gap.txt"
for i in 0 1 2 3; do
  "$work/dual" "$work/gap.txt" "$i" "$((i+1))"
done
"${LEAN:-lean}" --error=hasSorry -DwarningAsError=true Ouyang47Agent70.lean
