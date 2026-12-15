#!/usr/bin/env bash
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
out=${1:?output directory required}
nmax=${2:-200}
mkdir -p "$out"

g++ -O3 -std=c++17 "$here/collapsed_lucky72.cpp" -lgmpxx -lgmp -o "$out/lucky72"

# Independent literal insertion enumeration validates every cutoff row through n=9.
"$out/lucky72" 9 --grouped --max >"$out/n9.txt" 2>"$out/n9.log"
python3 "$here/check_collapsed_lucky72.py" "$out/n9.txt"

# Exact GMP recurrence: search all coefficients through nmax for a unimodality failure.
"$out/lucky72" "$nmax" --grouped >"$out/rows.txt" 2>"$out/rows.log"
python3 "$here/verify_agent41_p47_unimodality.py" "$out/rows.txt" "$nmax"

echo "PASS Agent 41 exact P47 scan through n=$nmax"
