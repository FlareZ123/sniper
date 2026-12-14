#!/usr/bin/env python3
"""Exact rational constants for chord_classification.md.

This checks finite arithmetic only. Analytic identities and integral
inequalities are proved in the accompanying manuscript, not inferred here.
"""

from fractions import Fraction as Q
from math import factorial
import json


def atanh_log_lower(x, terms):
    t = (Q(x) - 1) / (Q(x) + 1)
    return 2 * sum((t ** (2 * j + 1) / (2 * j + 1)
                    for j in range(terms)), Q(0))


def exp_lower(x, degree):
    return sum((x ** j / factorial(j)
                for j in range(degree + 1)), Q(0))


def main():
    # Positive-series comparisons give the strict logarithm bounds.
    assert atanh_log_lower(2, 1) == Q(2, 3)
    assert atanh_log_lower(3, 2) == Q(13, 12)
    assert atanh_log_lower(5, 4) > Q(8, 5)
    assert exp_lower(Q(7, 10), 3) > 2
    assert exp_lower(Q(11, 10), 5) > 3

    harmonic5 = sum((Q(1, n) for n in range(1, 6)), Q(0))
    assert harmonic5 - Q(1, 12) - Q(8, 5) == Q(3, 5)
    zeta2_sum = sum((Q(1, n*n) for n in range(1, 6)), Q(0))
    assert zeta2_sum == Q(5269, 3600)
    assert zeta2_sum + Q(1, 6) > Q(8, 5)
    assert zeta2_sum + Q(1, 5) < Q(5, 3)

    # Euler B4 derivative remainders at zero and one.
    rprime0 = Q(6, 24) * Q(1, 90)
    assert rprime0 == Q(1, 360)
    zeta_prime0_mid = -1 + Q(1, 12) - Q(2, 720)
    assert zeta_prime0_mid - rprime0 == -Q(83, 90)
    assert zeta_prime0_mid + rprime0 == -Q(11, 12)
    rprime1 = (Q(50, 120) + Q(24, 480)) / 24
    assert rprime1 == Q(7, 360)
    neg_gamma1_mid = Q(1, 12) - Q(11, 720)
    assert neg_gamma1_mid - rprime1 == Q(7, 144)
    assert neg_gamma1_mid + rprime1 == Q(7, 80)

    t2_lower = Q(1, 2) + Q(1, 2) + Q(11, 12) - Q(5, 3)
    t2_upper = Q(1, 2) + Q(3, 5) + Q(83, 90) - Q(8, 5)
    assert t2_lower == Q(1, 4)
    assert t2_upper == Q(19, 45)
    t3_lower = t2_lower + Q(1, 2) - Q(7, 10)
    t4_upper = t2_upper + Q(7, 6) - Q(2, 3) - Q(13, 12)
    assert t3_lower == Q(1, 20)
    assert t4_upper == -Q(29, 180)

    u2_lower = Q(8, 5) + Q(7, 144) - Q(1, 2) - Q(3, 5)
    u2_upper = Q(5, 3) + Q(7, 80) - Q(1, 2) - Q(1, 2)
    assert u2_lower == Q(79, 144)
    assert u2_upper == Q(181, 240)
    u4_lower = u2_lower - Q(7, 6) + Q(2, 3)/2 + Q(13, 12)/3
    u5_upper = u2_upper - Q(23, 12) + Q(7, 10) + Q(11, 10)/3
    assert u4_lower == Q(11, 144)
    assert u5_upper == -Q(23, 240)
    neg_zeta_prime2_upper = Q(1, 3) + Q(7, 10)/4 + 4*Q(11, 10)/9
    assert neg_zeta_prime2_upper == Q(359, 360)
    assert Q(1, 48)/6 == Q(1, 288)

    report = {
        "status": "PASS",
        "arithmetic": "fractions.Fraction only; no floating-point premises",
        "strict_sign_margins": {
            "T(3) lower": str(t3_lower),
            "T(4) upper": str(t4_upper),
            "U(4) lower": str(u4_lower),
            "U(5) upper": str(u5_upper),
            "U'(2) upper": str(neg_zeta_prime2_upper - 1),
        },
        "normalized_gap_derivative_lower": "1/288",
        "scope": "finite rational constants only; analytic proof in manuscript",
    }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
