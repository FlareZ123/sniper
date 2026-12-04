#!/usr/bin/env python3
"""Exact finite certificate for the quaternary word with digits (10,1,9,9).

The manuscript proves the word reduction and the inhomogeneous recurrence.
This program checks its finite seed data and exact rational root comparison.
Only Python integer and Fraction arithmetic are used.
"""

from fractions import Fraction
import json


DIGITS = (10, 1, 9, 9)
REWARDS = (1, 9, 10)
U = 82909497
V = 426598454
ROOT_NUMERATOR = 1019322249
ROOT_DENOMINATOR = 100000000


def reward(n):
    assert n >= 1
    return REWARDS[(n - 1) % 3]


def fraction_record(x):
    return {"numerator": x.numerator, "denominator": x.denominator}


def certificate():
    # F_i is the length of phi^n(i); W is the accumulated suffix Parikh vector.
    lengths = (1, 1, 1, 1)
    suffix = (0, 0, 0, 0)
    periods = []
    sums = []
    for n in range(14):
        periods.append(lengths[0])
        sums.append(sum(suffix))
        if n == 13:
            break
        f0, f1, f2, f3 = lengths
        lengths = (10 * f0 + f1, f0 + f2, 9 * f0 + f3, 9 * f0)
        w0, w1, w2, w3 = suffix
        suffix = (
            10 * w0 + w1 + 9 * w2 + 9 * w3 + reward(n + 1),
            w0,
            w1,
            w2,
        )

    assert periods[9] == 1279795362
    assert sums[9] == 248728491
    assert Fraction(sums[9], periods[9]) == Fraction(U, V)
    cross = [U * p - V * s for p, s in zip(periods, sums)]
    expected = [
        82909497, 485406013, 753894584, 321477743, 124944070,
        353268650, 538027893, 792776363, 398350837, 0,
        3417021607, 32519005704, 319394282560, 3248256458233,
    ]
    assert cross == expected
    assert all(x >= 0 for x in cross)
    assert [n for n, x in enumerate(cross) if x == 0] == [9]
    assert all(x >= 2 * V for x in cross[10:14])
    assert 29 * 2 * V - 30 * V >= 2 * V

    for n in range(4, 14):
        assert periods[n] == sum(
            DIGITS[j - 1] * periods[n - j] for j in range(1, 5)
        )
        assert cross[n] == (
            sum(DIGITS[j - 1] * cross[n - j] for j in range(1, 5))
            - V * (20 + reward(n))
        )
    for n in range(14):
        assert sums[n] == sum(
            reward(k) * periods[n - k] for k in range(1, n + 1)
        )

    n, d = ROOT_NUMERATOR, ROOT_DENOMINATOR
    root_polynomial_numerator = (
        n**4 - 10 * n**3 * d - n**2 * d**2 - 9 * n * d**3 - 9 * d**4
    )
    assert root_polynomial_numerator < 0
    root_lower = Fraction(n, d)
    series_upper = (root_lower**2 + 9 * root_lower + 10) / (root_lower**3 - 1)
    comparison_numerator = (
        U * (n**3 - d**3) - V * (n**2 * d + 9 * n * d**2 + 10 * d**3)
    )
    assert comparison_numerator > 0
    margin = Fraction(U, V) - series_upper
    assert margin > 0

    return {
        "digits": DIGITS,
        "reward_period": REWARDS,
        "maximizing_depth": 9,
        "ordinary_exponent": fraction_record(Fraction(19) + Fraction(U, V)),
        "attaining_factor_length": 19 * periods[9] + sums[9],
        "attaining_least_period": periods[9],
        "crossproducts_C0_through_C13": cross,
        "inductive_lower_threshold": 2 * V,
        "root_lower_bound": fraction_record(root_lower),
        "quartic_numerator_at_root_lower_bound": root_polynomial_numerator,
        "strict_comparison_numerator": comparison_numerator,
        "certified_lower_bound_on_E_minus_E_star": fraction_record(margin),
        "arithmetic": "integers and exact rational numbers only",
    }


if __name__ == "__main__":
    print(json.dumps(certificate(), indent=2))
