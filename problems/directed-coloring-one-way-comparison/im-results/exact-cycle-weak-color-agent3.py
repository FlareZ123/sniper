#!/usr/bin/env python3
"""Exhaustive exact cycle weak coloring number check, independent of parity proof."""
from functools import lru_cache

def feasible(n, r, h):
    # Global earliest cycle vertex is 0 by rotation symmetry.
    # Its deletion leaves the path on 1,...,n-1.
    @lru_cache(None)
    def f(lo, hi, ancestors):
        if lo > hi:
            return True
        for x in range(lo, hi+1):
            count = 1 + (min(x, n-x) <= r) + sum(abs(x-a) <= r for a in ancestors)
            if count > h:
                continue
            aa = ancestors + (x,)
            left = tuple(a for a in aa if lo-r <= a <= x-1+r)
            right = tuple(a for a in aa if x+1-r <= a <= hi+r)
            if f(lo, x-1, left) and f(x+1, hi, right):
                return True
        return False
    return f(1, n-1, ())

def formula(n, r):
    assert n >= 3 and r >= 1
    if r == 1:
        return 3
    H = (r-1).bit_length()
    q = 1 << H
    if n <= 2*q:
        return (n-1).bit_length()+1
    return H+2+(r == q and n % 2 == 1)

if __name__ == "__main__":
    for r in range(1, 9):
        for n in range(3, min(18, 2*r+5)+1):
            h = formula(n, r)
            assert feasible(n, r, h), (r, n, h, "upper")
            assert not feasible(n, r, h-1), (r, n, h, "lower")
        print("r", r, "passed")
