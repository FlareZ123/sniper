#!/usr/bin/env python3
"""Exact scalar checks for effective_inverse_second_order61.md.

The inversion identity and strict staircase argument are proved in the
manuscript. These checks use integers and fractions only.
"""
from fractions import Fraction as F

checks = {
    "d_lower": F(91, 72) / F(63, 5) == F(455, 4536) > F(1, 10),
    "e_upper": F(1, 81) + F(7, 108) == F(25, 324) < F(2, 25),
    "log_ratio": 3**4 == 81 < 90,
    "M_derivative_margin": 4 * F(1, 10)**2 * (4 + 1) - F(4, 25) == F(1, 25) > 0,
    "quadratic_term": F(100, 32**2) == F(25, 256),
    "root_remainder": F(2 * 10, 64) == F(5, 16),
    "logarithmic_term": 4 * F(1, 9)**2 * 10 * 10 / 32 == F(25, 162),
    "critical_inverse_total": F(25, 256) + F(5, 16) + F(25, 162 * 8) < F(1, 2),
    "coarse_upper_index": F(1, 81) + F(1, 1000)**2 < 1,
    "input_log_lower": 3**6 == 729 < 1000,
    "integer_plus_one": 2 + F(1, 36) == F(73, 36) < 3,
}
for name, passed in checks.items():
    if not passed:
        raise SystemExit("FAILED: " + name)
print(f"all {len(checks)} exact inverse-second-order scalar checks pass")
