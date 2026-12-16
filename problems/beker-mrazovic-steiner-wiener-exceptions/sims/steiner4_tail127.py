#!/usr/bin/env python3
"""Exact finite bridge for the k=4 Steiner-Wiener cofinite-tail proof.
No external packages. Analytic tail from 32768 is in the manuscript.
"""
from collections import Counter
from functools import lru_cache
from math import comb


def surplus(n, a):
    p = (a - 1) * (n - a - 1) * (a*a - n*a + 2*n*n - 10*n + 12)
    assert p % 12 == 0
    return p // 12


@lru_cache(None)
def switch(r, ell):
    # Odd and even subset sums of balanced powers of two, cancelled exactly.
    P = {0: 1}
    for i in range(r):
        d = 2 ** ((ell + i) // r)
        Q = Counter()
        for a, b in P.items():
            Q[a] -= b
            Q[a+d] += b
        P = {a: b for a, b in Q.items() if b}
    E, O = [], []
    for a, b in P.items():
        if (-1)**r * b > 0:
            E.extend([a+1] * abs(b))
        else:
            O.extend([a+1] * abs(b))
    assert r == 1 or (sum(E) == sum(O) and len(E) == len(O))
    return tuple(E), tuple(O)


def interval(n):
    assert n >= 2048 and n % 2 == 0
    t = n.bit_length() - 1
    B = (n-1) * comb(n-1, 3)
    budget = 0
    coins = []
    for r in (4, 3, 2, 1):
        end = t if r >= 2 else (n//8).bit_length() - 1
        for ell in range(end+1):
            E, O = switch(r, ell)
            if r == 1:
                assert E == (1,) and len(O) == 1
            b = sum(surplus(n, a) for a in E)
            w = sum(surplus(n, a) for a in O) - b
            assert all(1 <= a < n for a in E+O)
            assert w > 0
            copies = 2 if r == 3 and ell == 0 else 1
            budget += copies * max(sum(E), sum(O))
            B += copies * b
            coins.extend([w] * copies)
    assert budget <= n-1, (n, budget)
    # Explicit parity seed, then the ordinary interval extension gate.
    W = 0
    for ell, w in enumerate(coins[:t+1]):
        assert w == 2 ** (ell+1) and w <= W+2
        W += w
    q = coins[t+1]
    assert q == n-5 and q % 2 == 1 and q <= W
    L = W-q
    for w in coins[t+2:]:
        assert 1 <= w <= L+1, (n, w, L)
        L += w
    return B+q, B+q+L, budget


def main():
    # Independent formula check on every surplus used in a smaller range.
    for n in range(4, 128):
        for a in range(1, n):
            assert surplus(n,a) == (comb(n,4)-comb(a,4)-comb(n-a,4)-comb(n-1,3))
    prev = None
    slack = None
    at = None
    for n in range(2048, 32768+1, 2):
        cur = interval(n)
        if prev is None:
            print('first:', cur)
            assert cur[0] == 4589398615207
        else:
            gap = prev[1]+1-cur[0]
            assert gap >= 0, (n, gap)
            if slack is None or gap < slack:
                slack, at = gap, n
        prev = cur
    print('last:', prev)
    print('minimum overlap slack:', slack, 'at order', at)
    print('verified', (32768-2048)//2+1, 'even orders')
    assert (slack,at) == (635565172636,2050)

if __name__ == '__main__':
    main()
