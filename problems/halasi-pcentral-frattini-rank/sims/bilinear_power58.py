#!/usr/bin/env python3
"""Exact replay of the bilinear middle-space construction (no dependencies)."""
from itertools import product
from math import comb


def trunc(d, t):
    return sum(comb(d, j) for j in range(min(d, t)+1)) & 1


def factored(w, t, x, y):
    # Polynomial is sum_{A intersect B=empty, |A|+|B|<=t} x_A y_B.
    # Split by small A, or otherwise small B, and group equal monomials.
    ans = 0
    half = t // 2
    for a in range(1 << w):
        if a.bit_count() > half or a & ~x:
            continue
        coeff = 0
        for b in range(1 << w):
            if not (a & b or b & ~y) and a.bit_count()+b.bit_count() <= t:
                coeff ^= 1
        ans ^= coeff
    for b in range(1 << w):
        if b.bit_count() > half or b & ~y:
            continue
        coeff = 0
        for a in range(1 << w):
            if a.bit_count() <= half or a & b or a & ~x:
                continue
            if a.bit_count()+b.bit_count() <= t:
                coeff ^= 1
        ans ^= coeff
    return ans


def signature(u, v, D):
    # 0 or 1 for an equal bit, 2 for an unequal bit.
    return tuple(((u >> i) & 1) if not ((u ^ v) >> i) & 1 else 2 for i in range(D))


def cross_count(u, v, D):
    return D - (u ^ v).bit_count()


def checks():
    count = 0
    for w in range(6):
        for t in range(w+1):
            for x, y in product(range(1 << w), repeat=2):
                d = (x ^ y).bit_count()
                z = factored(w, t, x, y)
                assert z == trunc(d, t)
                if d == 0:
                    assert z == 1
                elif d <= t:
                    assert z == 0
                count += 1
    print('factorization checks:', count)
    count = 0
    for D in range(1, 5):
        N = 1 << D
        for k in range(D+1):
            R = [(u, v, signature(u, v, D)) for u, v in product(range(N), repeat=2)
                 if cross_count(u, v, D) <= k]
            for u, v, s in R:
                for x, y, t in R:
                    val = 0
                    if s == t:
                        a = sum(i != 2 for i in s)
                        d = (u ^ x).bit_count()
                        assert cross_count(u, y, D) == a+d
                        val = trunc(d, k-a)
                    if (u, v) == (x, y):
                        assert val == 1
                    elif val:
                        assert cross_count(u, y, D) > k
                    count += 1
    print('literal cross-kernel checks:', count)
    assert 17**272 < 2**255 * 6**96 * 11**176
    assert 17**136 < 2**119 * 5**40 * 12**96
    for t in range(1, 21):
        D, k = 17*t, 12*t
        N = 1 << D
        M = 2*sum(comb(D,a)*2**a*sum(comb(D-a,j) for j in range((k-a)//2+1))
                  for a in range(k+1))
        h = N*sum(comb(D,a) for a in range(k+1,D+1))
        n = 2*N+M+3*h
        # Integer cross-multiplication of the universal upper envelope.
        assert M**8 < 2**8*N**15
        assert h**8 < N**15
        assert n**8 <= 7**8*N**15
    print('20 exact dimension instances; two all-order base inequalities: PASS')


if __name__ == '__main__':
    checks()
