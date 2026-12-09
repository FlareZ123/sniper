#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
for src in multi_rank5_agent4 multi_graph multi_exact multi_frontier negsearch; do
  exe=$src; [[ $src == multi_rank5_agent4 ]] && exe=enumerate
  g++ -O3 -std=c++17 "$src.cpp" -o "$exe"
done
# Regenerate census rather than trusting a cached enumeration.
for m in 0 2; do ./enumerate "$m" 7 > "m$m.txt"; done
python3 multi_rank5_agent4.py --m 0 2 --strict 1 --ranks 3 --rs 1
python3 multi_dual.py --m 2 --j 3 --rs 1 --strict 1
python3 multi_cpp_search.py --m 2 --j 3 --rs 1 --maxnodes "${MAXNODES:-10000000}" --maxtime "${MAXTIME:-60}"
python3 - <<'PY'
import json
from collections import Counter
s0=json.load(open('out0-strict1-r3.json'))
s2=json.load(open('out2-strict1-r3.json'))
d2=json.load(open('dual2-r3-rs1-p0.json'))
c2=json.load(open('cpp2-r3-rs1-p0.json'))
assert s0['bases']==s2['bases']==4976
assert s0['cutoffs'][0]==s2['cutoffs'][0]==6
assert sum(n for j,s,k,n in s0['stats'] if j==3 and s==1)==4976
assert not any(c[2]==1 for c in s0['bad'])
assert sum(d2['stats'].values())==len(s2['bad'])
assert c2['stats']['closed']==len(d2['bad']) and not c2['bad']
assert not c2['stats'].get('open')
print('PASS: strict H3, marker exponent 2, all lengths, sparse rank one')
PY
