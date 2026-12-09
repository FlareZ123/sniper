"""Exact rational octic construction and independent sparse derivative check.

The analytic proof handles every m>=18; these are finite reproductions.
Python 3 standard library only. Run this file directly.
"""
from fractions import Fraction as F
from math import comb, prod
from collections import defaultdict
from itertools import combinations


def coeffs(m):
    assert m >= 18
    c0 = F(-70, m-1)
    d0 = F(-1200, m-2)
    e = 81*(100000*(m-3))**4
    n = 0
    while True:
        n += 1
        z = F(1, 2**n)
        a11 = (1+z)*24*(m-1)
        a12 = z*8*comb(m-1, 2)
        a21 = z*288
        a22 = (1+z)*24*(m-2)+z*96*(m-2)
        h1 = -(1+z)*1680-z*120*(m-1)*40
        h2 = -(1+z)*720*40-z*8*comb(m-2, 2)*e
        det = a11*a22-a12*a21
        assert det == 576*(m-1)*(m-2)*(1+6*z+3*z*z) > 0
        c = (h1*a22-h2*a12)/det
        d = (a11*h2-a21*h1)/det
        if abs(c-c0)+abs(d-d0) <= F(1, 200):
            return n, c, d, e


def check(m):
    n, c, d, e = coeffs(m)
    z = F(1, 2**n)
    P = {}
    for i in range(m):
        P[((i, 8),)] = F(1)
    for i in range(m):
        for j in range(m):
            if i != j:
                P[tuple(sorted(((i, 6), (j, 2))))] = F(40)
    for i, j in combinations(range(m), 2):
        P[((i, 4), (j, 4))] = c
    for i, j, k in combinations(range(m), 3):
        for v in (i, j, k):
            P[tuple((u, 4 if u == v else 2) for u in (i, j, k))] = d
    for I in combinations(range(m), 4):
        P[tuple((u, 2) for u in I)] = F(e)
    R = defaultdict(F)
    for alpha, w in P.items():
        for i, k in alpha:
            if k >= 4:
                key = tuple((v, s-4 if v == i else s)
                            for v, s in alpha if v != i or s > 4)
                R[key] += w*(1+z)*prod(range(k-3, k+1))
        for (i, k), (j, l) in combinations(alpha, 2):
            key = tuple((v, s-2 if v in (i, j) else s)
                        for v, s in alpha if v not in (i, j) or s > 2)
            R[key] += w*2*z*k*(k-1)*l*(l-1)
    assert len(R) == m+comb(m, 2)
    assert all(v == 0 for v in R.values())
    return m, n, len(P), len(R)


if __name__ == "__main__":
    for m in (18, 19, 25):
        print("PASS m, dyadic exponent, input monomials, output slots:", check(m))
