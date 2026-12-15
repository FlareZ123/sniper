#!/usr/bin/env bash
# Exact all-width replay for the next even inward inequality, A108.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -std=c++17 -O3 -march=native parity_bank108.cpp -lgmp -lgmpxx -o "$tmp/bank"
for spec in '12 4 4 8' '14 5 4 4' '16 6 4 4' '18 7 3 4' '20 8 3 3' '22 9 3 3' '24 10 2 3' '26 11 1 2' '28 12 0 1'; do
  read -r m r lo hi <<< "$spec"
  "$tmp/bank" "$m" "$r" 3 10 "$lo" "$hi" "$tmp/m$m" >"$tmp/m$m.log" 2>&1 || { cat "$tmp/m$m.log"; exit 1; }
  for ((s=lo;s<=hi;s++)); do grep -qx "PASS s $s" "$tmp/m$m.log"; done
  echo "PASS seed $m widths $lo..$hi"
done
echo "PASS sharp next even comparison: all widths at seed 28, n26 obstruction"
