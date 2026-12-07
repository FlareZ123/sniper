#!/usr/bin/env python3
"""Literal rectangular minimal-pair census versus the terminal-block theorem."""
from itertools import product
from collections import Counter
from math import comb
from random import Random
from naples_aggregate79 import scalar_counts

def literal_minima(a,m):
    """Independent canonical greedy branching + global coordinatewise Pareto."""
    out=[]
    n=len(a)
    def visit(i,H,c):
        if i==n:
            out.append((c,tuple(sorted(H))))
            return
        x=a[i]
        p=min((h for h in H if h>=x),default=None)
        r=max((h for h in H if h<x),default=None)
        if p is not None:
            visit(i+1,H-{p},c+(0,))
        if x not in H and r is not None:
            visit(i+1,H-{r},c+(x-r,))
    visit(0,set(range(1,m+1)),())
    return [(c,H) for c,H in out if not any(d!=c and all(x<=y for x,y in zip(d,c))
                                              for d,_ in out)]

def terminal(a,m):
    h=m-len(a)
    if h==0:
        return 0,()
    counts=Counter(a)
    holes=[]
    q=0
    for p in range(1,m+1):
        q+=counts[p]
        if q:
            q-=1
        else:
            holes.append(p)
            if len(holes)==h:
                return p,tuple(holes)
    raise AssertionError("not enough classical holes")

def reduced(a,m):
    r,holes=terminal(a,m)
    inds=[i for i,x in enumerate(a) if x>r]
    local=tuple(a[i]-r for i in inds)
    assert len(inds)==m-r
    out=[]
    for c,H in literal_minima(local,m-r):
        assert not H
        v=[0]*len(a)
        for i,k in zip(inds,c):
            v[i]=k
        out.append((tuple(v),holes))
    return out

def count(n,h,q=1):
    P=scalar_counts(n,q)[2]
    if h==0:
        return P[n]
    return sum(comb(n,k)*P[k]*(1 if k==n else h*(h+n-k)**(n-k-1))
               for k in range(n+1))

def check():
    words=pairs=0
    for n in range(6):
        for m in range(max(n,1),9):
            hist=Counter()
            for a in product(range(1,m+1),repeat=n):
                x=literal_minima(a,m)
                y=reduced(a,m)
                assert set(x)==set(y),(n,m,a,x,y)
                assert len(x)==len(set(x))
                hist.update(sum(c>0 for c in v) for v,_ in x)
                words+=1
                pairs+=len(x)
            for q in (0,1,2,3,7):
                assert sum(q**k*v for k,v in hist.items())==count(n,m-n,q),(n,m,q)
    rng=Random(7917)
    for i in range(2000):
        n=rng.randrange(1,11)
        m=rng.randrange(n,n+9)
        a=tuple(rng.randrange(1,m+1) for _ in range(n))
        assert set(literal_minima(a,m))==set(reduced(a,m)),(n,m,a)
    print("PASS",words,"exhaustive words,",pairs,"minimal pairs, 2000 random words")
if __name__=="__main__":
    check()
