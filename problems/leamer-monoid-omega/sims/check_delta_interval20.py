#!/usr/bin/env python3
"""Finite certificates for the two independently discovered Leamer examples.
The unbounded argument is the generator-replacement proof, not a grid scan.
Uses a shortest-path Apéry computation, independent of bounded membership DP.
"""
from heapq import heappop, heappush
from math import gcd, inf
from functools import reduce


def certify(gens, step, conductor, finite, generators, vertical, exceptional):
    m = min(gens)
    assert reduce(gcd, gens) == 1
    ap = [inf] * m
    ap[0] = 0
    heap = [(0, 0)]
    while heap:
        d, r = heappop(heap)
        if d != ap[r]:
            continue
        for a in gens:
            j = (r+a) % m
            if d+a < ap[j]:
                ap[j] = d+a
                heappush(heap, (d+a, j))
    assert max(ap)-m+1 == conductor
    gamma = lambda x: x >= 0 and x >= ap[x % m]
    assert not gamma(step)

    def h(x):
        if x <= 0:
            return 0
        n = 0
        while x+n*step < conductor:
            if not gamma(x+n*step):
                return max(0, n-1)
            n += 1
        return inf

    assert {x: h(x) for x in range(1, conductor) if 0 < h(x) < inf} == finite
    P = lambda x: h(x) > 0
    mP = next(x for x in range(1, conductor+1) if P(x))
    assert mP == m
    B = conductor+mP-1
    H = [h(x) for x in range(B+1)]
    E = []
    order = [-1]*(B+1)
    order[0] = 0
    for x in range(1, B+1):
        if H[x] == 0:
            continue
        order[x] = max((order[x-a]+1 for a in E if a <= x and order[x-a] >= 0), default=-1)
        if order[x] < 0:
            E.append(x)
            order[x] = 1
    assert E == generators
    # The generator test is exhaustive: every x>=B+1 has x-mP>=conductor.
    rays = []
    for x in range(1, B+1):
        D = max((H[a]+H[x-a] for a in range(1, x) if H[a] and H[x-a]), default=1)
        if H[x] == inf and D < inf:
            rays.append((x, max(2, D+1)))
        elif H[x] < inf:
            assert H[x] <= max(1, D), (x, H[x], D)
    assert rays == vertical
    # No nontrivial atom at x>B: split mP+(x-mP), the second column infinite.
    for x, expected in exceptional.items():
        assert [(p, q, x-p) for p, q in rays if P(x-p)] == expected
    print('PASS', gens, 'step', step, 'conductor', conductor, 'Apéry', ap,
          'finite', finite, 'P generators', E, 'vertical', rays, flush=True)
    return P, rays


P, V = certify([23,24,29,30,36,42,51,57], 6, 92,
    {23:1,46:2,51:1,52:1}, [23,24,30,36,42,51,52,80,86],
    [(24,2),(30,2),(36,2),(42,2),(69,4),(74,3),(80,2),(86,2)],
    {92:[(69,4,23)],115:[(69,4,46)]})
G = {p for p, q in V if q == 2}
E = G | {23,51,52}
for lhs, rhs in [([51,51],[24,36,42]), ([51,52],[23,80]),
                 ([52,52],[24,80]), ([23,52],[24,51]),
                 ([23,23,23,51],[24]*5), ([23]*6,[24,24,24,30,36])]:
    assert set(rhs) <= E and set(rhs)&G and sum(lhs)==sum(rhs) and len(rhs)>=len(lhs)-1
assert P(23) and P(46) and (69,4) in V and (24,2) in V
print('A20 identities and exceptional witnesses PASS')
P, V = certify([49,51,52,53,54,56,57,61,97], 48, 243,
    {49:1,98:2,146:1}, [49,52,53,54,56,57,61,100,146,148,243],
    [(52,2),(53,2),(54,2),(56,2),(57,2),(61,2),(100,2),(147,4),(148,2),(195,3),(243,2)],
    {196:[(147,4,49)],245:[(147,4,98)]})
G = {p for p, q in V if q == 2}
E = G | {49,146}
for lhs, rhs in [([146,146],[243,49]), ([146,49,49],[61]*4), ([49]*6,[61,61,61,57,54])]:
    assert set(rhs)<=E and set(rhs)&G and sum(lhs)==sum(rhs) and len(rhs)>=len(lhs)-1
print('A97 identities and exceptional witnesses PASS')
