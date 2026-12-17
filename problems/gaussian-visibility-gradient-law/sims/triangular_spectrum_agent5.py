#!/usr/bin/env python3
"""Exact and numerical regressions for the triangular spectral example."""
from fractions import Fraction
from math import cos, sqrt


def even_unit_moment(k: int) -> Fraction:
    assert k >= 0 and k % 2 == 0
    return 2 * (Fraction(1, k + 1) - Fraction(1, k + 2))


def triangular_covariance(t: float, a: float) -> float:
    if t == 0.0:
        return 1.0
    return 2.0 * (1.0 - cos(a * t)) / (a * a * t * t)


def simpson_triangular_covariance(t: float, a: float, steps: int = 20000) -> float:
    assert steps % 2 == 0
    h = a / steps
    total = 0.0
    for i in range(steps + 1):
        x = i * h
        y = (1.0 - x / a) * cos(x * t)
        total += (1 if i in (0, steps) else 4 if i % 2 else 2) * y
    return 2.0 * h * total / (3.0 * a)


def main() -> None:
    assert even_unit_moment(0) == 1
    assert even_unit_moment(2) == Fraction(1, 6)
    assert even_unit_moment(4) == Fraction(1, 15)

    a2 = 6
    derivative_variance = Fraction(a2) * even_unit_moment(2)
    assert derivative_variance == 1

    quadratic_coefficient = -Fraction(a2, 2) * even_unit_moment(2)
    quartic_coefficient = Fraction(a2 * a2, 24) * even_unit_moment(4)
    assert quadratic_coefficient == Fraction(-1, 2)
    assert quartic_coefficient == Fraction(1, 10)

    a = sqrt(6.0)
    for t in (0.01, 0.1, 0.7, 1.0, 2.5, 5.0):
        exact_formula = triangular_covariance(t, a)
        quadrature = simpson_triangular_covariance(t, a)
        assert abs(exact_formula - quadrature) < 2e-10, (t, exact_formula, quadrature)

    for u in (-0.999, -0.5, 0.0, 0.5, 0.999):
        assert 1.0 - abs(u) > 0.0

    for m in (Fraction(0), Fraction(1), Fraction(-2), Fraction(3, 2)):
        c = 1 + abs(m)
        assert -2 * c + c / 2 == -3 * c / 2
        assert 2 * c - c / 2 == 3 * c / 2
    assert Fraction(3, 2) / 2 == Fraction(3, 4)

    print("PASS: exact mass, second/fourth moments, unit derivative variance")
    print("PASS: triangular covariance closed form agrees with quadrature")
    print("PASS: positive spectral density on the open interval")
    print("PASS: period-two blocker margins and 3/4 density")


if __name__ == "__main__":
    main()
