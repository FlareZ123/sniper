#!/usr/bin/env python3
"""Exact necessary conductor-cover search for odd three-prime-power ranks."""
from itertools import product, combinations_with_replacement
from functools import lru_cache
from math import prod
import argparse

def phi(p,e):return (p-1)*p**(e-1) if e else 1

def search(P,E,limit=500000):
    A,B,C=sorted(p**e for p,e in zip(P,E));T=A*B+C-1
    grid=list(product(*(range(e+1) for e in E)))
    weight=lambda x:prod(phi(p,e) for p,e in zip(P,x))
    blocks=[x for x in grid if weight(x)<T];w=list(map(weight,blocks))
    index={x:i for i,x in enumerate(grid)};bits=[1<<i for i in range(len(blocks))]
    req=[set() for _ in grid]
    for i,j in combinations_with_replacement(range(len(blocks)),2):
        if w[i]+(w[j] if j!=i else 0)>=T:continue
        for x in product(*(range(a+1) if a==b else (max(a,b),) for a,b in zip(blocks[i],blocks[j]))):
            req[index[x]].add(bits[i]|bits[j])
    # Absence of mixed top at any axis implies the two-factor CRT bound
    # by the no-mixed-top restriction and lower-level surplus argument.
    for k in range(3):
        req.append({bits[i] for i,x in enumerate(blocks) if x[k]==E[k] and any(x[j] for j in range(3) if j!=k)})
    rows=set()
    for row in req:
        singles=0
        for m in row:
            if m.bit_count()==1:singles|=m
        row=frozenset(m for m in row if m.bit_count()==1 or not m&singles)
        if not row:return T,0,True,None
        rows.add(row)
    rows=sorted(rows,key=lambda s:(len(s),tuple(sorted(s))))
    keep=[]
    for row in rows:
        if not any(x<=row for x in keep):keep.append(row)
    @lru_cache(maxsize=400000)
    def cost(s):
        c=0
        while s:
            b=s&-s;s^=b;c+=w[b.bit_length()-1]
        return c
    seen=set();stopped=False;witness=None
    def dfs(s,c):
        nonlocal stopped,witness
        if stopped or witness is not None or s in seen:return
        seen.add(s)
        if len(seen)>limit:stopped=True;return
        best=None
        for row in keep:
            if any(m&s==m for m in row):continue
            cand={m&~s for m in row if c+cost(m&~s)<T}
            if not cand:return
            if best is None or len(cand)<len(best):best=cand
            if len(best)==1:break
        if best is None:
            witness=[blocks[i] for i in range(len(blocks)) if s>>i&1];return
        singles=0
        for m in best:
            if m.bit_count()==1:singles|=m
        for m in sorted(best,key=lambda m:(cost(m),m)):
            if m.bit_count()>1 and m&singles:continue
            dfs(s|m,c+cost(m))
            if stopped or witness is not None:return
    dfs(0,0)
    return T,len(seen),not stopped,witness

PROFILES=[((3,5,7),(4,2,2)),((3,5,11),(2,3,2)),((3,5,11),(3,3,2)),((3,5,11),(4,3,2)),((5,7,11),(3,2,2))]+[((3,5,7),E) for E in [(2,5,4),(3,5,4),(6,4,2),(2,6,5),(4,5,4),(6,4,3),(3,6,5),(5,5,4),(4,6,5)]]
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--one',nargs=6,type=int);ap.add_argument('--limit',type=int,default=500000);a=ap.parse_args()
    cases=[(tuple(a.one[:3]),tuple(a.one[3:]))] if a.one else PROFILES
    for P,E in cases:
        T,n,complete,witness=search(P,E,a.limit)
        print(P,E,T,n,complete,witness,flush=True)
        assert complete and witness is None
