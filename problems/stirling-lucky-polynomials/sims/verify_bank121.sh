#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
g++ -O3 -march=native -std=c++17 projected_bank121.cpp -lgmpxx -lgmp -o "$work/bank"
run() {
  local m=$1 r=$2 gn=$3 lo=$4 hi=$5
  "$work/bank" "$m" "$r" "$gn" 1000 "$lo" "$hi" "$work/m$m" 2>&1 | tee "$work/m$m.log"
  for ((s=lo;s<=hi;s++)); do grep -q "^PASS s $s$" "$work/m$m.log"; done
}
run 11 4 1176 4 7
run 13 5 1215 4 4
run 15 6 1245 3 4
run 17 7 1269 3 3
run 19 8 1280 3 3
run 21 9 1285 2 3
run 23 10 1289 1 2
run 25 11 1292 0 1
echo "PASS sharp odd inward comparison, seed 25"
