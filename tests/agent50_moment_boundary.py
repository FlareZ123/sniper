#!/usr/bin/env python3
"""Exact boundary regressions for Agent 50's tier moment Holder bound.

For positive integer tier masses x_i and q nonempty tiers, check
    (sum x_i^6)^29 <= q^23 (sum x_i^29)^6.
The test deliberately uses integer arithmetic only.
"""
from itertools import product


def check(xs):
    if not xs or any(x <= 0 for x in xs):
        raise AssertionError((xs, "positive nonempty profile required"))
    q = len(xs)
    p = sum(x**6 for x in xs)
    n = sum(x**29 for x in xs)
    lhs = p**29
    rhs = q**23 * n**6
    if lhs > rhs:
        raise AssertionError((xs, lhs, rhs, "Holder bound"))
    equality = lhs == rhs
    if equality != (len(set(xs)) == 1):
        raise AssertionError((xs, "equality characterization"))
    return 1


cases = 0
# Exhaustive small profiles, including the first tier counts beyond the
# author's existing q<=5 exhaustive regression.
for q, alphabet in ((1, range(1, 8)), (2, range(1, 8)),
                    (3, range(1, 7)), (4, range(1, 6)),
                    (5, range(1, 5)), (6, range(1, 5)),
                    (7, range(1, 4)), (8, range(1, 3))):
    for xs in product(alphabet, repeat=q):
        cases += check(xs)

# Equality and near-equality at large tier counts.
for q in (1, 2, 3, 5, 8, 16, 32, 64, 127):
    cases += check([37] * q)
    cases += check([37] * (q - 1) + [38])

# Highly unbalanced and scale-stress profiles.
for q in (2, 3, 7, 16, 64):
    cases += check([1] * (q - 1) + [10**4])
    cases += check([10**4] * (q - 1) + [1])
    cases += check([10**9 * i for i in range(1, q + 1)])

print(f"PASS: {cases} exact integer boundary profiles")
