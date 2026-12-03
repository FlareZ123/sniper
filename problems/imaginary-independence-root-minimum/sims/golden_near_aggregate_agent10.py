#!/usr/bin/env python3
"""Aggregate complete single-poset nearstrong shards; reject missing/open cases.
Usage: python3 golden_near_aggregate_agent10.py r last-slack directory
Each p.out must contain the complete output of nearstrong r k p p+1 k.
The CASE rows are code-weighted, and signatures are unioned per mark code.
"""
import pathlib, sys
r,k=int(sys.argv[1]),int(sys.argv[2])
d=pathlib.Path(sys.argv[3])
n={10:112,11:359}[r]
codes={10:[7,21,28,29,31,55,58,59,62,63,126,127,183,184,185,187,191,207,221,223,254,255,495,511],11:[13,15,31,63]}[r]
sums=[0]*11
minimum=None
signatures={c:set() for c in codes}
total=0
for p in range(n):
    f=d/f"{p}.out"
    seen=set()
    for line in f.read_text().splitlines():
        if not line.startswith("CASE "):
            continue
        a=line.split()
        assert len(a)==27 and int(a[1])==p and a[18]=="g",line
        c=int(a[2])
        assert c in signatures and c not in seen,line
        seen.add(c)
        nums=list(map(int,a[6:17]))
        assert all(x>=0 for x in nums)
        assert nums[1]==sum(nums[2:]) and nums[-1]==0,line
        for i,v in enumerate(nums):
            sums[i]+=v
        margin=int(a[17])
        if margin>0:
            minimum=margin if minimum is None else min(minimum,margin)
        if a[5]=="RESIDUAL":
            signatures[c].add(tuple(map(int,a[19:])))
        else:
            assert a[5]=="CLOSED",line
        total+=1
    assert seen, f"missing CASE rows: {p}"
print("AGGREGATE",r,k,"posets",n,"rows",total,"counts",*sums,"min",minimum)
print("SIGNATURES",[(c,len(signatures[c])) for c in codes],"total",sum(map(len,signatures.values())))
