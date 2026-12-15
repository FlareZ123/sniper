#!/usr/bin/env python3
"""Exhaustive comparison-sign template search for 3-cycle-free real matrices.
A nonzero triple of difference-sign patterns is realizable around a closed
3-walk iff, in each coordinate, all signs are zero or both + and - occur.
The grid can realize every such pattern triple on at most 3 levels.
"""
from itertools import product, combinations
from fractions import Fraction
from collections import Counter

zero=(0,0,0)
states=list(product((-1,0,1), repeat=3))
nonzero=[s for s in states if s!=zero]
idx={s:i for i,s in enumerate(nonzero)}
pairs=[(idx[s],idx[tuple(-x for x in s)]) for s in nonzero
       if s<tuple(-x for x in s)]
assert len(pairs)==13
def bad(a,b,c):
    return all((x==y==z==0) or (min(x,y,z)<0<max(x,y,z))
               for x,y,z in zip(a,b,c))
# Distinct triples suffice: repetition would force an opposite pair.
for a,b in combinations(nonzero,2):
    if bad(a,a,b) or bad(a,b,b):
        assert tuple(-x for x in a)==b
for a in nonzero:
    assert not bad(a,a,a)
forbidden=[(1<<i)|(1<<j)|(1<<k)
           for i,j,k in combinations(range(26),3)
           if bad(nonzero[i],nonzero[j],nonzero[k])]
need=[[] for _ in nonzero]
for mask in forbidden:
    for i in range(26):
        if (mask>>i)&1:
            need[i].append(mask^(1<<i))
# Pairwise decomposability iff each of the 8 anchored mixed differences is 0.
corners=list(product((-1,1),repeat=3))
def col(s):
    out=[]
    for c in corners:
        out.append((-1)**sum(x==0 for x in s)
                   if all(x==0 or x==y for x,y in zip(s,c)) else 0)
    return out
cols=[col(s) for s in nonzero]
target=[-x for x in col(zero)]
# Exhaust every admissible binary support, using exact integer mixed differences.
counts=Counter()
found=[]
def dfs(k,mask,v):
    counts[k]+=1
    if k==len(pairs):
        if v==target:
            S=[zero]+[s for i,s in enumerate(nonzero) if mask>>i&1]
            found.append(S)
            print("BINARY TEMPLATE",S,flush=True)
        return
    for i in pairs[k]:
        if not any(mask&m==m for m in need[i]):
            dfs(k+1,mask|(1<<i),[a+b for a,b in zip(v,cols[i])])
    dfs(k+1,mask,v)
dfs(0,0,[0]*8)
print("prefix counts",sorted(counts.items()))
print("TOTAL BINARY TEMPLATES",len(found))
