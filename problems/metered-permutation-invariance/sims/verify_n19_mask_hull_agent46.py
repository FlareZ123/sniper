#!/usr/bin/env python3
"""Exact independent rate/prefix bridge. A nonseparating trace is not a counterexample."""
from fractions import Fraction as F
import re,sys
def load(path,sign,t):
    rows={}; cap=None; P=1
    for line in open(path):
        if line.startswith("n="):
            cap=int(re.search(r"cap=(\d+)",line)[1])
            assert int(re.search(r"t=(\d+)",line)[1])==t
            assert int(re.search(r"sign=(-?\d+)",line)[1])==sign
            assert int(re.search(r"n=(\d+)",line)[1])==19
        m=re.match(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+)",line)
        if not m: continue
        h,d,mn,mx,empty,a,b=map(int,m.groups())
        assert cap and h==len(rows) and -cap<=mn<=empty<=mx<=cap
        assert sign*mn>0 and sign*mx>0 and b>0
        if h: assert d>0; P*=d
        else: assert d==0 and empty==sign*cap
        rows[h]=(F(sign*empty*P,cap),F(a,b))
    assert len(rows)>24
    return rows,[(h-1+t,r,rows[h-1+t][0]) for h,(_,r) in rows.items()
                 if h>0 and r>0 and h-1+t in rows]
def bounds(rows,tails,m,lower):
    candidates=[v*r**(m-k) for k,r,v in tails if k<=m]
    if m in rows: candidates.append(rows[m][0])
    return (max if lower else min)(candidates)
lo,lr=load(sys.argv[1],1,10)
hi,hr=load(sys.argv[2],-1,11)
if len(sys.argv)==5:
    from mask_hull_optimize_agent46 import load_hull,optimize
    for path,rows,tail,t,sign in ((sys.argv[3],lo,lr,10,1),(sys.argv[4],hi,hr,11,-1)):
        n,tt,L,K,O,ss,h,D,H=load_hull(path)
        assert (n,tt,ss)==(19,t,sign) and h+t in rows
        base,front=optimize(t,sign,D,H)
        print("Mask",t,"base",base,"strongest",front[0][:2],"masks",len(H),"points",sum(map(len,H.values())))
        for r,f,u in front:
            tail.append((h+t,r,rows[h+t][0]*(f if sign>0 else 1/f)))
H=min(max(lo),max(hi))
print("Best permanent rates:",max(r for k,r,v in lr),min(r for k,r,v in hr))
bad=[]; best=None
for m in range(24,H+1):
    L,U=bounds(lo,lr,m,True),bounds(hi,hr,m,False)
    if L<=U: bad.append(m)
    if best is None or L/U<best[0]: best=(L/U,m)
print("Finite range 24..",H,"unseparated",bad,"minimum ratio",best)
pairs=[]
for a,r,x in lr:
    for b,s,y in hr:
        if max(a,b)<=H and r>=s:
            ratio=(x*r**(H-a))/(y*s**(H-b))
            if ratio>1:pairs.append((ratio,r,s,a,b))
if pairs and not bad:
    ratio,r,s,a,b=max(pairs)
    print("ALL LENGTHS >=24 CERTIFIED; anchor",H,"lower anchor",a,"upper anchor",b,
          "lower rate",r,"upper rate",s,"tail ratio",ratio)
else:
    print("OPEN: finite or permanent separation absent; no claim of actual reversal")
    sys.exit(1)
