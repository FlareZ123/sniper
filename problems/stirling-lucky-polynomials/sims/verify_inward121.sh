#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
g++ -O3 -march=native -std=c++17 chain-seed137.cpp -o "$work/seed"
g++ -O3 -march=native -std=c++17 chain-transport121.cpp -o "$work/transport"
g++ -O3 -march=native -std=c++17 projected_lucky121.cpp -lgmpxx -lgmp -o "$work/project"
g++ -O3 -march=native -std=c++17 projected_chain121.cpp -lgmpxx -lgmp -o "$work/chain"
"$work/project" 8 4 "$work/literal" 1 2 3 4 5 6 7 8
python3 - "$work/literal" <<'PY'
import sys
from math import comb
from collections import defaultdict
from projected_lucky121 import Projector,literal
P=Projector(8)
d=defaultdict(int)
for a,z in literal(8,P.B).items():d[a[:4]]+=z
for e in range(1,9):
    raw=open(sys.argv[1]+f".h4.e{e}","rb").read()
    assert len(raw)==16*len(d)
    for x,z in d.items():
        i=sum(comb(t-1,j)-comb(t-1,j-1) for j,t in enumerate(x,1))
        assert int.from_bytes(raw[16*i:16*(i+1)],"little")==P.decode(z,8)[e]
print("PASS all individual C++ projected coefficients, n8 h4")
PY
check_widths() {
  local log=$1 lo=$2 hi=$3
  for ((s=lo;s<=hi;s++)); do
    grep -Eq "^PASS s ${s}( |$)" "$log"
  done
}
"$work/seed" 16 "$work/seed16"
"$work/transport" "$work/seed16" 16 7 1258 1000 5 9 2>&1 | tee "$work/w16.log"
check_widths "$work/w16.log" 5 9
rm "$work/seed16.rows" "$work/seed16.masks"
"$work/chain" 18 8 1278 1000 3 5 "$work/p18" 2>&1 | tee "$work/w18.log"
check_widths "$work/w18.log" 3 5
"$work/chain" 20 9 1283 1000 1 3 "$work/p20" 2>&1 | tee "$work/w20.log"
check_widths "$work/w20.log" 1 3
"$work/chain" 22 10 1287 1000 0 1 "$work/p22" 2>&1 | tee "$work/w22.log"
check_widths "$work/w22.log" 0 1
echo "PASS all adaptive inward-even width classes (seed 22)"
