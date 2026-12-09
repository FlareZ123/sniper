#!/usr/bin/env python3
"""Exact normalization checks for the Jack evaluation-kernel identity.

This verifies finite hook-product identities, not the general torus/Cauchy
theorems used in the analytic proof. Standard library only.
"""

from fractions import Fraction as F
from math import factorial
import json


def partitions(n, maximum, slots):
    if n == 0:
        yield ()
        return
    if slots == 0:
        return
    for first in range(min(n, maximum), 0, -1):
        for tail in partitions(n - first, first, slots - 1):
            yield (first,) + tail


def kernel_term(shape, d, alpha):
    hook, dual_hook = F(1), F(1)
    eval_product, shifted_eval_product = F(1), F(1)
    for i, row in enumerate(shape):
        for j in range(row):
            arm = row - j - 1
            leg = sum(other > j for other in shape[i + 1:])
            hook *= alpha * arm + leg + 1
            dual_hook *= alpha * arm + leg + alpha
            eval_product *= d + alpha * j - i
            shifted_eval_product *= d + alpha * (j + 1) - i - 1
    p_at_identity = eval_product / hook
    normalized_torus_norm = (
        dual_hook / hook * eval_product / shifted_eval_product
    )
    assert p_at_identity > 0 and normalized_torus_norm > 0
    return p_at_identity**2 / normalized_torus_norm


def rising(a, n):
    result = F(1)
    for j in range(n):
        result *= a + j
    return result


parameters = (F(1, 2), F(1), F(2), F(3, 2), F(3))
cases = terms = 0
for alpha in parameters:
    for d in range(1, 7):
        gamma = d + F(d * (d - 1), 1) / alpha
        for n in range(13):
            actual = F(0)
            for shape in partitions(n, n, d):
                actual += kernel_term(shape, d, alpha)
                terms += 1
            expected = rising(gamma, n) / factorial(n)
            assert actual == expected, (alpha, d, n, actual, expected)
            cases += 1

# Independent low-degree anchors, including the non-Schur parameter alpha=2.
assert kernel_term((1,), 2, F(2)) == 3
assert kernel_term((2,), 2, F(2)) == 5
assert kernel_term((1, 1), 2, F(2)) == 1

print(json.dumps({
    "status": "PASS",
    "arithmetic": "stdlib Fraction; hook products versus rising factorial",
    "jack_alpha": [str(a) for a in parameters],
    "dimensions": [1, 6],
    "degrees": [0, 12],
    "identities_checked": cases,
    "partition_terms": terms,
    "formula": "sum P_lambda(1)^2 / probability_torus_norm = (gamma)_N / N!",
    "scope": "finite arithmetic normalization checks; general theorem is analytic"
}, indent=2))
