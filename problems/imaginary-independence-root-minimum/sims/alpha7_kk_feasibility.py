#!/usr/bin/env python3
"""Necessary Kruskal-Katona feasibility filter for alpha(G)=7 and f|I_G.

This is not a graph census and feasibility is not sufficient for graph
realizability. It checks only the exact coefficient/shadow constraints.
"""
from functools import lru_cache
from math import comb


@lru_cache(maxsize=None)
def kk_shadow(m: int, r: int) -> int:
    """Minimum (r-1)-shadow size of a family of m distinct r-sets."""
    if m < 0 or r < 1:
        raise ValueError((m, r))
    if m == 0:
        return 0
    rem = m
    upper = 10**30
    shadow = 0
    for k in range(r, 0, -1):
        lo, hi = k, upper - 1
        while lo < hi:
            mid = (lo + hi + 1) // 2
            if comb(mid, k) <= rem:
                lo = mid
            else:
                hi = mid - 1
        a = lo
        shadow += comb(a, k - 1)
        rem -= comb(a, k)
        upper = a
        if rem == 0:
            break
    if rem != 0:
        raise AssertionError((m, r, rem))
    return shadow


@lru_cache(maxsize=None)
def max_family_for_shadow(limit: int, r: int) -> int:
    """Largest m with kk_shadow(m,r) <= limit."""
    if limit < 0:
        return -1
    lo, hi = 0, 1
    while kk_shadow(hi, r) <= limit:
        hi *= 2
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if kk_shadow(mid, r) <= limit:
            lo = mid
        else:
            hi = mid
    return lo


def ceil_div(a: int, b: int) -> int:
    return -((-a) // b)


def feasible_pairs(n: int):
    """Return (c,d_min,d_max) survivors for i6=c, i7=d in alpha=7."""
    if n < 7:
        return []
    # i2=c+3 is the number of edges of the complement. Since G is connected,
    # i2 <= C(n,2)-(n-1); also i4=3c+1 <= C(n,4).
    c_max = min(comb(n, 2) - n - 2, (comb(n, 4) - 1) // 3, comb(n, 6))
    survivors = []
    for c in range(18, c_max + 1):
        # Lower bounds on d from i3 >= shadow_3(i4) and i5 >= shadow_5(i6).
        d_min = max(
            1,
            kk_shadow(3 * c + 1, 3) - 3 * n,
            ceil_div(kk_shadow(c, 6) - n, 3),
        )
        # Upper bounds from coefficient capacities and the remaining shadow
        # inequalities i6 >= shadow_6(i7), i2 >= shadow_2(i3),
        # i4 >= shadow_4(i5).
        d_max = min(
            comb(n, 7),
            (comb(n, 5) - n) // 3,
            comb(n, 3) - 3 * n,
            max_family_for_shadow(c, 7),
            max_family_for_shadow(c + 3, 2) - 3 * n,
            (max_family_for_shadow(3 * c + 1, 4) - n) // 3,
        )
        if d_min <= d_max:
            survivors.append((c, d_min, d_max))
    return survivors


def main():
    # Hand-checks of the binomial-shadow values used in the proof note.
    assert kk_shadow(12, 6) == 36
    assert kk_shadow(18, 6) == 46
    assert kk_shadow(8, 7) == 28
    assert kk_shadow(10, 7) == 39
    for n in range(18, 60):
        pairs = feasible_pairs(n)
        if pairs:
            print(f"n={n}: {len(pairs)} c-values; first={pairs[0]} last={pairs[-1]}")
        else:
            print(f"n={n}: no coefficient/shadow survivors")


if __name__ == "__main__":
    main()
