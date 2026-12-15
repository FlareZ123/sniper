#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -std=c++17 -O3 ../threeout143.cpp -o "$tmp/threeout"
"$tmp/threeout" > "$tmp/profiles"
python3 rank2.py "$tmp/borbits"
for f in quotient150 coloop150 coloop_elig150 onecoloop150 onecoloop_r150 onecoloop_lift150; do
  g++ -std=c++17 -O3 "$f.cpp" -o "$tmp/$f"
done
"$tmp/quotient150" "$tmp/profiles" "$tmp/quotients"
"$tmp/coloop150" "$tmp/profiles" "$tmp/quotients" "$tmp/borbits" > "$tmp/coloop"
"$tmp/coloop_elig150" "$tmp/profiles" "$tmp/coloop" > "$tmp/eligible"
python3 coloop_lift150.py "$tmp/profiles" "$tmp/coloop" "$tmp/eligible"
"$tmp/onecoloop150" "$tmp/profiles" "$tmp/quotients" "$tmp/borbits" > "$tmp/onecoloop"
"$tmp/onecoloop_r150" "$tmp/profiles" "$tmp/onecoloop" "$tmp/r"
"$tmp/onecoloop_lift150" "$tmp/profiles" "$tmp/onecoloop" "$tmp/r" "$tmp/lifts"
echo "PASS: five rank-two kernel classes excluded."
