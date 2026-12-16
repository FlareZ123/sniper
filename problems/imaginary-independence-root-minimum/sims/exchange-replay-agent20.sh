#!/usr/bin/env bash
set -euo pipefail
export OPENBLAS_NUM_THREADS=1
P="$(cd "$(dirname "$0")" && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
g++ -O3 -std=c++17 "$P/exchange-atlas-agent20.cpp" -o "$T/atlas"
python3 - "$P" <<'PY'
import importlib.util,sys
from pathlib import Path
spec=importlib.util.spec_from_file_location('overlap',Path(sys.argv[1])/'overlap-exchange-agent20.py')
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
for r,k,h,lo in [(9,8,2,3),(9,8,3,3),(10,7,2,3),(10,7,3,2)]:
    for s in range(lo,k):
        p=mod.LP(r,k,s,h);p.build();res,cert=p.solve()
        assert res.status==2 and cert is not None,(r,k,h,s,res.message)
        w=cert[2];assert len(w)==len(p.rows) and all(x>=0 for x in w)
        col=[0]*p.N
        for wi,row in zip(w,p.rows):
            for i,x in row.items():col[i]+=wi*x
        rhs=sum(wi*b for wi,b in zip(w,p.b));assert min(col)>=0 and rhs<0
        print('large exchange PASS',r,k,h,s,rhs,flush=True)
PY
run() { python3 "$P/exchange-small-agent20.py" "$@" --exe "$T/atlas" --seconds 1200; }
for b in 2 4 6 8; do run 9 8 2 star "$b"; done
for b in 3 6; do run 9 8 3 star "$b"; done
for b in 2 4 6; do run 10 7 2 star "$b"; done
for b in 3 6; do run 10 7 3 star "$b"; done
for mask in 9 11 15; do
  run 9 8 2 pair "$mask"
  run 9 8 3 pair "$mask"
  run 10 7 2 pair "$mask"
done
echo 'PASS: all specified small and large exchange cases excluded'
