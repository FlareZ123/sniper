#!/usr/bin/env bash
# Exact repair of the old edge-uncolored quotient. Run from any directory.
set -euo pipefail
cd "$(dirname "$0")"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
g++ -O3 -march=native -std=c++20 direct_witness_csp38_v5.cpp -o "$work/v5"
for kd in 10:11 11:11 11:12 12:12 13:12 12:13 13:13 14:13; do
  k="${kd%:*}"
  d="${kd#*:}"
  echo "repair k=$k d=$d"
  python3 deficit_colored_roots38.py "$k" "$d" --repair > "$work/roots.txt"
  if [[ "$d" == 11 || "$kd" == 11:12 ]]; then
    stream="$work/roots.txt"
  else
    python3 filter_repair_roots38.py "$work/roots.txt" > "$work/ambiguous.txt"
    stream="$work/ambiguous.txt"
  fi
  sha256sum "$stream"
  "$work/v5" -1 1 1000000000 0 < "$stream"
done
