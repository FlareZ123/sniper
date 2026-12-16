#!/usr/bin/env bash
set -euo pipefail
root="problems/archdeacon-rotation-systems/sims"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

g++ -O3 -std=c++17 -Wall -Wextra "$root/ArchdeaconOdd24.cpp" -o "$tmp/odd24"
"$tmp/odd24" high 4 11 25 49 88 147 >"$tmp/high.log" 2>&1
awk '/^N=10 / { emit=1 } emit { print }' "$tmp/high.log" >"$tmp/high10.log"
if ! grep -q '^N=10 ' "$tmp/high10.log"; then
  echo "The order-10 high family was not generated."
  tail -n 80 "$tmp/high.log"
  exit 2
fi
"$tmp/odd24" odd "$tmp/high10.log" 1 >"$tmp/uniform.log" 2>&1
"$tmp/odd24" odd "$tmp/high10.log" 0 >"$tmp/nonuniform.log" 2>&1
python3 "$root/verify_order11_cap_agent50.py" "$tmp/high10.log" "$tmp/uniform.log" "$tmp/nonuniform.log"
