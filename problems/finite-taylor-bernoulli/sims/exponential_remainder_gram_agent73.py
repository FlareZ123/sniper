#!/usr/bin/env python3
"""Exact formal-series witnesses for the Taylor-remainder PSD hierarchy.

Standard library only.  Reuses the already checked rank-one perturbation
parameters, but expands every remainder determinant and cofactor directly.
It does not approximate a numerical exponential or replace the field proof.
"""
from fractions import Fraction
from itertools import permutations
from math import factorial, prod
import json

from exponential_gram_agent73 import exp_series, first_nonzero, sign


def multiply(a, b, cutoff):
    out = {}
    for i, x in a.items():
        for j, y in b.items():
            if i + j <= cutoff:
                out[i + j] = out.get(i + j, Fraction(0)) + x * y
    return {i: x for i, x in out.items() if x}


def determinant(powers, m, cutoff):
    r = len(powers)
    entries = {}
    for i in range(r):
        for j in range(r):
            a = powers[i] + powers[j]
            entries[i, j] = {
                k * a: Fraction(1, factorial(k))
                for k in range(m + 1, cutoff // a + 1)
            }
    out = [Fraction(0) for _ in range(cutoff + 1)]
    for permutation in permutations(range(r)):
        term = {0: Fraction(sign(permutation))}
        for i in range(r):
            term = multiply(term, entries[i, permutation[i]], cutoff)
        for exponent, coefficient in term.items():
            out[exponent] += coefficient
    return out


def leading_degree(powers, m):
    r = len(powers)
    return 2 * sum((m + 1 + r - i) * b
                   for i, b in enumerate(powers, 1))


def check(n, m):
    p = n + 1
    r = p - m + 1
    M = p * (p + 1) // 2 + 1
    powers = list(range(M - r + 1, M + 1))
    delta = 2 * p * M + 1
    d = leading_degree(powers, m)
    c = leading_degree(powers[:-1], m)
    assert d - c == 2 * (p + 1) * M - r * (r - 1)
    assert d - c - delta >= 1
    expected_d = Fraction(1, prod(factorial(k)
                                  for k in range(m + 1, m + r + 1)))
    expected_c = Fraction(1, prod(factorial(k)
                                  for k in range(m + 1, m + r)))
    full = determinant(powers, m, d)
    cofactor = determinant(powers[:-1], m, d - delta)
    assert first_nonzero(full) == (d, expected_d)
    assert first_nonzero(cofactor) == (c, expected_c)
    old = exp_series(((2 * M, 1),), d - c)
    new = exp_series(((2 * M, 1), (delta, -1)), d - c)
    changed = full[:]
    for i, change in enumerate(a - b for a, b in zip(new, old)):
        if change:
            for j, coefficient in enumerate(cofactor):
                if coefficient and i + j <= d:
                    changed[i + j] += change * coefficient
    negative = first_nonzero(changed)
    assert negative == (c + delta, -expected_c)
    return {
        "odd_taylor_degree": n,
        "remainder_degree": m,
        "first_failing_matrix_order": r,
        "point_exponents": powers,
        "old_leading_term": [d, str(expected_d)],
        "cofactor_leading_term": [c, str(expected_c)],
        "new_leading_term": [negative[0], str(negative[1])],
        "exponent_margin": d - c - delta,
        "status": "PASS",
    }


if __name__ == "__main__":
    for n in range(1, 102, 2):
        p = n + 1
        M = p * (p + 1) // 2 + 1
        for m in range(p + 1):
            r = p - m + 1
            assert 2 * M - r * (r - 1) - 1 >= 1
    checks = [check(n, m) for n in (1, 3) for m in range(n + 2)]
    print(json.dumps({
        "formula_checks": "all m=0,...,n+1; odd n=1,...,101 PASS",
        "exact_determinant_checks": checks,
    }, indent=2))
