#!/usr/bin/env python3
"""Exact coefficient checks for shifted subdivided-star independence polynomials.

S_h is a centre with h arms, each consisting of two edges. Its shifted
independence polynomial is (2*x+3)^h + (x+1)*(x+2)^h.
All arithmetic is integer/rational; no floating-point arithmetic is used.
"""
from fractions import Fraction
from math import comb


def coeff(h: int, j: int) -> int:
    if j < 0 or j > h + 1:
        return 0
    a = comb(h, j) * 3 ** (h - j) * 2**j if j <= h else 0
    b = comb(h, j) * 2 ** (h - j) if j <= h else 0
    if j >= 1:
        b += comb(h, j - 1) * 2 ** (h - j + 1)
    return a + b


def n_poly(h: int, d: int) -> int:
    return -4*h*h + 8*h*d - 3*d*d - 4*h + 5*d


def g(h: int, d: int) -> Fraction:
    j = h-d
    return (Fraction(2*(5*d - 3*h - 3)*(d + 1), 1)
            + 3 * Fraction(2, 3)**d * Fraction(1, 2**j) * n_poly(h, d))


def exact_checks() -> None:
    # The finite base range is checked directly by exact integer arithmetic.
    for h in range(1, 17):
        c = [coeff(h, j) for j in range(h + 2)]
        signs = [c[j+1] - c[j] for j in range(h+1)]
        seen_decrease = False
        for delta in signs:
            if delta < 0:
                seen_decrease = True
            if delta > 0 and seen_decrease:
                raise AssertionError((h, c, signs))
        for j in range(h + 1):
            d = h-j
            assert (g(h, d) > 0) == (c[j+1] > c[j])
            assert (g(h, d) < 0) == (c[j+1] < c[j])
            assert (g(h, d) == 0) == (c[j+1] == c[j])

    # Exact finite replay of the analytic sign inequalities.
    # The manuscript supplies the proof for all h >= 17.
    for h in range(17, 1001):
        d0 = (3*h + 3 + 4) // 5  # ceil((3h+3)/5)
        assert n_poly(h, d0) < 0
        r = 5*d0 - 3*h - 3
        assert 0 <= r <= 4
        assert 10*(h+1)*2**h < 3**h
        for d in range(h+1):
            val = g(h, d)
            if d < d0:
                assert val < 0
            elif d > d0:
                assert val > 0
            elif r == 0:
                assert val < 0
            else:
                assert val > 0

    print("PASS: exact coefficient unimodality for h=1..16")
    print("PASS: threshold and sign bounds for h=17..1000 (exact rational arithmetic)")
    print("No floating-point arithmetic or forest enumeration used.")


if __name__ == "__main__":
    exact_checks()
