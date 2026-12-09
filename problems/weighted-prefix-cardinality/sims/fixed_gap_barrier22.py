#!/usr/bin/env python3
"""Exact finite diagnostics for the positive-slack scalar relaxation barrier.

The proof is asymptotic and analytic. This checks exact weighted mass, the
maximum possible high-rank capacity in either short realization, the forced
low-rank count, and a one-marker weighted feasibility certificate. No UD claim.
"""
from math import comb
from fractions import Fraction


def tails(n, lo, hi):
    """Return exact sum_{a>=i} C(n,a)2^a for every lo<=i<=hi."""
    term = comb(n, lo) << lo
    first = {}
    total = 0
    for a in range(lo, n + 1):
        if a <= hi:
            first[a] = total
        total += term
        if a < n:
            num = 2 * term * (n - a)
            term, rem = divmod(num, a + 1)
            assert rem == 0
    return {i: total - first[i] for i in first}


def check(m):
    k = 18 * m * m
    l = 12 * m * m + 4 * m
    u = 12 * m * m + 6 * m
    t = 12 * m * m + (19 * m + 4) // 5
    assert 2 <= l <= u < k and t <= l
    n = 2
    w = 0
    c = comb(k, l)
    for a in range(l, u + 1):
        n += c
        w += c << a
        if a < u:
            c, rem = divmod(c * (k-a), a+1)
            assert rem == 0
    tail = tails(k - 2, t - 2, t)
    h_aa = tail[t] + 4 * tail[t - 1]
    h_ab_ba = tail[t] + 4 * tail[t - 2]
    cap = max(h_aa, h_ab_ba)
    gap = w - cap
    assert gap > 0
    denom = 3 ** k
    # S leaves aa and bb free. Remove both a^k and b^k; all remaining
    # denominations 2^1,...,2^(k-1) have positive multiplicity.
    assert w % 2 == 0 and w <= 5 * 3 ** (k-2) - 2**k - 1
    assert (n-2) * 2**l <= w
    low_count = (gap + (1 << (t-1)) - 1) >> (t-1)
    assert low_count * 2**(t-1) >= gap
    return k, float(Fraction(w, denom)), float(Fraction(gap, denom)), float(Fraction(low_count, n))


if __name__ == '__main__':
    print('m,K,long_weight_probability,forced_low_mass_probability,low_count_over_source_count')
    for m in [2, 4, 8, 16, 32, 64]:
        k, w, gap, ratio = check(m)
        print(f'{m},{k},{w:.9g},{gap:.9g},{ratio:.9g}')
