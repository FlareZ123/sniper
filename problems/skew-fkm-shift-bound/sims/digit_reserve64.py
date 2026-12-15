#!/usr/bin/env python3
"""Exact checks for the sharpened single-digit row-charge conductor bound."""
from fractions import Fraction
from math import comb, exp, ceil, factorial


def binomial_row(A, n):
    return [Fraction(comb(n, k) * (A - 1) ** (n-k), A**n)
            for k in range(n + 1)]


def row_peak(A, n):
    k = (n + 1) // A
    return binomial_row(A, n)[k]


def row_bound(A, n):
    return Fraction(1) + Fraction(A - 2, A) * row_peak(A, n)


def reserve(A, D):
    return Fraction(D) + Fraction(A - 2, A) * sum(
        (row_peak(A, n) for n in range(D)), Fraction(0))


def poisson_mode_integral(lam):
    total = 0.0
    for k in range(ceil(lam)):
        left, right = float(k), min(lam, float(k + 1))
        if right <= left:
            continue
        def partial(x):
            return sum(x**j / factorial(j) for j in range(k + 1))
        total += exp(-left) * partial(left) - exp(-right) * partial(right)
    return total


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

    A, D = 147, 580
    r = reserve(A, D)
    boundary = A + 2*D - 3 + reserve(A, D-2)
    old_boundary = A + 4*D - 7
    assert r < 2*D
    assert boundary < old_boundary
    print(f"d=9,m=145,A=147,D=580: R_D={float(r):.9f} (old 2D={2*D})")
    print(f"boundary interior reserve={float(boundary):.9f} (old {old_boundary})")
    print(f"integer thresholds: {ceil(r)} and {ceil(boundary)}")

    lam = 4.0
    integral = poisson_mode_integral(lam)
    print(f"lambda=4: integral={integral:.12f}, limiting reserve/D={1+integral/lam:.12f}")


if __name__ == "__main__":
    main()
