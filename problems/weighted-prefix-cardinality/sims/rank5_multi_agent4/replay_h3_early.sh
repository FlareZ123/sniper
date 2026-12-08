#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
# Requires replay_h3_m2.sh to have generated executables and m=0 census.
python3 - <<'PY'
from multi_dual import *
from multi_cpp_search import run_cpp
s0=json.load(open('out0-strict1-r3.json'))
s0['bad']=[c for c in s0['bad'] if c[2]==2]
Path('m0-s2-screen.json').write_text(json.dumps(s0))
d=screen('m0-s2-screen.json',0,3,1,1)
Path('m0-s2-dual.json').write_text(json.dumps(d))
c=run_cpp('m0-s2-dual.json',0,3,1,maxnodes=3000000,maxtime=60)
assert len(s0['bad'])==sum(d['stats'].values())
assert c['stats']['closed']==len(d['bad']) and not c['bad']
print('PASS: marker-free strict H3 at degree 2; covers marker exponent>=3')
PY
