#!/bin/bash
# Full exact reproduction, not a quick smoke test. Use a fresh scratch directory.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
work="${1:?pass scratch directory}"
mkdir -p "$work"
cd "$work"
g++ -std=c++20 -O3 -fopenmp "$src/CorankNested11.cpp" -o nested
g++ -std=c++20 -O3 -fopenmp "$src/CorankRank9Residual11.cpp" -o residual
python3 "$src/nested_flow.py"
python3 "$src/CorankRank9Anchor11.py"
./nested 8 373 100 16 ./
echo '04486288239eb41846daa686815c2af7042e375a7c6aeb272c64a7f726b1c0d6  cores8-v16.txt' | sha256sum -c
for a in 0 40000 80000 120000 140000 160000 180000 200000 220000 240000 260000 280000 300000; do
  if ((a<120000)); then b=$((a+40000)); else b=$((a+20000)); fi
  if ((b>311757)); then b=311757; fi
  ./nested --generate-shard cores8-v16.txt "$a" "$b" "shard$a.txt" 16
done
LC_ALL=C sort -m -u shard*.txt > cores9-v16.txt
echo '6e53aefa8f612b1887b5978f2e26b94e13e418b35bba2c780eb6305f6ae1a6e9  cores9-v16.txt' | sha256sum -c
python3 - "$src/rank9-census.json" <<'PY'
import json,sys,subprocess
from pathlib import Path
C=json.load(open(sys.argv[1]))
with open('nested-residual9.txt','wb') as out:
    for a,b,w,p,f,t in C['prefilter']:
        q=subprocess.run(['./nested','9','81','20','16','./','--resume','--start',str(a),'--end',str(b)],capture_output=True,check=True)
        log=q.stderr.decode()
        assert f'MAX_SCOPE {w} RESULT {p} {f} {t}\n' in log, log
        out.write(Path(f'nested-residual9-v16-{a}-{b}.txt').read_bytes())
PY
echo 'c6a8968b94fd4b8118d62cd409dc2b0c7f1db1307450e2da4c5ec65058e468d2  nested-residual9.txt' | sha256sum -c
python3 - "$src" <<'PY'
import json,sys,subprocess
from pathlib import Path
src=Path(sys.argv[1])
C=json.loads((src/'rank9-census.json').read_text())
polys=set()
for a,b,t,r,n,l,c,d,s in C['residual']:
    q=subprocess.run(['./residual','81','20','79012','1000000','nested-residual9.txt',str(a),str(b)],capture_output=True,check=True)
    log=q.stderr.decode()
    expect=f'RESULT {a} {b} cores {b-a} tail {t} raw {r} nodes {n} leaves {l} failures 0 maxcut {c} maxdegree {d} polys {s}'
    assert expect in log,log
    polys.update(map(tuple,json.loads(Path(f'nested-residual9.txt-dense-{a}-{b}.json').read_text())))
assert sorted(polys)==list(map(tuple,json.loads((src/'rank9-exceptions.json').read_text())))
print('complete rank-9 exact census: 6803203 cores, 293272 residual, 68 distinct Schur polynomials, no failures')
PY
