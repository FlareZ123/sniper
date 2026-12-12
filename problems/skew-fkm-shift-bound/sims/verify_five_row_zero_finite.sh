#!/usr/bin/env bash
set -euo pipefail

sim_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

g++ -O3 -std=c++17 "$sim_dir/fiverow37.cpp" -lgmpxx -lgmp -o "$tmp/fiverow37"

ranges=("5 70" "71 90" "91 108" "109 127")
pids=()
for spec in "${ranges[@]}"; do
  read -r lo hi <<< "$spec"
  "$tmp/fiverow37" "$lo" "$hi" 0 "$tmp/fail-$lo.txt" > "$tmp/log-$lo.txt" &
  pids+=("$!")
done

for pid in "${pids[@]}"; do
  wait "$pid"
done

python3 "$sim_dir/verify_five_row_zero_finite.py" "$tmp"/fail-*.txt --logs "$tmp"/log-*.txt --p4
