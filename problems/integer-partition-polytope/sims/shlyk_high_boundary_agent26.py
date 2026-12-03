#!/usr/bin/env python3
"""Exact small-largest-part replay of the high-total boundary theorem.

Enumerates every collision-free capped partition at or above the checked
boundary, and every modularly collision-free tail that could lift there with
an unstable largest count.  No floating point hull or theorem under test is
used for vertex/support tests.  Above the boundary all surviving candidates
have <=2 weights; predecessors have <=3 and use an exact projected hull.
"""
from collections import Counter
from math import gcd
import argparse


def fiber(weights, n):
    if len(weights) == 1:
        if n % weights[0] == 0:
            yield (n // weights[0],)
        return
    w = weights[0]
    for q in range(n // w + 1):
        for tail in fiber(weights[1:], n - w*q):
            yield (q,) + tail


def cross(o, a, b):
    return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])


def exact_vertex(counts):
    w = tuple(sorted(counts))
    x = tuple(counts[i] for i in w)
    n = sum(i*q for i,q in counts.items())
    if len(w) == 1:
        return True
    points = list(fiber(w,n))
    if len(w) == 2:
        return x[0] in (min(p[0] for p in points),max(p[0] for p in points))
    assert len(w) == 3, (w,x)
    pts = sorted(set(p[:2] for p in points))
    if len(pts) <= 2:
        return x[:2] in pts
    low, high = [], []
    for seq,hull in ((pts,low),(reversed(pts),high)):
        for p in seq:
            while len(hull)>=2 and cross(hull[-2],hull[-1],p)<=0:
                hull.pop()
            hull.append(p)
    return x[:2] in set(low+high)


def predecessors(x):
    for w,q in sorted(x.items()):
        base = dict(x); del base[w]
        if q == 1:
            for u in range(1,w):
                if w%u==0 and u not in base:
                    yield dict(base,**{}) | {u:w//u}
        for u in range(1,(w+1)//2):
            v=w-u
            if u in base and v in base:
                continue
            y=base.copy()
            y[u]=y.get(u,0)+q
            y[v]=y.get(v,0)+q
            yield y


def exact_support(x):
    return exact_vertex(x) and not any(exact_vertex(y) for y in predecessors(x))


def ordinary_candidates(a, lo):
    # All counts <=a-1, with largest count <=a-2.  Collision-free bitset.
    def walk(w,n,S,x):
        if w==0:
            if n>=lo:
                yield n,x.copy()
            return
        # Even filling every remaining count to the cap cannot reach lo.
        if n+(a-1)*w*(w+1)//2<lo:
            return
        yield from walk(w-1,n,S,x)
        U=S
        for q in range(1,a):
            shift=S << (w*q)
            if U & shift:
                break
            U |= shift
            x[w]=q
            yield from walk(w-1,n+w*q,U,x)
        x.pop(w,None)
    for m in range(1,a-1):
        S=sum(1 << (j*a) for j in range(m+1))
        yield from walk(a-1,a*m,S,{a:m})


def modular_candidates(a, minS):
    # Independent exhaustive enumeration of all tails with distinct
    # bounded-submultiset residues (a necessary group-vertex condition).
    def walk(w,S,R,x):
        if w==0:
            if S>=minS:
                yield S,x.copy()
            return
        yield from walk(w-1,S,R,x)
        U=set(R)
        for p in range(1,a):
            shift={(r+w*p)%a for r in R}
            if U & shift:
                break
            U.update(shift)
            x[w]=p
            yield from walk(w-1,S+w*p,U,x)
        x.pop(w,None)
    yield from walk(a-1,0,{0},{})


def correction(a,n):
    total=0
    for b in range(1,a):
        if gcd(a,b)!=1: continue
        p=(n*pow(b,-1,a))%a
        if p and 0<(n-b*p)//a<b:
            assert (n-b*p)%a==0
            total+=1
    return total


def replay(A):
    ordinary=modular=0; comparisons=0
    for a in range(3,A+1):
        h=(a-1)//2
        high=a*(a+h)
        last=2*a*a-4*a+1
        lo=min(high,last)
        actual=Counter(); expected=Counter()
        for n,x in ordinary_candidates(a,lo):
            ordinary+=1
            assert len(x)<=2, (a,n,x)
            assert n<=last, (a,n,x)
            if exact_support(x): actual[n]+=1
        for S,z in modular_candidates(a,lo-a*(a-2)):
            modular+=1
            assert len(z)<=1, (a,S,z)
            # The pinned prior stability theorem identifies group support
            # by the ordinary support test at largest multiplicity a-1.
            if exact_support(z|{a:a-1}):
                for m in range(1,a-1):
                    n=S+a*m
                    if n>=lo:
                        assert n<=last
                        expected[n]+=1
        assert expected[last]-actual[last]==1, (a,expected[last],actual[last])
        for n in range(high,last+2):
            comparisons+=1
            assert expected[n]-actual[n]==correction(a,n),(a,n,expected[n],actual[n],correction(a,n))
        print(f'a={a}: last={last} exact deficit 1; high-window checks={max(0,last+2-high)}',flush=True)
    # Direct small case: largest part two at n=2,3,4,5.
    assert not exact_support({2:1})
    assert exact_support({1:1,2:1}) and exact_support({2:2}) and exact_support({1:1,2:2})
    print(f'PASS: {ordinary} ordinary capped candidates, {modular} modular candidates, {comparisons} high-window comparisons, sharp boundaries 2..{A}')


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-a',type=int,default=18)
    replay(ap.parse_args().max_a)
