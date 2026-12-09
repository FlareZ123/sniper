#!/usr/bin/env python3
"""Exact finite path weak coloring numbers; see path-finite-greedy-agent3.md."""
from functools import lru_cache

def max_n(r, h):
    """Return (max feasible path order or None for infinity, greedy gaps)."""
    if r < 1 or h < 1:
        raise ValueError("positive radius and width required")
    if h == 1:
        return 1, []
    q = 1 << (h - 2)
    if r <= q:
        return None, []
    prev, chain = (), []
    while True:
        def weight(b):
            return b - 1 + sum((1 << j) * max(0, min(b-1, r-s))
                               for j, s in enumerate(prev))
        lo, hi = 1, q + 1
        while hi - lo > 1:
            mid = (hi + lo) // 2
            if weight(mid) <= q - 1:
                lo = mid
            else:
                hi = mid
        b = lo
        new = tuple(s+b for s in (0,) + prev if s+b <= r)
        if len(new) >= h:
            return 2 * sum(chain) + 1, chain
        chain.append(b)
        prev = new

def wcol_path(n, r):
    if n < 1 or r < 1:
        raise ValueError("positive order and radius required")
    if n == 1:
        return 1
    r = min(r, n-1)
    lo, hi = 1, (r-1).bit_length() + 2
    while hi - lo > 1:
        h = (hi + lo) // 2
        bound, _ = max_n(r, h)
        if bound is None or n <= bound:
            hi = h
        else:
            lo = h
    return hi

def exhaustive_gaps(r, h):
    """Independent exhaustive gap DP using direct sum, no greedy assumption."""
    q = 1 << (h-2)
    assert r > q
    active = set()
    @lru_cache(None)
    def opt(prev):
        if prev in active:
            raise AssertionError("cycle")
        active.add(prev)
        best = 0
        for b in range(1, q+1):
            new = tuple(s+b for s in (0,) + prev if s+b <= r)
            if len(new) >= h:
                continue
            weight = sum(1 << sum(s+x <= r for s in prev)
                         for x in range(1, b))
            if weight <= q-1:
                best = max(best, b+opt(new))
        active.remove(prev)
        return best
    return 2*opt(())+1, opt.cache_info().currsize

if __name__ == "__main__":
    # Independent Cartesian-tree enumeration reported in path-cartesian-agent3.py.
    expected = [3, 9, 7, 27, 19, 17]
    for r, e in enumerate(expected, 2):
        h = (r-1).bit_length()+1
        assert max_n(r, h)[0] == e
        assert wcol_path(e, r) <= h < wcol_path(e+1, r)
    for H in range(1, 6):
        q = 1 << H
        for r in range(q+1, 2*q):
            n, chain = max_n(r, H+2)
            if H <= 4 or r in (q+1, 2*q-1):
                exact, states = exhaustive_gaps(r, H+2)
                assert n == exact, (r, H, n, exact)
            if r == q+1:
                print(q, n, chain)
    for H in range(6, 15):
        q = 1 << H
        n, chain = max_n(q+1, H+2)
        print("q", q, "nmax", n, "ratio", n/q**2, "gaps", len(chain))
