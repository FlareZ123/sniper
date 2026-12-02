#!/usr/bin/env python3
"""Exact labelled t=2 and t=3 local rectangle presentations."""
from itertools import product, permutations, combinations
from collections import Counter

def local(n,m,cross):
    A=list(product(range(n),range(m))); B=A[:]; t=2 if cross else 3
    if cross:
        A=[(x,y) for x,y in A if x==0 or y==0]
        B=[(x,y) for x,y in B if x==1 or y==1]
    def adjacent(a,b): return a[0]!=b[0] and a[1]!=b[1]
    def dom(side,opposite): return all(any(adjacent(a,b) for a in side) for b in opposite)
    edges=[(a,b) for a in A for b in B if adjacent(a,b)]
    def compatible(M): return all(i==k or not adjacent(a,b) for i,(a,_) in enumerate(M) for k,(_,b) in enumerate(M))
    matches=[p for p in permutations(edges,t) if compatible(p)]
    good={p:(dom([a for a,b in p],B),dom([b for a,b in p],A)) for p in matches}
    ids={p:i for i,p in enumerate(p for p in matches if any(good[p]))}
    cols=[]; sizes=Counter(); zero=0
    for M in permutations(edges,t-1):
        if not compatible(M):continue
        aa=[a for a in A if all(not adjacent(a,b) for _,b in M)]
        bb=[b for b in B if all(not adjacent(a,b) for a,_ in M)]
        if len(aa)<2 or len(bb)<2:continue
        zs=[(a,b) for a,b in product(aa,bb) if not adjacent(a,b)]
        if not zs:zero+=1
        a0,b0=zs[0] if zs else (aa[0],bb[0]);
        for l in range(t):
            for a,b in product(aa,bb):
                if a==a0 or b==b0:continue
                col={}
                for x,y,s in [(a,b,1),(a0,b,-1),(a,b0,-1),(a0,b0,1)]:
                    p=M[:l]+((x,y),)+M[l:]
                    if p in ids:col[ids[p]]=col.get(ids[p],0)+s
                col={k:v for k,v in col.items() if v}
                if col:cols.append(col);sizes[len(col)]+=1
    assert zero==0
    rank=0
    while True:
        pivot=next(((i,k,v) for i,c in enumerate(cols) for k,v in c.items() if abs(v)==1),None)
        if pivot is None:break
        i,k,v=pivot; base=cols.pop(i);rank+=1
        for c in cols:
            a=c.pop(k,0)*v
            if a:
                for r,b in base.items():
                    if r==k:continue
                    t0=c.get(r,0)-a*b
                    if t0:c[r]=t0
                    elif r in c:del c[r]
    assert not any(cols), 'nonunit residue'
    print(n,m,'cross' if cross else 'full',len(matches),len(ids),dict(sizes),'rank',rank,flush=True)

if __name__=='__main__':
    for n,m in [(2,2),(2,3),(3,3)]:
        for cross in [False,True]:local(n,m,cross)
    for n,m in [(3,4),(4,4),(3,5),(5,5)]:local(n,m,True)
