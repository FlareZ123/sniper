#!/usr/bin/env python3
"""Exact worst-profile higher-primary rank-correction capacities (A33).

All counts use integers. b is the half-dimension of the complement of the
binary and quadratic socles; p bounds the old OTHER primary chain counts.
For an actual full symplectic extension, every cumulative good-map count
is at least good_lower(b,j,p,t) (corrected chain cap <= j+t).
"""
from functools import lru_cache as cache
from math import comb

@cache(None)
def divisors(n):
    return tuple(d for d in range(1,n+1) if n%d==0)

@cache(None)
def mobius(n):
    return 1 if n==1 else -sum(mobius(d) for d in divisors(n) if d<n)

@cache(None)
def prime_types(e):
    """(self-paired irreducibles, unordered nonself pairs) under t->t+1.
    Only e>=3; all other primaries are handled separately.
    """
    assert e>=3
    I=sum(mobius(e//d)*(1<<d) for d in divisors(e))//e
    S=0 if e%2 else sum(mobius(e//d)*(1<<(d//2))
                         for d in divisors(e) if (e//2)%d!=0)//e
    assert 0<=S<=I and (I-S)%2==0
    return S,(I-S)//2

@cache(None)
def gaussian(q,n,k):
    if k<0 or k>n:return 0
    k=min(k,n-k);num=den=1
    for i in range(k):
        num*=q**(n-i)-1;den*=q**(k-i)-1
    assert num%den==0
    return num//den

@cache(None)
def rankmap(q,k,j,r):
    if not 0<=r<=min(k,j):return 0
    z=gaussian(q,k,r)
    for i in range(r):z*=q**j-q**i
    return z

@cache(None)
def group_good(e,selfpair,k,j,t):
    """Number of maps on the rational socle with chain bound <= j+t."""
    q=1<<e
    row=[rankmap(q,k,j,r) for r in range(min(k,j)+1)]
    if selfpair:return sum(v for r,v in enumerate(row) if 2*r>=k-t)
    return sum(u*v for r,u in enumerate(row) for s,v in enumerate(row)
               if r+s>=k-t)

@cache(None)
def good_lower(b,j,p,t):
    """Universal LOWER count of Q on 2b complement coordinates.

    DP minimizes the good-map count over every possible collection of old
    higher-degree rational socles (including relaxed dimension profiles).
    Actual unused coordinates are filled by arbitrary binary maps.
    """
    assert b>=0 and j>=0 and p>=0 and 0<=t<=p
    total=1<<(2*b*j)
    if t==p or not b:return total
    dp=[None]*(b+1);dp[0]=1
    for e in range(3,2*b+1):
        S,P=prime_types(e)
        for selfpair,num in ((True,S),(False,P)):
            if not num:continue
            assert not selfpair or e%2==0
            unit=e//2 if selfpair else e
            if unit>b:continue
            opts=[(unit*k,group_good(e,selfpair,k,j,t))
                  for k in range(1,min(p,b//unit)+1)]
            for _ in range(min(num,b//unit)):
                nxt=dp[:]
                for used,v in enumerate(dp):
                    if v is None:continue
                    for cost,g in opts:
                        if used+cost>b:break
                        z=v*g
                        old=nxt[used+cost]
                        if old is None or z<old:nxt[used+cost]=z
                dp=nxt
    return min(v<<(2*(b-used)*j) for used,v in enumerate(dp) if v is not None)

@cache(None)
def tail_bins(b,j,p):
    """Conservative disjoint map capacities for chain caps j,j+1,...,j+p.

    True cumulative good counts dominate these cumulative lower bounds.
    Allocating remaining maps to the larger caps is always safe.
    """
    cs=[good_lower(b,j,p,t) for t in range(p+1)]
    assert all(0<=x<=y for x,y in zip(cs,cs[1:]))
    assert cs[-1]==1<<(2*b*j)
    return tuple(y-x for x,y in zip([0]+cs,cs))


def weighted_tail(b,j,p,values):
    assert len(values)==p+1 and all(x<=y for x,y in zip(values,values[1:]))
    return sum(c*v for c,v in zip(tail_bins(b,j,p),values))
