#!/usr/bin/env python3
"""Exact signed-permutation check of the first edge band in q-SGS Hankel minors."""
from collections import defaultdict
from itertools import combinations, permutations
from math import comb
from functools import lru_cache
from random import Random

@lru_cache(None)
def signed_perms(m):
    return [(p, (-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m)))
            for p in permutations(range(m))]

@lru_cache(None)
def offsets(n):
    # Coefficients relative to q**choose(n,2), with no division evaluated.
    a,b,y=defaultdict(int),defaultdict(int),defaultdict(int)
    for i in range(1,n):
        y[-i]+=1
        for j in range(i): a[j-i]+=1
        for j in range(n-i): b[j]+=1
    return a,b,y

@lru_cache(None)
def binoms(e):
    return [comb(e,k) for k in range(e+1)]

def shift(d):
    out=[0]*(max(d,default=0)+1)
    for e,c in d.items():
        assert e>=0
        for k,v in enumerate(binoms(e)):
            out[k]+=c*v
    return out

def first_nonzero(v):
    return next((k for k,x in enumerate(v) if x),None)

def check(I,J):
    m=len(I); h=comb(m,2); d=[defaultdict(int) for _ in range(4)]
    for p,sgn in signed_perms(m):
        ns=[i+J[j] for i,j in zip(I,p)]
        e=sum(comb(n,2) for n in ns)
        d[0][e]+=sgn
        for n in ns:
            for r,dd in zip(offsets(n),d[1:]):
                for e0,c in r.items(): dd[e+e0]+=sgn*c
    D,A,B,Y=map(shift,d)
    assert all(v>=0 for l in [D,A,B,Y] for v in l),(I,J,D,A,B,Y)
    assert first_nonzero(D)==h,(I,J,D)
    if m>=2:
        for T in (A,B):
            assert first_nonzero(T)==h-1,(I,J,T)
            assert T[h-1]==h*D[h]
            assert all((T[k-1] if 0<k<=len(T) else 0)>=h*v for k,v in enumerate(D)),(I,J)
    if m>=2 and I[0]==J[0]==0:
        assert first_nonzero(Y)==comb(m-1,2),(I,J,Y)
    elif m>=2:
        assert first_nonzero(Y)==h,(I,J,Y)

def main():
    count=0
    for m in range(1,5):
        sets=list(combinations(range(6),m))
        for I in sets:
            for J in sets:
                check(I,J);count+=1
    rng=Random(20261201)
    for m in (5,6):
        for _ in range(16):
            I=tuple(sorted(rng.sample(range(10),m)))
            J=tuple(sorted(rng.sample(range(10),m)))
            check(I,J);count+=1
    print('PASS',count,'exact arbitrary-index minors (four edge coefficients, bounds and valuations)')
if __name__=='__main__': main()
