"""Replay the exact finite modular rank-exception census."""
import sys,subprocess
from math import isqrt
from pathlib import Path
shard=int(sys.argv[1]);shards=int(sys.argv[2]);assert 0<=shard<shards
primes=[p for p in range(257,1153) if all(p%d for d in range(2,isqrt(p)+1))]
jobs=[(p,w) for p in primes for w in (9,10,11) if p<=w*2**(16-w)]
assert len(primes)==136 and len(jobs)==213
selected=jobs[shard::shards]
rows=[]
for p,w in selected:
    lines=subprocess.check_output(["./exceptions",str(p),str(w)],text=True).splitlines()
    assert len(lines)==1,lines[:10]
    a=lines[0].split();assert a[:4]==["DONE",str(p),str(w),str(w+11)]
    d={k:int(v) for k,v in (s.split("=") for s in a[4:])}
    assert d["exceptions"]==0 and d["leaves"]==d["rect"]+d["lowr"]
    rows.append([p,w,*d.values()]);print(lines[0],flush=True)
Path(f"exceptions-{shard}.csv").write_text("p,w,parts,leaves,lowr,rect,exceptions,nodes,tries\n"+"\n".join(",".join(map(str,row)) for row in rows)+"\n")
print("EXCEPTION SHARD PASS",shard,shards,len(rows),flush=True)
