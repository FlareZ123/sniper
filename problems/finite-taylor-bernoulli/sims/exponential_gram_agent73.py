#!/usr/bin/env python3
"""Exact formal-series checks for the exponential-Gram Taylor obstruction.

Standard library only.  The all-n theorem is analytic/algebraic; the checks
below independently expand its n=1 and n=3 determinants with Fraction.
No numerical exponential or floating-point sign is used.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import factorial, prod
import json


def sign(p):
    return -1 if sum(p[i] > p[j] for i in range(len(p))
                     for j in range(i + 1, len(p))) % 2 else 1


def parameters(n):
    assert n >= 1 and n % 2
    r = n + 3
    m = (r - 1) * (r - 2) // 2 + 1
    powers = list(range(m - r + 2, m + 1))
    delta_degree = 2 * m * (n + 1) + 1
    determinant_degree = 2 * sum((r - i) * b
                                for i, b in enumerate(powers, 1))
    cofactor_degree = 2 * sum((r - 1 - i) * b
                             for i, b in enumerate(powers[:-1], 1))
    # Exact symbolic relation that makes the negative perturbation dominate.
    assert determinant_degree - cofactor_degree == delta_degree + 1
    assert powers[0] > 0
    assert len(powers) == r - 1
    assert all(a + b < 2 * m for i, a in enumerate(powers)
               for j, b in enumerate(powers)
               if not (i == j == r - 2))
    return r, m, powers, delta_degree, determinant_degree, cofactor_degree


def exp_series(poly, degree):
    """exp(sum c_j s^j) mod s^(degree+1), via exact differentiated recurrence."""
    result = [Fraction(0) for _ in range(degree + 1)]
    result[0] = Fraction(1)
    terms = sorted(poly)
    for k in range(1, degree + 1):
        result[k] = sum((j * c * result[k - j]
                         for j, c in terms if j <= k), Fraction(0)) / k
    return result


def gram_determinant(powers, degree):
    """Rows/cols are (0,s^b_1,...); combine identical exponential monomials."""
    n = len(powers) + 1
    terms = Counter()
    for p in permutations(range(n)):
        exponent = Counter()
        for i in range(1, n):
            if p[i]:
                exponent[powers[i - 1] + powers[p[i] - 1]] += 1
        terms[tuple(sorted(exponent.items()))] += sign(p)
    result = [Fraction(0) for _ in range(degree + 1)]
    for polynomial, multiplier in terms.items():
        if not multiplier:
            continue
        series = exp_series(polynomial, degree)
        for k, coefficient in enumerate(series):
            result[k] += multiplier * coefficient
    return result, sum(v != 0 for v in terms.values())


def first_nonzero(series):
    return next((k, v) for k, v in enumerate(series) if v)


def check(n):
    r, m, powers, delta, d, c = parameters(n)
    full, full_terms = gram_determinant(powers, d)
    minor, minor_terms = gram_determinant(powers[:-1], d - delta)
    full_first = first_nonzero(full)
    minor_first = first_nonzero(minor)
    expected_full = Fraction(1, prod(factorial(k) for k in range(r)))
    expected_minor = Fraction(1, prod(factorial(k) for k in range(r - 1)))
    assert full_first == (d, expected_full), full_first
    assert minor_first == (c, expected_minor), minor_first
    old_entry = exp_series(((2 * m, 1),), d - c)
    new_entry = exp_series(((2 * m, 1), (delta, -1)), d - c)
    change = [a - b for a, b in zip(new_entry, old_entry)]
    modified = full[:]
    for j, a in enumerate(change):
        if a:
            for k, b in enumerate(minor):
                if b and j + k <= d:
                    modified[j + k] += a * b
    modified_first = first_nonzero(modified)
    assert modified_first == (d - 1, -expected_minor), modified_first
    return {
        "odd_taylor_degree": n,
        "matrix_order": r,
        "t_exponent": 2 * m,
        "point_exponents_after_zero": powers,
        "delta_exponent": delta,
        "original_leading_term": [d, str(expected_full)],
        "principal_cofactor_leading_term": [c, str(expected_minor)],
        "perturbed_leading_term": [d - 1, str(-expected_minor)],
        "combined_exponential_terms": [full_terms, minor_terms],
        "exact_status": "PASS",
    }


if __name__ == "__main__":
    # This finite formula check supplements, rather than replaces, the printed
    # identity for arbitrary ordinary odd n in the manuscript.
    for n in range(1, 102, 2):
        parameters(n)
    print(json.dumps({"formula_checks": "odd n=1,...,101 PASS",
                      "exact_determinant_checks": [check(1), check(3)]},
                     indent=2))
