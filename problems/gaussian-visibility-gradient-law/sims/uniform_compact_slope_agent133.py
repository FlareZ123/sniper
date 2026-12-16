#!/usr/bin/env python3
"""Exact rational regression for Agent 133's compact-slope Gaussian blocker."""
from fractions import Fraction
from math import factorial, isfinite, log, pi, sqrt


def sin_interval(x: int, n: int = 8) -> tuple[Fraction, Fraction]:
    """Alternating Taylor enclosure; for x in {1,2}, terms decrease from k=0."""
    partial = sum(
        ((-1) ** k) * Fraction(x ** (2 * k + 1), factorial(2 * k + 1))
        for k in range(n + 1)
    )
    nxt = Fraction(x ** (2 * n + 3), factorial(2 * n + 3))
    return (partial - nxt, partial) if (n + 1) % 2 else (partial, partial + nxt)


def covariance_shifted_minors():
    s1_lo, s1_hi = sin_interval(1)
    s2_lo, s2_hi = sin_interval(2)
    a_lo, a_hi = 3 * s1_lo, 3 * s1_hi
    b_lo, b_hi = Fraction(3, 2) * s2_lo, Fraction(3, 2) * s2_hi
    d = Fraction(3) - Fraction(148, 3125)
    first = d
    second = d * d - a_hi * a_hi
    third_lower = (
        d**3 - 2 * d * a_hi**2 + 2 * a_lo**2 * b_lo - d * b_hi**2
    )
    assert first > 0
    assert second > 2
    assert third_lower > Fraction(1, 200000)
    return first, second, third_lower


def optimized_epsilon(m0: float, m1: float) -> float:
    # Positive root of 112500 eps^2 + 25000*m1*eps - 888 = 0.
    disc = 625_000_000 * m1 * m1 + 399_600_000
    return 1776 / (25_000 * m1 + sqrt(disc))


def cube_lower_bound(m0: float, m1: float):
    assert 0 < m0 < m1
    eps = min(m0 / 4, optimized_epsilon(m0, m1))
    norm_sq = (m1 + 4 * eps) ** 2 + 2 * eps**2
    log_q = (
        log(8) + 3 * log(eps)
        - log(3 * sqrt(3) * (2 * pi) ** 1.5)
        - (3125 / 296) * norm_sq
    )
    assert eps > 0 and isfinite(log_q)
    return eps, log_q


def check_cube_blocks_all_slopes(m0: Fraction, m1: Fraction, eps: Fraction):
    assert 0 < m0 < m1 and 0 < eps <= m0 / 4
    center1 = m1 + 3 * eps
    # Every cube point satisfies the strict endpoint inequalities, with
    # uniform margins eps and at least 3*m0/2 respectively.
    min_first_increment = center1 - 2 * eps
    max_second_increment = 2 * eps
    assert min_first_increment - m1 == eps > 0
    assert 2 * m0 - max_second_increment >= Fraction(3, 2) * m0 > 0
    # Check a full rational 5-by-5-by-5 grid inside the support cube.
    for i in range(5):
        x0 = -eps + Fraction(i, 2) * eps
        for j in range(5):
            x1 = center1 - eps + Fraction(j, 2) * eps
            for k in range(5):
                x2 = -eps + Fraction(k, 2) * eps
                assert x1 - x0 > m1
                assert x2 - x0 < 2 * m0


def main():
    first, second, third = covariance_shifted_minors()
    print("covariance shift Sylvester checks: PASS")
    print("  first minor > 0")
    print("  second minor > 2")
    print("  third minor > 1/200000")
    print(f"  third-minor rational lower bound = {float(third):.12g}")
    assert float(third) > 0.000005

    cases = [(Fraction(1, 2), Fraction(2)), (Fraction(1), Fraction(3)),
             (Fraction(1, 10), Fraction(10)), (Fraction(1, 1000), Fraction(1)),
             (Fraction(2), Fraction(21, 10))]
    for m0, m1 in cases:
        eps = min(m0 / 4, Fraction(1, 1000))
        check_cube_blocks_all_slopes(m0, m1, eps)
        eps_feasible, log_q = cube_lower_bound(float(m0), float(m1))
        root = optimized_epsilon(float(m0), float(m1))
        assert eps_feasible > 0 and isfinite(log_q)
        # The unconstrained cube radius is the unique maximizer; the actual
        # choice is capped at m0/4 when that maximizer is infeasible.
        derivative = lambda e: 3 / e - (25_000 * float(m1) + 112_500 * e) / 296
        assert derivative(root * 0.99) > 0
        assert derivative(root * 1.01) < 0
        assert eps_feasible <= float(m0) / 4 and eps_feasible <= root
        print(f"interval [{m0},{m1}]: epsilon={eps_feasible:.9g}, log(q*)={log_q:.9g}")
    print("uniform compact-slope cube and optimizer checks: PASS")


if __name__ == "__main__":
    main()
