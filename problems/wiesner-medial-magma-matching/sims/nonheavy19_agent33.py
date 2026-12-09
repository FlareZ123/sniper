#!/usr/bin/env python3
"""Enumerate necessary mixed profiles, one nonheavy row first, star at 0.
Usage: python3 nonheavy19_agent33.py 6 2,2,2,2,2,3 > profiles.txt
With only m, enumerate every nonheavy type. All counts are exact.
"""
from itertools import permutations
from math import comb
import sys


def comps(n, k, cap=None):
    if k == 1:
        if cap is None or n <= cap:
            yield (n,)
    else:
        for i in range(min(n, n if cap is None else cap) + 1):
            for tail in comps(n-i, k-1, cap):
                yield (i,) + tail


def cost(h):
    return sum(comb(x, 2) for x in h)


def ov(h, g):
    return sum(min(x, y) for x, y in zip(h, g))


def enumerate_type(m, h0):
    a, t = 19-m, 9-m
    D = sum(sorted(list(range(a))*m)[:a])
    P = sum(sorted([i+j for i in range(a) for j in range(i+1, a)]*m)[:comb(a, 2)])
    cap = 9*comb(a, 2)-D-P
    for star in sorted(set(h0)):
        h = (star,) + tuple(x for i, x in enumerate(h0) if i != h0.index(star))
        cand = [g for g in comps(a, m) if ov(g, h) <= t and max(g) > t]
        costs = list(map(cost, cand))
        pairs = [sum(1 << j for j in range(i+1, len(cand)) if ov(g, cand[j]) <= t)
                 for i, g in enumerate(cand)]
        group = [(0,)+p for p in permutations(range(1, m)) if tuple(h[i] for i in (0,)+p) == h]
        leaves = canonical = 0

        def rec(bits, need, budget, sel):
            nonlocal leaves, canonical
            if not need:
                leaves += 1
                gg = tuple(sorted(cand[i] for i in sel))
                if any(tuple(sorted(tuple(g[i] for i in p) for g in gg)) < gg for p in group):
                    return
                canonical += 1
                print(' '.join(str(x) for g in (h,)+gg for x in g))
                return
            while bits.bit_count() >= need:
                i = (bits & -bits).bit_length()-1
                bits ^= 1 << i
                if costs[i] <= budget:
                    rec(bits & pairs[i], need-1, budget-costs[i], sel+[i])

        rec((1 << len(cand))-1, m-1, cap-cost(h), [])
        print(m, h, 'candidates', len(cand), 'leaves', leaves, 'canonical', canonical, file=sys.stderr)


if __name__ == '__main__':
    m = int(sys.argv[1])
    assert m in (6, 7)
    a, t = 19-m, 9-m
    types = sorted(h for h in comps(a, m, t) if tuple(sorted(h)) == h)
    if len(sys.argv) > 2:
        h = tuple(map(int, sys.argv[2].split(',')))
        assert h in types
        types = [h]
    for h in types:
        enumerate_type(m, h)
