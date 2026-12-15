#!/usr/bin/env bash
set -euo pipefail

root="problems/archdeacon-rotation-systems"
src="$root/sims/ArchdeaconOdd24.cpp"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

g++ -O3 -std=c++17 -Wall -Wextra "$src" -o "$tmp/odd24"
g++ -O3 -std=c++17 -Wall -Wextra "$root/sims/verify_pair_gluing_agent35.cpp" -o "$tmp/verify-gluing"
"$tmp/verify-gluing"
"$tmp/odd24" high 4 11 25 49 88 144 227 340 491 >"$tmp/high13.log" 2>&1

if ! grep -q '^high m=13 ' "$tmp/high13.log"; then
  echo "The exhaustive chain did not reach order 13."
  tail -n 80 "$tmp/high13.log"
  exit 2
fi

awk '/^N=13 / { emit=1 } emit { print }' "$tmp/high13.log" >"$tmp/order13.log"
if ! grep -q '^N=13 .*low checked=0$' "$tmp/order13.log"; then
  echo "Order-13 high family is nonempty or the terminal census is malformed:"
  cat "$tmp/order13.log"
  exit 1
fi
if grep -q '^class ' "$tmp/order13.log"; then
  echo "A candidate with at least 491 planar quartets was found:"
  cat "$tmp/order13.log"
  exit 1
fi

echo "PASS: exhaustive two-deletion gluing found no order-13 system with p >= 491."
grep '^high m=' "$tmp/high13.log"
grep '^N=13 ' "$tmp/high13.log"
