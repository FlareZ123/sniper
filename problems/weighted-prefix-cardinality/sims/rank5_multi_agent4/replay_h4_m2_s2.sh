#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
g++ -O3 -std=c++17 multi_rank5_agent4.cpp -o enumerate
g++ -O3 -std=c++17 multi_graph.cpp -o multi_graph
g++ -O3 -std=c++17 multi_exact.cpp -o multi_exact
./enumerate 2 7 > m2.txt
python3 multi_rank5_agent4.py --m 2 --strict 1 --ranks 4 --rs 2
python3 - <<'PY'
from multi_dual import *
from multi_cpp_search import run_cpp
s=json.load(open('out2-strict1-r4.json'))
assert s['bases']==4500
assert sum(n for j,k,t,n in s['stats'] if j==4 and k==2)==1417
s['bad']=[c for c in s['bad'] if c[2]==2]
assert len(s['bad'])==3083
Path('m2-h4-s2-screen.json').write_text(json.dumps(s))
d=screen('m2-h4-s2-screen.json',2,4,2,1)
Path('m2-h4-s2-dual.json').write_text(json.dumps(d))
assert sum(d['stats'].values())==3083
c=run_cpp('m2-h4-s2-dual.json',2,4,2,maxnodes=3000000,maxtime=60)
assert c['stats']['closed']==len(d['bad']) and not c['bad']
print('PASS: strict H4, marker b^2, degree 2, sparse ranks one and two')
PY
