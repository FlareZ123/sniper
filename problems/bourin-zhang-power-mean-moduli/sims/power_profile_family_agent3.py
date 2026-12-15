#!/usr/bin/env python3
"""Exact-rational regression checks for Agent3's power-profile family boundary."""
from fractions import Fraction as Q


def boundary(a):
    return Q(1, 1) / max(1 - 2 * a, 6 * a)


def beta(a, lam, u):
    return 2 * a * lam * u / (1 + lam * u)


def dt(a, lam, u):
    return 2 * a * lam * u / (1 + (2 * a - 1) * lam * u)


def e1(a, lam, u):
    return u - 2 * beta(a, lam, u) - dt(a, lam, u) * (1 - u)


def e3(a, lam, u):
    b = beta(a, lam, u)
    return u - 2 * b - b * (1 - 2 * b) * (1 - u)


def check_boundary_formulas(a, u):
    if a <= Q(1, 8):
        lam = 1 / (1 - 2 * a)
        m = 1 - 2 * a
        n1 = m * (1 - 8 * a) + u * (1 - 4 * a)
        n3 = (m * (1 - 8 * a) + (2 - 8 * a + 4 * a * a) * u
              + (1 + 2 * a - 8 * a * a) * u * u)
        assert e1(a, lam, u) == u * n1 / (m * (m + u))
        assert e3(a, lam, u) == u * n3 / ((m + u) ** 2)
        assert n1 > 0 and n3 > 0
    else:
        lam = 1 / (6 * a)
        n1 = 16 * a * a + 2 * a + u * (4 * a - 1)
        n3 = 20 * a * a + 6 * a + u * (2 * a + 1 - 8 * a * a)
        den1 = (6 * a + u) * (6 * a + (2 * a - 1) * u)
        den3 = (6 * a + u) ** 2
        assert e1(a, lam, u) == u * u * n1 / den1
        assert e3(a, lam, u) == u * u * n3 / den3
        assert den1 > 0 and den3 > 0 and n1 > 0 and n3 > 0


def main():
    alphas = [Q(n, 100) for n in range(1, 501)] + [Q(1, 8), Q(1, 2), Q(1), Q(2), Q(10)]
    us = [Q(n, 101) for n in range(1, 101)]
    checked = 0
    for a in alphas:
        lm = boundary(a)
        for u in us:
            check_boundary_formulas(a, u)
            lam = lm * Q(3, 5)
            assert 1 + (2 * a - 1) * lam * u > 0
            assert a * lam <= Q(1, 6)
            b, d = beta(a, lam, u), dt(a, lam, u)
            assert b >= 0 and d >= 0 and b < Q(1, 3)
            assert e1(a, lam, u) >= 0 and e3(a, lam, u) >= 0
            checked += 1
        for u in (Q(1, 7), Q(1, 2), Q(6, 7)):
            lo, hi = lm * Q(1, 5), lm
            db = beta(a, hi, u) - beta(a, lo, u)
            dd = dt(a, hi, u) - dt(a, lo, u)
            assert db >= 0 and dd >= 0
            assert e1(a, lo, u) >= e1(a, hi, u)
            assert e3(a, lo, u) >= e3(a, hi, u)
        above = lm * Q(10001, 10000)
        if a < Q(1, 8):
            u = (1 + 1 / (above * (1 - 2 * a))) / 2
            assert 0 < u < 1
            assert 1 + (2 * a - 1) * above * u < 0
        else:
            assert e1(a, above, Q(1, 10**8)) < 0
    print(f"PASS exact Fraction checks: {checked} profile-point pairs; {len(alphas)} alpha values")


if __name__ == "__main__":
    main()
