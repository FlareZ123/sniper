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
P=1000003
# Every minor has size <=8 and entries -1,0,1, hence |det|<=8^4<P.
# Modular span membership here is equivalent to rational membership.
def add(basis,vec):
    v=[x%P for x in vec]
    for i,u in basis:
        a=v[i]
        if a:
            v=[(x-a*y)%P for x,y in zip(v,u)]
    i=next((i for i,x in enumerate(v) if x),None)
    if i is None:return basis
    inv=pow(v[i],-1,P)
    return basis+[(i,[x*inv%P for x in v])]
def solve_rational(ids):
    A=[[Fraction(cols[j][i]) for j in ids]+[Fraction(target[i])] for i in range(8)]
    piv=[];r=0
    for j in range(len(ids)):
        k=next((k for k in range(r,8) if A[k][j]),None)
        if k is None:continue
        A[k],A[r]=A[r],A[k];d=A[r][j];A[r]=[x/d for x in A[r]]
        for k in range(8):
            if k!=r and A[k][j]:
                a=A[k][j];A[k]=[x-a*y for x,y in zip(A[k],A[r])]
        piv.append(j);r+=1
        if r==8:break
    for row in A:
        assert any(row[:-1]) or row[-1]==0
    x=[Fraction(0)]*len(ids)
    for k,j in enumerate(piv):x[j]=A[k][-1]
    assert all(sum(xj*cols[j][i] for xj,j in zip(x,ids))==target[i] for i in range(8))
    return {zero:Fraction(1),**{nonzero[j]:v for j,v in zip(ids,x) if v}}
counts=Counter()
found=None
def dfs(k,mask,basis):
    global found
    if found is not None:return
    counts[k]+=1
    if len(add(basis,target))==len(basis):
        ids=[i for i in range(26) if mask>>i&1]
        found=solve_rational(ids)
        return
    if k==len(pairs):return
    for i in pairs[k]:
        if not any(mask&m==m for m in need[i]):
            dfs(k+1,mask|(1<<i),add(basis,cols[i]))
    dfs(k+1,mask,basis)
dfs(0,0,[])
print("forbidden distinct triples",len(forbidden))
print("prefix counts",sorted(counts.items()))
if found is None:
    print("NO comparison-sign pairwise-decomposable template")
else:
    print("FOUND template:",sorted(found.items()))
    S=[s for s in found if s!=zero]
    assert all(not bad(a,b,zero) for a,b in product(S,repeat=2))
    assert all(not bad(a,b,c) for a,b,c in product(S,repeat=3))
    assert all(sum(found.get(s,0)*col(s)[i] for s in found)==0 for i in range(8))
    print("PASS exact rational witness")
