#!/usr/bin/env python3
"""Exact checks for the sharpened single-digit row-charge conductor bound."""
from fractions import Fraction
from math import comb, exp


def binomial_row(A, n):
    return [Fraction(comb(n, k) * (A - 1) ** (n-k), A**n)
            for k in range(n + 1)]


def row_peak(A, n):
    k = (n + 1) // A
    return binomial_row(A, n)[k]


def row_bound(A, n):
    return Fraction(1) + Fraction(A - 2, A) * row_peak(A, n)


def verify_row(A, n):
    alpha = binomial_row(A, n)
    extended = [Fraction(0)] + alpha + [Fraction(0)]
    pairs = [(extended[k+1], extended[k]) for k in range(n + 2)]
    max_sum = sum(max(a, b) for a, b in pairs)
    min_sum = sum(min(a, b) for a, b in pairs)
    peak = max(alpha)
    assert sum(alpha) == 1
    assert max_sum == 1 + peak
    assert min_sum == 1 - peak
    for r in range(1, A):
        charge = sum(Fraction((A-r)*a + r*b, A) for a, b in pairs)
        assert charge <= row_bound(A, n)
    exact_worst = sum(max(Fraction((A-r)*a+r*b, A) for r in range(1, A))
                      for a, b in pairs)
    assert exact_worst == row_bound(A, n)


def main():
    rows = 0
    for A in range(2, 18):
        for n in range(0, 100):
            verify_row(A, n)
            rows += 1
    print(f"PASS: {rows} exact binomial rows; all digit remainders 1..A-1.")
    for kappa in (2.1, 2.5, 3.0, 4.0, 6.0, 10.0):
        lam = 4.0 / kappa
        if lam <= 1:
            integral = 1.0 - exp(-lam)
        else:
            integral = 1.0 + exp(-1.0) - (1.0+lam)*exp(-lam)
        print(f"kappa={kappa:g}: limiting reserve/D={1.0+integral/lam:.9f}")


if __name__ == "__main__":
    main()
