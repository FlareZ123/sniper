#!/usr/bin/env python3
"""Exact diagnostics for the one-birth reflection and sharp linear lower bound.
The proofs are operator identities; tests are independent checks only.
"""
from functools import lru_cache
from itertools import product
from collections import Counter
from math import comb


def up(s):
    if not s & 1:
        yield s | 1
    q = s & ~(s >> 1)
    while q:
        x = q & -q
        q ^= x
        yield s ^ x ^ (x << 1)


def reflect(s):
    if not s:
        return 0
    w = s.bit_length()
    return (1 << (w-1)) | sum(1 << (w-i-1) for i in range(1, w) if s >> (i-1) & 1)


@lru_cache(None)
def bounded(s, k, b):
    if not k:
        return 1
    return sum(bounded(t, k-1, b-(t.bit_count()>s.bit_count()))
               for t in up(s) if b or t.bit_count()==s.bit_count())


@lru_cache(None)
def total(s, k):
    if not k:
        return 1
    return sum(total(t,k-1) for t in up(s))


def gap_moves(d, reverse=False):
    if reverse:
        for g in gap_moves(d[::-1]):
            yield g[::-1]
        return
    if not d:
        yield ()
        return
    a=list(d)
    a[-1]+=1
    yield tuple(a)
    for i,x in enumerate(d):
        if x:
            a=list(d)
            a[i]-=1
            if i:
                a[i-1]+=1
            yield tuple(a)


def commutation_test():
    n=0
    for m in range(6):
        for d in product(range(3), repeat=m):
            a=Counter(h for g in gap_moves(d) for h in gap_moves(g,True))
            b=Counter(h for g in gap_moves(d,True) for h in gap_moves(g))
            assert a==b, (d,a,b)
            n+=1
    print('gap-operator commutation PASS',n)


def reflection_test(W=10, K=10):
    n=0
    for w in range(1,W+1):
        for s in range(1<<(w-1),1<<w):
            t=reflect(s)
            assert reflect(t)==s
            for k in range(K+1):
                assert bounded(s,k,1)==bounded(t,k,1),(w,s,t,k)
                n+=1
        bounded.cache_clear()
    print('one-birth reflection PASS',n)


def binom(n,k):
    return comb(n,k) if 0<=k<=n else 0


def lower_bound_test(W=13):
    n=0
    for w in range(3,W+1):
        for h in range(1,(w-1)//2+1):
            r=w-h
            s=((1<<w)-1) ^ (1<<(h-1))
            t=reflect(s)
            assert t==((1<<w)-1) ^ (1<<(r-1))
            N=w+h+1
            assert all(total(s,k)==total(t,k) for k in range(N)),(w,h)
            assert total(s,N)-total(t,N)==binom(N-1,h)-binom(N-1,h-1),(w,h,N)
            n+=1
        total.cache_clear()
    for s,t,N in [(0,1,2),(1,3,3)]:
        assert all(total(s,k)==total(t,k) for k in range(N))
        assert total(s,N)!=total(t,N)
        n+=1
    print('exact one-hole first-separation and small-width pairs PASS',n)


if __name__=='__main__':
    commutation_test()
    reflection_test()
    lower_bound_test()
