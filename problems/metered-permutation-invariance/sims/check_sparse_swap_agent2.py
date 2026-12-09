#!/usr/bin/env python3
"""Exact diagnostics for minimal reverse swaps and sparse-meter obstructions.
Uses only the Python standard library. The literal simulator retains absolute
arrival times; no compression to consecutive arrivals is permitted.
"""
from collections import Counter
from itertools import combinations, product
from math import factorial
import random


def trace(word, times, meter, n=None):
    out = []
    for i, (p, time) in enumerate(zip(word, times)):
        occupied = {out[j] for j in range(i) if time-times[j] <= meter}
        x = p
        while x in occupied:
            x += 1
        if n is not None and x > n:
            return None
        out.append(x)
    return tuple(out)


def permutations_of_counts(counts, prefix=()):
    if not any(counts):
        yield prefix
    for a, v in enumerate(counts):
        if v:
            nxt = list(counts)
            nxt[a] -= 1
            yield from permutations_of_counts(nxt, prefix+(a+1,))


def profile(word, n):
    return tuple(word.count(a) for a in range(1,n+1))


def classical_connected(word):
    # Direct classical trace, independent of the sparse meters.
    return set(trace(word, range(len(word)), len(word))) == set(range(1,len(word)+1))


def count_content(times, meter, counts, n=4):
    return sum(trace(w,times,meter,n) is not None for w in permutations_of_counts(counts))


def polynomial_by_literal_words(times, meter, n=4, letters=(1,2,3)):
    out = Counter()
    for w in product(letters, repeat=len(times)):
        if trace(w,times,meter,n) is not None:
            out[profile(w,n)] += 1
    return out


def check_counterexamples():
    T=(0,1,2,5,6,8,10,11,12,13)
    c=(7,2,1,0)
    P=list(permutations_of_counts(c))
    assert len(P)==factorial(10)//(factorial(7)*factorial(2))==360
    A={w for w in P if trace(w,T,2,4) is not None}
    B={w for w in P if trace(w,T,3,4) is not None}
    assert len(A)==359 and len(B)==360
    assert B-A=={(1,)*7+(2,2,3)} and not A-B
    assert all(classical_connected(w) for w in P)
    U=(0,1,2,3,6,10,12,13,15)
    assert [count_content(U,k,(1,6,2,0)) for k in (3,4)]==[88,92]
    assert [count_content(U,k,(1,7,1,0)) for k in (3,4)]==[28,30]
    A=polynomial_by_literal_words(U,3)
    B=polynomial_by_literal_words(U,4)
    D=[sum(A[p]-B[p] for p in set(A)|set(B) if p[1]==k) for k in range(10)]
    assert D==[52,296,625,645,344,82,1,-2,0,0]
    val=[sum(v*10**p[1] for p,v in X.items()) for X in (A,B)]
    assert val==[1426244196,1432893684]
    # Scale time and translate the four-site suffix, including adjacent meters.
    for d in (1,2,3,7,19):
        for shift in (0,1,4,11):
            for w in P:
                wp=tuple(p+shift for p in w)
                tp=tuple(d*x for x in T)
                assert bool(trace(w,T,2,4))==bool(trace(wp,tp,3*d-1,4+shift))
                assert bool(trace(w,T,3,4))==bool(trace(wp,tp,3*d,4+shift))
    print('sparse content and weighted reversals: PASS; exact polynomial',D)


def check_minimum_swaps():
    # All choices of a fixed minimum-size sparse time subset in these bounded
    # parameter ranges; all component words on the only possible cutoff r+1.
    tested=reverse=0
    for t,s,span in ((1,2,7),(2,3,8),(2,4,9),(3,4,9),(3,5,10),(3,6,11)):
        r=s//t;q=2*r+2;l=r+1
        for tail in combinations(range(1,span+1),q-1):
            times=(0,)+tail
            for w in product(range(1,l+1),repeat=q):
                if not classical_connected(w):continue
                tested+=1
                if trace(w,times,s,l) is None or trace(w,times,t,l) is not None:continue
                reverse+=1
                assert w[-2:]==(r,r+1)
                wp=w[:-2]+(w[-1],w[-2])
                assert classical_connected(wp) and profile(wp,l)==profile(w,l)
                assert trace(wp,times,t,l) is not None and trace(wp,times,s,l) is None
    # Explicit sharp witnesses for larger ratios. Initial preference word is
    # (1,...,r); subsequent chain is (1,1,2,...,r+1).
    for t in range(1,17):
        for s in range(t+1,65):
            r=s//t
            if r==1: times=(0,t+1,2*t+1,s+t+2)
            else:
                i0=s-t+1
                times=tuple(j*t for j in range(r))+tuple(i0+j*t for j in range(r+1))+(i0+s+1,)
            w=tuple(range(1,r+1))+(1,)+tuple(range(1,r+2))
            assert len(times)==len(w)==2*r+2
            assert classical_connected(w)
            assert trace(w,times,s,r+1) is not None and trace(w,times,t,r+1) is None
            wp=w[:-2]+(w[-1],w[-2])
            assert classical_connected(wp)
            assert trace(wp,times,t,r+1) is not None and trace(wp,times,s,r+1) is None
            reverse+=1
    print('minimum-component swap: PASS',tested,'connected finite cases;',reverse,'reverse witnesses')

if __name__=='__main__':
    check_counterexamples()
    check_minimum_swaps()
