#!/usr/bin/env bash
# Full kernel replay, without native_decide or unchecked external certificates.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir lean
cp "$src"/../lean-agent9/{GreedyCore9,RepSearch9,GreedyPrefix9}.lean lean/
cp "$src"/{Box45,Digits45}.lean lean/
g++ -std=c++17 -O3 "$src/bh_interval.cpp" -o bh_interval
./bh_interval 311
./bh_interval 312
sha256sum certificate-311.txt certificate-312.txt
python3 "$src/verify45.py"
python3 "$src/make_lean45.py"
cd lean
export LEAN_PATH=.
for f in GreedyCore9 RepSearch9 GreedyPrefix9 Box45 Digits45; do
  lean -j 1 -o "$f.olean" "$f.lean"
done
while IFS= read -r f; do
  echo "START $f $(date -u +%T)"
  lean -j 1 -o "$f.olean" "$f.lean"
  echo "PASS $f $(date -u +%T)"
done < build-order.txt
