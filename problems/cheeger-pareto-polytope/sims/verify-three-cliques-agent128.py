#!/usr/bin/env python3
"""Exact finite witness and arithmetic profile check for MO 506070 B."""
from fractions import Fraction
from itertools import product
from functools import reduce
from operator import or_

def graph(s):
    assert s >= 5 and s % 2 == 1
    r = (s-1)//2
    n = 3*s+1
    E = {(0,v) for v in range(1,n)}
    for j in range(3):
        B = list(range(1+j*s,1+(j+1)*s))
        E.update((u,v) for i,u in enumerate(B) for v in B[i+1:])
    for j in range(3):
        for i in range(r):
            u,v = 1+j*s+i, 1+((j+1)%3)*s+r+i
            E.add(tuple(sorted((u,v))))
    adj = [0]*n
    for u,v in E:
        assert 0 <= u < v < n
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    return n,E,adj

def verify(s):
    n,E,adj = graph(s)
    k = n//2
    mass = 3*s-1
    expected = Fraction(2*s-1,s)
    best = Fraction(n)
    tight = []
    count = 0
    for mask in range(1,1<<n):
        p = mask.bit_count()
        if p > k:
            continue
        cut = sum((adj[v]&~mask).bit_count() for v in range(n) if (mask>>v)&1)
        assert cut >= (mass if mask&1 else 0)
        best = min(best,Fraction(cut,p))
        count += 1
        if mask&1 and cut == mass:
            tight.append(mask)
    assert best == expected
    assert reduce(or_,tight,0) == (1<<n)-1
    assert mass < k*best
    print(dict(n=n,k=k,edges=len(E),checked=count,h=str(best),
               x=mass,threshold=str(k*best),tight=tight))

def profiles(s):
    k=(3*s+1)//2
    for a,b,c in product(range(s+1),repeat=3):
        p=a+b+c
        if p>k: continue
        lower=a*(s-a)+b*(s-b)+c*(s-c)
        if max(a,b,c)==s:
            lower += s-1-(p-s)
        assert lower >= p-1
        if p==k-1: assert lower>=p
        if p: assert s*(p+lower)>=(2*s-1)*p
        if p<=k-1:
            assert 3*s-p+lower>=3*s-1
            assert s*(3*s-p+lower)>=(2*s-1)*(p+1)

if __name__=="__main__":
    verify(5)
    for s in range(5,52,2):
        profiles(s)
    print("All symbolic profile lower bounds checked for odd s=5..51.")
