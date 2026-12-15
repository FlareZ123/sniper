#!/usr/bin/env python3
"""Independent exact scalar replay; signed-corner expansion and anchor order."""
from itertools import product, permutations
from functools import cache
from math import prod
P=list(permutations(range(3)))
S=range(1,8)
# Generate every upper set from its minimal antichain, independently.
U=sorted({tuple(t for t in S if any(s&t==s for s in A)) for b in range(1,128) for A in [tuple(s for s in S if b>>(s-1)&1)] if all(a&b!=a and a&b!=b for i,a in enumerate(A) for b in A[i+1:])})
assert len(U)==18
@cache
def sig(m,p):
    vals=[1,1,1]
    for _ in range(m): vals=[1+vals[2], vals[0]+vals[2], vals[1]+vals[2]]
    return [1]+[vals[max(P[p][i] for i in range(3) if s>>i&1)] for s in S]
@cache
def retain(s,d):
    return sum((s>>i&1)<<j for j,i in enumerate(i for i in range(3) if i!=d))
@cache
def join(bs,ns):
    V=[sig(n,max(0,b-1)) for n,b in zip(ns,bs)]
    if len(bs)==2:return [prod(v[s] for v in V) for s in range(8)]
    return [1]+[sum(prod(V[d][retain(s,d)+4*e] for d in range(3)) for e in range(2)) for s in S]
def coords(bs):return product(*(range(4) if b else [0] for b in bs))
def lengths(bs,cs):return product(*([(0,1)] if not b else ([(1,1)] if not c else [(c+1,1),(c,-1)]) for b,c in zip(bs,cs)))
def corner(bs,cs,p):
    ans=[0]*8
    for nsx in lengths(bs,cs):
        ns,sg=zip(*nsx); v=join(bs,ns); w=sig(sum(ns)+(len(bs)==3),p); z=prod(sg)
        for s in S:ans[s]+=z*(v[s]-w[s])
    return ans
for k in (2,3):
    count=check_count=0;min_base=999999
    for bs in product(range(7),repeat=k):
        # Increasing singleton value at length 4, stable tie by vertex index.
        z=join(bs,tuple(4 if b else 0 for b in bs))
        ix=sorted(range(3),key=lambda i:z[1<<i])
        p=P.index(tuple(ix.index(i) for i in range(3)))
        for c in coords(bs):
            a=corner(bs,c,p)
            for u in U:
                assert sum(a[s] for s in u)>=0,(bs,c,p,u,a)
                check_count+=1
        if sum(b>0 for b in bs)>=2:
            gap=sum(corner(bs,(0,)*k,p))
            assert gap>0,(bs,gap)
            min_base=min(min_base,gap)
        count+=1
    print(k,count,check_count,min_base)
