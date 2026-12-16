#!/usr/bin/env python3
"""Exact signed interval gluing, Python standard library only.

Usage: python interval_gluing.py 3 5 6
       python interval_gluing.py --self-test
Returns a sparse integer polynomial R such that each I_d R is a binary
indicator of even runs, or proves no such R exists by exhaustive threshold
search.  This is a one-dimensional criterion, not a 3D tiling certificate.
"""
from functools import reduce
from heapq import heappop, heappush
from itertools import combinations, product
from math import gcd
import argparse
import json


def apery(D, a):
    """Least element of <D> in each residue modulo a; None if unreachable."""
    dist = [None] * a
    dist[0] = 0
    heap = [(0, 0)]
    while heap:
        x, r = heappop(heap)
        if dist[r] != x:
            continue
        for d in D:
            t = (r + d) % a
            if dist[t] is None or x + d < dist[t]:
                dist[t] = x + d
                heappush(heap, (x + d, t))
    return dist


def starts(h, d):
    a = len(h)
    return {x for r in range(a)
            for x in range(h[r], h[(r-d) % a] + d, a)}


def separated(A):
    return all(x + 1 not in A for x in A)


def polynomial(member, last):
    return {i: v for i in range(last + 1)
            if (v := int(member(i)) - int(member(i-2)))}


def check(D, R):
    assert R and min(R) == 0 and R[0] == 1
    for d in D:
        p = {}
        for i, c in R.items():
            for j in range(d):
                p[i+j] = p.get(i+j, 0) + c
        assert all(v in (0, 1) for v in p.values()), (D, R, d, p)
        A = {x for x,v in p.items() if v}
        assert A
        while A:
            x = min(A)
            assert x + 1 in A, (D, R, d, x)
            A.remove(x)
            A.remove(x+1)


def solve(D):
    D = tuple(sorted(set(D)))
    if not D or D[0] < 1:
        raise ValueError('positive lengths required')
    a, M = D[0], D[-1]
    g = reduce(gcd, D)
    if a == 1:
        return {0: 1, 1: 1} if D == (1,) else None
    if g > 1:
        D0 = tuple(d // g for d in D)
        h = apery(D0, a//g)
        assert None not in h
        # All shifted Apéry blocks are separated.  B is the actual maximum
        # unshifted Apéry point across the requested lengths, rescaled.
        B = max(g*max(apery(D0, d)) for d in D0)
        K = B + 2 + ((1-(B+2)) % g)
        def member(i):
            if i < 0: return False
            r = i % g
            n = i - r*K
            if n < 0: return False
            n //= g
            return n >= h[n % len(h)]
        # Above this point each residue lies in its shifted semigroup.
        last = (g-1)*K + g*max(h) + 1
        R = polynomial(member, last)
        assert member(last+1) and member(last)
        check(D, R)
        return R
    bounds = apery(D, a)
    assert None not in bounds
    assert max(bounds) <= (a-1)*M
    for h in product(*(range(r, bounds[r]+1, a) for r in range(a))):
        if any(h[(r+d) % a] > h[r]+d for r in range(a) for d in D):
            continue
        if not all(separated(starts(h,d)) for d in D):
            continue
        def member(i): return i >= 0 and i >= h[i % a]
        last = max(h)-a+2
        R = polynomial(member, last)
        assert max(R) <= (a-1)*M-a+2
        check(D, R)
        return R
    return None


def small_min_formula(D):
    a = min(D)
    if a == 1: return len(D) == 1
    if a not in (2, 3): raise ValueError('shortest length must be 1, 2 or 3')
    other = [d for d in D if d % a]
    return not other or (len(other)==1 and all(m <= other[0]+a-2 for m in D if m % a == 0))


def self_test():
    count=good=bad=small=0
    for k in range(1,12):
        for D in combinations(range(2,13),k):
            R=solve(D)
            count+=1
            if R is None: bad+=1
            else: good+=1; check(D,R)
            if min(D) in (2,3):
                assert (R is not None)==small_min_formula(D), D
                small+=1
    assert solve((1,)) == {0:1,1:1}
    assert solve((1,2)) is None
    assert solve((2,3,6)) is None
    assert solve((3,4,6)) is None
    assert solve((3,5,6)) is not None
    print(json.dumps({'sets':count,'feasible':good,'infeasible':bad,
                      'min_2_or_3_formula_checks':small,'status':'PASS'}))


if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('lengths',type=int,nargs='*')
    p.add_argument('--self-test',action='store_true')
    args=p.parse_args()
    if args.self_test: self_test()
    else:
        R=solve(args.lengths)
        print(json.dumps({'lengths':sorted(set(args.lengths)),
                          'feasible':R is not None,'multiplier':R},sort_keys=True))
