#!/usr/bin/env python3
"""Exact Kruskal-Katona coefficient filter for alpha(G)=7 and f | I_G.

For connected G, f=x^4+3*x^2+1 and I_G=f(1+n*x+c*x^2+d*x^3).
The rank argument passed to kk_shadow is the size of the sets being shadowed:
i_k counts k-cliques in the complement, so i_k >= kk_shadow(i_{k+1}, k+1).
The former version used k instead of k+1 in three constraints.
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
    rem, upper, shadow = m, 10**30, 0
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

def bounds(n: int, c: int):
    """Return exact necessary interval [d_min,d_max] for fixed n,c."""
    d_min = max(
        1,
        kk_shadow(3 * c + 1, 4) - 3 * n,
        ceil_div(kk_shadow(c, 6) - n, 3),
    )
    d_max = min(
        comb(n, 7),
        (comb(n, 5) - n) // 3,
        comb(n, 3) - 3 * n,
        max_family_for_shadow(c, 7),
        max_family_for_shadow(c + 3, 3) - 3 * n,
        (max_family_for_shadow(3 * c + 1, 5) - n) // 3,
    )
    return d_min, d_max

def certificate(n: int):
    c_max = min(comb(n, 2) - n - 2, (comb(n, 4) - 1) // 3, comb(n, 6))
    best_gap, best_c, survivors = None, None, []
    for c in range(18, c_max + 1):
        d_min, d_max = bounds(n, c)
        gap = d_min - d_max
        if best_gap is None or gap < best_gap:
            best_gap, best_c = gap, c
        if d_min <= d_max:
            survivors.append((c, d_min, d_max))
    return c_max, best_gap, best_c, survivors

def main():
    assert kk_shadow(12, 6) == 36
    assert kk_shadow(18, 6) == 46
    assert kk_shadow(8, 7) == 28
    assert kk_shadow(10, 7) == 39
    expected = [
        (18,133,9,29),(19,150,8,30),(20,168,8,31),(21,187,8,31),
        (22,207,8,32),(23,228,7,34),(24,250,7,34),(25,273,7,34),
        (26,297,9,33),(27,322,7,49),(28,348,6,49),(29,375,6,49),
        (30,403,6,49),(31,432,5,49),(32,462,5,49),(33,493,5,49),
        (34,525,4,49),(35,558,3,74),(36,592,2,84),
    ]
    for n, cmax, gap, cstar in expected:
        got = certificate(n)
        assert got[:3] == (cmax, gap, cstar), (n, got[:3])
        assert got[3] == [], (n, got[3])
    for n in range(18, 60):
        pairs = feasible_pairs(n)
        if pairs:
            print(f"n={n}: {len(pairs)} c-values; first={pairs[0]} last={pairs[-1]}")
        else:
            print(f"n={n}: no coefficient/shadow survivors")

def feasible_pairs(n: int):
    cmax = min(comb(n, 2) - n - 2, (comb(n, 4) - 1) // 3, comb(n, 6))
    return [(c, *bounds(n, c)) for c in range(18, cmax + 1)
            if bounds(n, c)[0] <= bounds(n, c)[1]]

if __name__ == "__main__":
    main()
