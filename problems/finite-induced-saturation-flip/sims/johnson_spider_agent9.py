#!/usr/bin/env python3
"""Exact constructed witnesses for all Johnson pair orbits, not a proof by finite sampling."""
from itertools import combinations

def verify(m, U, V, C, X, y, t, special=None):
    p = [C | {x} for x in X]
    l = [V if x == special else (C - {t[x]}) | {x,y} for x in X]
    W = p + l
    assert len({frozenset(w) for w in W}) == 2*m
    assert all(len(w)==m for w in W)
    for i,j in combinations(range(2*m),2):
        a,b = W[i],W[j]
        e = len(a&b)==m-1
        if (a==U and b==V) or (a==V and b==U): e=not e
        expected = j<m or (i<m<=j and j-m==i)
        assert e==expected,(m,i,j)

for m in range(4,51):
    O=set(range(2*m)); U=set(range(m))
    for s in range(m):
        V=set(range(s))|set(range(m,2*m-s))
        assert len(V)==m and len(U&V)==s
        if s==m-1:
            K=U&V; a=next(iter(U-V)); b=next(iter(V-U))
            y=min(K); d=min(O-(U|V)); C=(K-{y})|{d}; X=sorted(O-(C|{y}))
            t=dict(zip(sorted(set(X)-{a,b}),sorted(C-{d}))); t[a]=t[b]=d
            verify(m,U,V,C,X,y,t)
        else:
            x0=min(U&V) if s else min(U)
            y=min(O-(U|V)) if s else min(O-U)
            C=U-{x0}; X=sorted(O-(C|{y}))
            t=dict(zip(sorted(set(X)-{x0}),sorted(C)))
            verify(m,U,V,C,X,y,t,x0)
print('PASS: all 1269 pair-orbit witness constructions, m=4..50')
