#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -O3 -std=c++17 Profile20447.cpp -o "$tmp/Profile"
g++ -O3 -std=c++17 Coupled20447.cpp -o "$tmp/Coupled"
g++ -O3 -std=c++17 Heavy20447.cpp -o "$tmp/Heavy"
python3 small_degree20447.py
cd "$tmp"
./Profile > profiles20447.txt
for pair in '12 0' '11 1' '10 1' '10 2' '9 1' '9 2' '9 3'; do
  read -r t h <<< "$pair"
  ./Coupled "$t" "$h" > "pairs$t-$h.out"
done
./Heavy
