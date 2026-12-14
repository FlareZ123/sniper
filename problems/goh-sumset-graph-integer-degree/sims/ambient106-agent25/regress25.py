#!/usr/bin/env python3
"""Literal random/structured actual Goh graph regression; no sampled exclusion."""
from random import Random
from collections import Counter
from transhist25 import solve_profile
import sys
rng=Random(2519)

def row(B,C,p):
    n=2*p
    if not B or not C or B&C:return None
    pb={b%p for b in B};pc={c%p for c in C}
    if len(pb)!=len(B) or len(pc)!=len(C):return None
    S={(b+a)%n for b in B for a in B|C};U=set(range(n))-S
    if len({u%p for u in U})!=len(U):return None
    d=min(sum(x!=y and (x+y)%n in U for y in C) for x in C)
    if not d:return None
    B0={x for x in B if not x%2};C0={x for x in C if not x%2};S0={x for x in S if not x%2}
    m0=len({x%p for x in B0}&{x%p for x in C-C0});m1=len({x%p for x in B-B0}&{x%p for x in C0})
    return (len(B),len(C),len(S),d,len(B0),len(B-B0),len(C0),len(C-C0),len(S0),len(S-S0),0,0,m0,m1,0)

for p in [5,7,11,13,17,29,53,61]:
    n=2*p;stats=Counter();seen=set()
    for _ in range(12000):
        a=rng.randrange(1,p+1);b=rng.randrange(1,p+1);x=rng.randrange(n);y=rng.randrange(n)
        q=rng.randrange(3)
        if q==0:
            B={(x+i)%n for i in range(a) if rng.random()<0.85};C={(y+i)%n for i in range(b) if rng.random()<0.85}-B
        elif q==1:
            B={(x+2*i)%n for i in range(a) if rng.random()<0.8};C={(y+2*i)%n for i in range(b) if rng.random()<0.8}-B
        else:
            B={(i+p*rng.randrange(2)) for i in rng.sample(range(p),a)};C={(i+p*rng.randrange(2)) for i in rng.sample(range(p),b)}-B
        r=row(B,C,p)
        if r is None or r in seen:continue
        seen.add(r);res=solve_profile(r,p,True);assert res in (None,'nontransversal'),(p,r,res,B,C)
        stats['scoped']+=res is None;stats['not_forced']+=res=='nontransversal';stats['mixed_scoped']+=res is None and r[12]+r[13]>0
    print(p,dict(stats),flush=True)
