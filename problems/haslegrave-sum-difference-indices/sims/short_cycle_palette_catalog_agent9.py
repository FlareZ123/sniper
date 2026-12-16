#!/usr/bin/env python3
"""Exact short-cycle quotient palette catalogue, t=5,k=3; stdlib only."""
from itertools import combinations, combinations_with_replacement, permutations
from math import gcd
from fractions import Fraction
import argparse
import json

P = ((0,0,0,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1))
D = list(combinations(range(4),2))

def prim(v):
    g = gcd(*v)
    if not g:
        return None
    v = tuple(x//g for x in v)
    return v if next(x for x in v if x)>0 else tuple(-x for x in v)

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

def residuals(k):
    sums = {tuple(map(sum,zip(*q))) for q in combinations_with_replacement(P,k)}
    return sorted({r for a,b in combinations(sorted(sums),2) if (r:=prim(sub(a,b)))})

def wedge(a,b):
    return tuple(a[i]*b[j]-a[j]*b[i] for i,j in D)

def det2(a,b):
    return a[0]*b[1]-a[1]*b[0]

def proj2(a,b):
    i,j = next((i,j) for i,j in D if a[i]*b[j]-a[j]*b[i])
    d = a[i]*b[j]-a[j]*b[i]
    def proj(x):
        return tuple(d*x[k]-(a[k]*b[j]-a[j]*b[k])*x[i]
                     -(a[i]*b[k]-a[k]*b[i])*x[j]
                     for k in range(4) if k not in (i,j))
    assert proj(a)==proj(b)==(0,0)
    return tuple(map(proj,P))

def canon2(Q):
    if len(set(Q))!=5:
        return None
    best = None
    for x,y,z in permutations(Q,3):
        a,b = sub(y,x),sub(z,x)
        d = det2(a,b)
        if d:
            C = tuple(sorted((Fraction(det2(sub(q,x),b),d),
                              Fraction(det2(a,sub(q,x)),d)) for q in Q))
            if best is None or C<best:
                best = C
    return best

def canon1(q):
    if len(set(q))!=5:
        return None
    q=tuple(sorted(q))
    q=tuple(x-q[0] for x in q)
    g=gcd(*q)
    q=tuple(x//g for x in q)
    return min(q,tuple(q[-1]-x for x in reversed(q)))

def rank3type(r):
    w=(-sum(r),*r)
    return min(tuple(sorted(w)),tuple(sorted(-x for x in w)))

def normal3(w,c):
    w01,w02,w03,w12,w13,w23=w
    x,y,z,t=c
    return (w12*t-w13*z+w23*y, -(w02*t-w03*z+w23*x),
            w01*t-w03*y+w13*x,-(w01*z-w02*y+w12*x))

def proj3(r):
    i=next(i for i,v in enumerate(r) if v)
    return tuple(tuple(r[i]*p[j]-r[j]*p[i] for j in range(4) if j!=i) for p in P)

def run(emit=False):
    R=residuals(3)
    rank3={}
    planes={}
    rank1=set()
    norms=set()
    rank2={}
    valid={}
    for r in R:
        typ=rank3type(r)
        if sum(x!=0 for x in typ)>2:
            q=proj3(r)
            assert len(set(q))==5
            rank3.setdefault(typ,q)
    for a,b in combinations(R,2):
        w=prim(wedge(a,b))
        if w:
            planes.setdefault(w,(a,b))
    for w,(a,b) in planes.items():
        Q=proj2(a,b)
        if len(set(Q))!=5:
            continue
        valid[w]=(a,b)
        c=canon2(Q)
        assert c is not None
        rank2.setdefault(c,Q)
        for r in R:
            v=prim(normal3(w,r))
            if v:
                assert sum(x*y for x,y in zip(v,a))==0
                assert sum(x*y for x,y in zip(v,b))==0
                assert sum(x*y for x,y in zip(v,r))==0
                norms.add(v)
    for v in norms:
        q=canon1((0,*v))
        if q:
            rank1.add(q)
    # Independent equivalence count via permutation of five relation columns.
    perms=list(permutations(range(5)))
    todo=set(valid)
    sizes=[]
    universe=set(valid)
    while todo:
        w=next(iter(todo))
        a,b=valid[w]
        A=(-sum(a),*a)
        B=(-sum(b),*b)
        orbit={prim(wedge(tuple(A[i] for i in p[1:]),
                          tuple(B[i] for i in p[1:]))) for p in perms}
        assert orbit<=universe and orbit<=todo
        todo-=orbit
        sizes.append(len(orbit))
    summary=dict(residuals=len(R),planes=len(planes),valid_planes=len(valid),
                 rank3=len(rank3),rank2=len(rank2),rank1=len(rank1),
                 max_rank1_span=max(q[-1] for q in rank1),
                 orbit_sizes={s:sizes.count(s) for s in sorted(set(sizes))})
    assert summary==dict(residuals=215,planes=10550,valid_planes=9975,
                         rank3=6,rank2=102,rank1=860,max_rank1_span=27,
                         orbit_sizes={15:1,60:36,120:65})
    assert sorted(rank3)==[(-3,0,0,1,2),(-3,0,1,1,1),(-2,-1,0,1,2),
                           (-2,-1,1,1,1),(-2,0,0,1,1),(-1,-1,0,1,1)]
    if emit:
        print(json.dumps({"rank4":[P],"rank3":[rank3[k] for k in sorted(rank3)],
                          "rank2":[rank2[k] for k in sorted(rank2)],
                          "rank1":sorted(rank1),"summary":summary}))
    else:
        print(summary)
        print("PASS exact quotient catalogue and independent orbit count")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--emit",action="store_true")
    run(p.parse_args().emit)
