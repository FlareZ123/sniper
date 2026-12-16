#!/usr/bin/env python3
"""Exact rational regression for the confluent Pfaffian identity."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial
from collections import defaultdict

@lru_cache(None)
def matchings(indices):
    if not indices:
        return ((1,()),)
    i,*rest=indices
    return tuple(((-1)**k*s,((i,j),)+pairs)
                 for k,j in enumerate(rest)
                 for s,pairs in matchings(tuple(rest[:k]+rest[k+1:])))

def confluent_Q(m,n):
    k=m//2
    times=([0] if m%2 else [])+[i for i in range(1,k+1) for _ in range(2)]
    marked=([False] if m%2 else [])+[v for _ in range(k) for v in (False,True)]
    coeff=[F(1)]+[F(2*(-1)**j*factorial(n)**2,factorial(n-j)*factorial(n+j))
                  for j in range(1,n+1)]
    assert sum(coeff)==0
    assert sum(j*j*c for j,c in enumerate(coeff))==0
    def entries(i,j):
        if j==m:
            if not marked[i]:yield (0,)*k,F(1)
            return
        ti,tj=times[i],times[j]
        def amplitude(a):
            return coeff[a]*(a if marked[i] else 1)*(-a if marked[j] else 1)
        if ti==tj:
            yield (0,)*k,sum(amplitude(a) for a in range(n+1))
        else:
            for a in range(n+1):
                c=amplitude(a)
                if c:yield tuple(a if ti<l<=tj else 0 for l in range(1,k+1)),c
    polys=defaultdict(F)
    for sign,pairs in matchings(tuple(range(m+(m%2)))):
        dp={(0,)*k:F(sign)}
        for i,j in pairs:
            nd=defaultdict(F)
            for u,c in dp.items():
                for v,d in entries(i,j):
                    nd[tuple(a+b for a,b in zip(u,v))]+=c*d
            dp={u:c for u,c in nd.items() if c}
        for u,c in dp.items():polys[u]+=c
    ans=F(0)
    for u,c in polys.items():
        den=1
        for l,a in enumerate(u,1):den*=2*n*(k-l+1)+a
        ans+=c/den
    return ans

def row_words(m,n):
    @lru_cache(None)
    def go(a):
        if sum(a)==m*n:return 1
        z=0
        for i,v in enumerate(a):
            if v==n:continue
            if i and a[i-1]<min(v+2,n):continue
            b=list(a);b[i]+=1;z+=go(tuple(b))
        return z
    return go((0,)*m)

if __name__=='__main__':
    total=0
    for m in range(2,9):
        for n in range(2,7):
            q=confluent_Q(m,n)
            s=row_words(m,n)
            expected=F(factorial(n)**m*s,factorial(m*n))
            assert q==expected,(m,n,q,expected)
            total+=1
            print(f'm={m} n={n}: S={s}, exact confluent equality',flush=True)
    print(f'PASS {total} cases')
