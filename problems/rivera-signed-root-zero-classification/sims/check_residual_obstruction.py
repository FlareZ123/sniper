#!/usr/bin/env python3
"""Exact nine-generator obstruction, including an independent signed recurrence."""
import json
from fractions import Fraction
from itertools import combinations_with_replacement
from math import factorial, lcm, prod

from check_three_free import signed_counts, valuation
from check_short_range import forbidden_powers


def main() -> None:
    k = 1
    for j in range(1, 423):
        k = lcm(k, j)
    divisor = 4 * 5 * 11 * 13 * 131 * 137 * 157 * 163 * 173
    assert k % divisor == 0
    k //= divisor
    expected = [121, 125, 128, 131, 137, 157, 163, 169, 173]
    assert forbidden_powers(k, 422) == expected
    assert k % (421 * 422) == 0
    support = {}
    for n in (421, 422):
        reps = [rep for length in (1, 2, 3)
                for rep in combinations_with_replacement(expected, length) if sum(rep) == n]
        assert all(len(rep) == len(set(rep)) == 3 for rep in reps)
        support[n] = reps
    assert support[421] == [(121, 131, 169), (121, 137, 163)]
    assert support[422] == [(121, 128, 173), (125, 128, 169),
                            (128, 131, 163), (128, 137, 157)]
    coefficients = {n: sum((Fraction(1, prod(rep)) for rep in reps), Fraction(0))
                    for n, reps in support.items()}
    pair_sum = 128 * coefficients[422]
    assert pair_sum == Fraction(38270457718016, 203098778155541125)
    assert valuation(pair_sum.numerator, 2) - valuation(pair_sum.denominator, 2) == 8
    difference = coefficients[422] - coefficients[421]
    assert difference == Fraction(148006742172, 203098778155541125)
    assert valuation(difference.numerator, 5) - valuation(difference.denominator, 5) == -3
    signed = signed_counts(k, 422)[422]
    assert signed == difference * factorial(422)
    print(json.dumps({
        "status": "PASS",
        "k_bit_length": k.bit_length(),
        "minimal_forbidden_powers_through_422": expected,
        "triples_at_421": support[421],
        "triples_at_422": support[422],
        "pair_sum_v2": 8,
        "coefficient_difference": str(difference),
        "independent_signed_recurrence_nonzero": signed != 0,
        "scope": "explicit obstruction to a universal2-adic pole argument; not a conjecture counterexample",
    }, indent=2))


if __name__ == "__main__":
    main()
