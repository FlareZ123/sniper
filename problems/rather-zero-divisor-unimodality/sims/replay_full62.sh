#!/bin/sh
# Run from any directory; no network or third-party Python packages needed.
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM
python3 enum_ratio62.py "$work/ratio.json"
c++ -std=c++17 -O3 enum_small62.cpp -o "$work/enum_small"
"$work/enum_small" "$work/small.txt"
python3 exact_cert62.py "$work/ratio.json" "$work/small.txt" "$work/residual.json"
python3 finish62.py "$work/residual.json"
echo "All finite obligations in the complete candidate passed."
