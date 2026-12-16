#!/usr/bin/env python3
"""Deterministic nonscalar five-point quotient catalogue, mass <=5.
Adapts the residual/wedge orbit enumeration in five_colour_decagon_catalog_agent13.py.
Prints rank, canonical relation key, and all five projected points; diagnostics to stderr.
"""
from itertools import combinations, combinations_with_replacement, permutations
from math import gcd
import sys
P=((0,0,0,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1))
D=list(combinations(range(4),2)); PERM=list(permutations(range(5)))
def prim(v):
    g=gcd(*v)
    if not g:return None
    if next(x for x in v if x)<0:g=-g
    return tuple(x//g for x in v)
def wedge(a,b):return tuple(a[i]*b[j]-a[j]*b[i] for i,j in D)
def proj3(w):
    r=w[1:]; i=next(i for i,v in enumerate(r) if v)
    return tuple(tuple(r[i]*p[j]-r[j]*p[i] for j in range(4) if j!=i) for p in P)
def proj2(a,b):
    i,j=next((i,j) for i,j in D if a[i]*b[j]-a[j]*b[i])
    d=a[i]*b[j]-a[j]*b[i]
    return tuple(tuple(d*x[k]-(a[k]*b[j]-a[j]*b[k])*x[i]-(a[i]*b[k]-a[k]*b[i])*x[j]
                       for k in range(4) if k not in (i,j)) for x in P)
def emit(rank,key,Q):
    assert len(set(Q))==5 and all(len(q)==rank for q in Q)
    print(rank,len(key),*key,*(v for q in Q for v in q))
def main():
    sums=sorted({tuple(map(sum,zip(*q))) for q in combinations_with_replacement(P,5)})
    R=sorted({r for a,b in combinations(sums,2) if (r:=prim(tuple(x-y for x,y in zip(a,b))))})
    assert len(R)==1290
    rows=set()
    for r in R:
        w=(-sum(r),*r); t=min(tuple(sorted(w)),tuple(sorted(-x for x in w)))
        if sum(x!=0 for x in t)>2:rows.add(t)
    assert len(rows)==25
    emit(4,(),P)
    for w in sorted(rows):emit(3,w,proj3(w))
    planes={}
    for a,b in combinations(R,2):
        w=prim(wedge(a,b))
        if w:planes.setdefault(w,(a,b))
    assert len(planes)==389270
    todo=set(planes); counts={}; invalid=0
    for w in sorted(planes):
        if w not in todo:continue
        a,b=planes[w]; A=(-sum(a),*a); B=(-sum(b),*b)
        orbit={prim(wedge(tuple(A[i] for i in p[1:]),tuple(B[i] for i in p[1:]))) for p in PERM}
        assert w==min(orbit) and orbit<=todo;todo-=orbit
        Q=proj2(a,b)
        if len(set(Q))!=5:invalid+=len(orbit);continue
        counts[len(orbit)]=counts.get(len(orbit),0)+1
        emit(2,w,Q)
    assert not todo and invalid==2375 and counts=={120:3013,60:422,15:1}
    print('PASS 1 rank-four, 25 rank-three, 3436 rank-two palettes',file=sys.stderr)
if __name__=='__main__':main()
