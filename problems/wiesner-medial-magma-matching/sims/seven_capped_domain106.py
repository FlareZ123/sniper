#!/usr/bin/env python3
"""Exact capped-pattern single-row relaxation for all-heavy (19,7).
Read `seven_high_mass106.cpp --emit` output on stdin.
"""
from collections import Counter
from itertools import product
import sys

M, A, N, R = 7, 12, 19, 9
PATTERNS = tuple(product(range(3), repeat=6))

def overlap(h, g):
    return sum(map(min, h, g))

def intervals(g, s, ell):
    """Return six independent nonstar intervals or None.
    Exact for the B-overlap upper bounds and individual cell-count caps;
    additionally each mixed support must meet the row support.
    """
    L = (min(s, 2),) + tuple(ell)
    if any(not any((s if z == 0 else L[z]) and g[b][z]
                   for z in range(M)) for b in range(M)):
        return None
    if sum(min(L[z], g[0][z]) for z in range(1, M)) > R-s:
        return None
    lo, hi = [], []
    for b in range(1, M):
        c = R-s-sum(min(L[z], g[b][z]) for z in range(1, M) if z != b)
        if c < 0:
            return None
        max_count = A + sum(g[j][b] > 0 for j in range(M))
        if c < g[b][b]:
            max_count = min(max_count, c)
        low = L[b]
        high = low if low < 2 else max_count
        if low > max_count or high < low:
            return None
        lo.append(low)
        hi.append(high)
    if not sum(lo) <= N-s <= sum(hi):
        return None
    return tuple(lo), tuple(hi)

def star_cap(g):
    for s in range(6, -1, -1):
        for ell in PATTERNS:
            if intervals(g, s, ell) is not None:
                return s
    return -1

def validate(E, g):
    assert len(g) == M and all(len(r) == M and sum(r) == A for r in g)
    assert all(3 <= g[b][b] <= A for b in range(M))
    assert all(0 <= g[b][z] <= 2 for b in range(M) for z in range(M) if b != z)
    assert sum(g[b][z] for b in range(M) for z in range(M) if b != z) == E
    assert all(overlap(g[b], g[c]) <= 2 for b in range(M) for c in range(b))
    assert sum(x*(x-1)//2 for row in g for x in row) <= 347

if __name__ == '__main__':
    counts = Counter()
    for line in sys.stdin:
        v = list(map(int, line.split()))
        if not v:
            continue
        E = v[0]
        g = tuple(tuple(v[1+b*M:1+(b+1)*M]) for b in range(M))
        validate(E, g)
        counts[E, star_cap(g)] += 1
    for (E, s), n in sorted(counts.items()):
        print(E, s, n)
