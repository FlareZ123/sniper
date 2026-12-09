#!/usr/bin/env python3
"""Reconstruct all reported non-tight multisets, with exact rational arithmetic."""
import sys, collections, runpy
from pathlib import Path
from fractions import Fraction as F
module=runpy.run_path(str(Path(__file__).with_name('golden-rootclique-pivot-agent69.py')))
DUALS,T,dot,inverse=(module[x] for x in ('DUALS','T','dot','inverse'))
cap,B=map(int,sys.argv[1:3])
rows=[tuple(map(int,l.split())) for l in open(sys.argv[3]) if int(l.split()[0])<=cap]
w,D=DUALS[cap]
tight=[r for r in rows if D*r[0]*r[1]==dot(w,r[2:6])]
assert len(tight)==4
M=inverse([[F(r[i+2],r[1]) for r in tight] for i in range(4)])
tr=lambda v:tuple(dot(row,v) for row in M)
cnt=integ=nonneg=witness=0
seen=set()
for p in sys.argv[4:]:
    for l in open(p):
        a=l.split(); assert a[0]=='candidate'
        ids=tuple(sorted(map(int,a[1:]))); cnt+=1
        assert all(0<=i<len(rows) and rows[i] not in tight for i in ids)
        if ids in seen: continue
        seen.add(ids); cost=sum(rows[i][0] for i in ids); assert cost<=B
        v=tuple(F(T[j])-sum(F(rows[i][j+2],rows[i][1]) for i in ids) for j in range(4))
        q=tr(v)
        if any(t.denominator!=1 for t in q): continue
        integ+=1
        if min(q)<0: continue
        nonneg+=1; n=cost+sum(t*r[0] for t,r in zip(q,tight))
        if n>B: continue
        witness+=1; print('WITNESS',n,'tight',q,'other',collections.Counter(ids))
        print([rows[i] for i in ids])
print('candidates',cnt,'unique',len(seen),'integral',integ,'nonnegative',nonneg,'witnesses',witness)
if (cap,B)==(9,145): assert (cnt,len(seen),integ,nonneg,witness)==(456,18,0,0,0)
