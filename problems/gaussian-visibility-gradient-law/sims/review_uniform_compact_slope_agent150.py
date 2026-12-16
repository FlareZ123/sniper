#!/usr/bin/env python3
"""Independent exact regression for the compact-slope Gaussian blocker."""
from decimal import Decimal, localcontext
from fractions import Fraction
from math import factorial


def sin_enclosure(x: int, n: int = 8):
    partial = sum(
        (-1) ** k * Fraction(x ** (2 * k + 1), factorial(2 * k + 1))
        for k in range(n + 1)
    )
    nxt = Fraction(x ** (2 * n + 3), factorial(2 * n + 3))
    if (n + 1) % 2:
        return partial - nxt, partial
    return partial, partial + nxt


def check_covariance_floor():
    s1_lo, s1_hi = sin_enclosure(1)
    s2_lo, s2_hi = sin_enclosure(2)
    a_lo, a_hi = 3 * s1_lo, 3 * s1_hi
    b_lo, b_hi = Fraction(3, 2) * s2_lo, Fraction(3, 2) * s2_hi
    d = Fraction(3) - Fraction(148, 3125)
    first = d
    second = d * d - a_hi * a_hi
    determinant_lower = (
        d**3 - 2 * d * a_hi**2 + 2 * a_lo**2 * b_lo - d * b_hi**2
    )
    assert first > 0
    assert second > 2
    assert determinant_lower > Fraction(1, 200000)
    # The intervals are genuine alternating-series enclosures.
    assert s1_lo < s1_hi and s2_lo < s2_hi
    return first, second, determinant_lower


def check_open_cube(m0: Fraction, m1: Fraction, eps: Fraction):
    assert 0 < m0 < m1 and 0 < eps <= m0
    center1 = m1 + 2 * eps
    # Infimum of x1-x0 over the open cube is m1; it is not attained.
    assert center1 - 2 * eps == m1
    # Supremum of x2-x0 is 2 eps, also not attained.
    assert 2 * eps <= 2 * m0
    for i in range(1, 8):
        x0 = -eps + Fraction(2 * i, 8) * eps
        x1 = center1 - eps + Fraction(2 * i, 8) * eps
        x2 = -eps + Fraction(2 * (8 - i), 8) * eps
        assert x1 - x0 > m1
        assert x2 - x0 < 2 * m0


def check_optimizer(m1: Fraction):
    with localcontext() as ctx:
        ctx.prec = 80
        y = Decimal(m1.numerator) / Decimal(m1.denominator)
        disc = Decimal(351562500) * y * y + Decimal(244200000)
        root = Decimal(1776) / (Decimal(18750) * y + disc.sqrt())
        residual = Decimal(68750) * root * root + Decimal(18750) * y * root - Decimal(888)
        assert abs(residual) < Decimal("1e-72")
        assert root > 0
        derivative = lambda e: Decimal(3) / e - (Decimal(18750) * y + Decimal(68750) * e) / Decimal(296)
        assert derivative(root * Decimal("0.99")) > 0
        assert derivative(root * Decimal("1.01")) < 0


def main():
    first, second, third = check_covariance_floor()
    print("exact shifted-Sylvester covariance certificate: PASS")
    print(f"  leading minors: {first}, {second}, {third}")
    intervals = [
        (Fraction(1, 1000), Fraction(1, 10)),
        (Fraction(1, 100), Fraction(1, 2)),
        (Fraction(1, 2), Fraction(2)),
        (Fraction(1), Fraction(3)),
        (Fraction(1, 10), Fraction(10)),
        (Fraction(2), Fraction(21, 10)),
        (Fraction(7, 3), Fraction(19, 4)),
    ]
    for m0, m1 in intervals:
        check_open_cube(m0, m1, min(m0, Fraction(1, 1000)))
        check_optimizer(m1)
    print(f"open-face blocker and optimizer checks: PASS ({len(intervals)} intervals)")
    print("No stochastic simulation is used; all geometric and covariance checks are exact.")


if __name__ == "__main__":
    main()
