"""Exact rational support for Agent12's analytic Gao concavity theorem.

This script checks only rational margins and finite logarithm bounds. It is not
a computational proof of the analytic Euler, variation, or continuation steps.
"""
from fractions import Fraction as F
import json


def log_bounds(x: int, terms: int):
    t = F(x - 1, x + 1)
    lo = 2 * sum((t ** (2*j + 1) / (2*j + 1)
                  for j in range(terms)), F(0))
    hi = lo + 2 * t ** (2*terms + 1) / (
        (2*terms + 1) * (1 - t*t))
    return lo, hi


def main():
    margins = {}
    assert F(1, 16) * (F(2, 3) + F(11, 27) + F(2, 27)) == F(31, 432)
    assert 2 - F(9, 64) - F(1, 8) - F(31, 432) == F(2873, 1728)
    assert F(11, 5) ** 2 < 5 < F(9, 4) ** 2
    assert sum((F(1, 1), F(1, 1), F(1, 2), F(1, 6), F(1, 24))) > F(27, 10)
    min_bound = F(105, 64) / (F(27, 10) ** 5 * F(6, 5))
    assert min_bound == F(546875, 57395628) < F(1, 100)
    margins['derivative_negative'] = F(28, 2187) - F(1, 100)
    assert margins['derivative_negative'] == F(613, 218700) > 0

    l2, u2 = log_bounds(2, 1)
    l3, u3 = log_bounds(3, 2)
    l5, u5 = log_bounds(5, 2)
    l7, u7 = log_bounds(7, 3)
    assert l2 == F(2, 3) and u2 < F(7, 10)
    assert l3 == F(13, 12) and u3 == F(11, 10)
    assert l5 == F(124, 81) > F(3, 2) and u5 < F(5, 3)
    assert l7 == F(4803, 2560) > F(15, 8)
    # The upper formula strictly overbounds the positive infinite tail because
    # later denominators are strictly larger. Equality of u3 with 11/10 still
    # therefore proves the strict logarithm upper bound.
    assert log_bounds(2, 2)[0] == F(56, 81)
    assert F(1, 4) * F(56, 81) * (2 - 3 * F(56, 81)) == -F(28, 2187)

    j1_lower = 2 * (1 + F(1, 8) + F(1, 27)) - F(31, 432)
    j1_upper = 2 * (1 + F(1, 8) + F(1, 27) + F(1, 18)) + F(31, 432)
    assert j1_lower == F(973, 432)
    assert j1_upper == F(361, 144)
    upper_sum = F(49, 200) + F(121, 300) + F(49, 100) + F(5, 9) + F(27, 50)
    lower_sum = F(2, 9) + F(169, 432) + F(4, 9) + F(9, 20) + F(49, 96) + F(225, 448)
    assert upper_sum == F(4021, 1800)
    assert lower_sum == F(152441, 60480)
    margins['J7_positive'] = j1_lower - upper_sum
    margins['J8_negative'] = lower_sum - j1_upper
    assert margins['J7_positive'] == F(199, 10800) > 0
    assert margins['J8_negative'] == F(821, 60480) > 0
    assert F(1, 16) * (F(1, 2) + F(2, 3) * F(1, 4)) == F(1, 24)
    assert sum((F(1, n**3) for n in range(1, 7)), F(0)) + F(1, 98) > F(6, 5)
    assert sum((F(1), F(1), F(1, 2), F(1, 6)), F(0)) == F(8, 3)
    assert F(65, 24) + F(1, 100) < F(11, 4) < 3
    margins['H_e_positive'] = F(12, 5) - F(11, 4) + F(1, 2) - F(1, 16) - F(1, 24)
    assert margins['H_e_positive'] == F(11, 240) > 0
    margins['mixed_derivative_negative'] = F(1, 36) - F(1, 100)
    assert margins['mixed_derivative_negative'] == F(4, 225) > 0
    print(json.dumps({
        'status': 'PASS',
        'scope': 'rational margins and logarithm-series bounds only',
        'margins': {k: str(v) for k, v in margins.items()},
        'minimum_error_upper': str(min_bound),
        'R_enclosure': '(7,8)',
    }, indent=2))


if __name__ == '__main__':
    main()
