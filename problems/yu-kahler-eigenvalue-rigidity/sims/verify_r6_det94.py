#!/usr/bin/env python3
"""Exact degree-five grid verification for the six-variable R6 determinant.

The matrix has rows and columns indexed by the 15 pairs of six indices.
The determinant is symmetric and has degree <= 5 in EACH ratio, because
for each distinguished variable the bottom-right 5-by-5 block is zero
and only the top-left 10-by-10 block contains that ratio. Thus evaluating
all 462 sorted tuples from {0,...,5} proves the polynomial identity by
symmetry and tensor-product interpolation, not a random test.
"""
from itertools import combinations, combinations_with_replacement
from math import comb

P = tuple(combinations(range(6), 2))
C = tuple(tuple(tuple(sorted(set(range(6)) - set(p) - set(q)))
                if not set(p) & set(q) else () for q in P) for p in P)


def bareiss(a):
    """Integer fraction-free elimination; every division checked exactly."""
    a = [list(row) for row in a]
    n = len(a)
    prev, sign = 1, 1
    for k in range(n - 1):
        pivot = next((i for i in range(k, n) if a[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                q, r = divmod(p * a[i][j] - a[i][k] * a[k][j], prev)
                assert r == 0
                a[i][j] = q
            a[i][k] = 0
        prev = p
    return sign * a[-1][-1]


def matrix(t):
    return [[t[c[0]] + t[c[1]] if c else 0 for c in row] for row in C]


def elementary(t):
    e = [1] + [0] * len(t)
    for x in t:
        for k in range(len(t), 0, -1):
            e[k] += x * e[k - 1]
    return e


def formula(t):
    _, a, b, c, d, e, f = elementary(t)
    return -9216 * (12*a**3*f**2 - 4*a*a*b*e*f + a*a*c*e*e - 4*a*d*e*e + 12*e**3)


def main():
    count = 0
    for t in combinations_with_replacement(range(6), 6):
        assert bareiss(matrix(t)) == formula(t), t
        count += 1
    assert count == comb(11, 6) == 462
    print('PASS exact symmetric grid:', count, 'determinants; all divisions exact')


if __name__ == '__main__':
    main()
