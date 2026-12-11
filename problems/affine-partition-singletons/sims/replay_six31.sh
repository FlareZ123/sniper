#!/bin/sh
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM
cd "$work"
for x in Local Geom Mom Higher Dump Rows; do
  g++ -std=c++17 -O3 "$here/Six${x}31.cpp" -o "$x"
done
./Local 6 > local6.txt
./Local 7 > local7.txt
python3 "$here/SixPrep31.py"
./Geom 1 < allow.txt > geom.txt
./Mom 0 > mom0.txt
./Mom 1 > mom1.txt
./Higher 0 > high0.txt
./Higher 1 > high1.txt
test "$(wc -l < high0.txt)" -eq 360
test ! -s high1.txt
./Dump > outpoints.txt
./Rows > rowpass.txt
test ! -s rowpass.txt
python3 "$here/SixCertificates31.py"
python3 "$here/SixHyper31.py"
python3 "$here/SixPaired31.py"
if command -v lean >/dev/null 2>&1; then
  for x in Inv Odd Terminal Hyper; do
    lean --error=hasSorry "$here/Six${x}31.lean"
  done
fi
