#!/usr/bin/env python3
"""Finite diagnostics for the high-cap and subcubic order theorems.
Requires pinned cactus_cap_depth19.py in same directory. No nonstdlib dependencies.
Computes exact rational dimensions by the path/support decomposition; analytic
proof in cactus-subcubic-order-agent19.md is not limited to these cases.
"""
from cactus_cap_depth19 import intervals, cf, edge
from collections import Counter
from itertools import product
import random


def check_local(m, c):
    ds = [min(a, m-a) for a in c]
    D = max(ds)
    for k in intervals(m,c):
        d = min(k,m-k)
        if d>D:
            assert d==D+1 and k==m-D-1, (m,c,k)
            assert all(a>=m-D for a in c), (m,c,k)
            assert (len(c)+1)%2 and ds.count(D)>=2, (m,c,k)


def check_costs(m, ell):
    """Relax complete rooted grammar on small cycle lengths (at most ell+2).
    At each nonroot cycle vertex, a single external bridge is allowed, as in
    a subcubic cactus. Root can additionally have a bridge; tensor caps take
    min, so no additional lengths can arise from root products. Costs record
    number of vertices, not number of blocks. Repeated relaxation is exact for
    this finite grammar, with all positive cost productions.
    """
    INF=10**9
    costs=[INF]*(m+1);costs[m]=1
    lengths=tuple(sorted(set([ell,ell+2,4,6])))
    lengths=tuple(n for n in lengths if n<=5 or m<=4)
    rows=[]
    for n in lengths:
        if n%2 and n<ell: continue
        for c in product(range(1,m+1),repeat=n-1):
            outputs=tuple(intervals(m,c))
            # a non-full cap on cycle must come via a bridge from K_(m-a).
            inputs=tuple(m-a for a in c if a<m)
            rows.append((n,inputs,outputs))
        cf.cache_clear()
    while True:
        old=costs.copy()
        for a in range(1,m): costs[a]=min(costs[a],1+old[m-a])
        for n,inputs,outputs in rows:
            w=n+sum(old[a] for a in inputs)
            for k in outputs: costs[k]=min(costs[k],w)
        if old==costs: break
    for k in range(1,m):
        d=min(k,m-k); high=(ell+1)*(2**d-1)-1
        expect=high+(k<m-k)
        assert costs[k]==expect,(m,ell,k,costs[k],expect)
    return len(rows)


def check_seeds():
    total=0
    for m in range(2,31):
        for ell in (3,5,7,9,11):
            full=(m,)*(ell-1)
            assert m-1 in intervals(m,full)
            for d in range(2,m//2+1):
                a=m-d+1
                c=(a,a)+(m,)*(ell-3)
                assert m-d in intervals(m,c),(m,ell,d)
                assert a in edge(m,edge(m,Counter({a:1})))
                total+=1
            cf.cache_clear()
    return total

if __name__=='__main__':
    total=0
    for m in range(2,7):
        for n in range(3,7):
            for c in product(range(1,m+1),repeat=n-1):
                check_local(m,c);total+=1
            cf.cache_clear()
            print('LOCAL PASS',m,n,total,flush=True)
    rng=random.Random(1912103)
    for _ in range(500):
        m=rng.randrange(2,14);n=rng.randrange(3,15)
        check_local(m,tuple(rng.randrange(1,m+1) for _ in range(n-1)))
        total+=1;cf.cache_clear()
    print('LOCAL TOTAL',total,flush=True)
    print('SEED TOTAL',check_seeds(),flush=True)
    count=0
    for m in range(2,8):
        for ell in (3,5):
            count+=check_costs(m,ell)
            print('COST PASS',m,ell,count,flush=True)
    print('ALL PASS',total,count,flush=True)
