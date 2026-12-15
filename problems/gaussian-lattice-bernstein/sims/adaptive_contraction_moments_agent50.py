#!/usr/bin/env python3
"""Exact integer checks for the weighted-union tier moment inequalities."""
from itertools import product
import random


def check(xs):
    q = len(xs)
    p1 = sum(xs)
    p2 = sum(x * x for x in xs)
    n = sum(x**9 for x in xs)
    assert p1**2 <= q * p2, (xs, "Cauchy bound")
    assert p2**9 <= q**7 * n**2, (xs, "Holder bound")
    return 1


cases = 0
for q in range(1, 6):
    for xs in product(range(1, 8), repeat=q):
        cases += check(xs)

rng = random.Random(501509)
for q in range(1, 65):
    for _ in range(200):
        cases += check([rng.randint(1, 10**6) for _ in range(q)])

for q in range(1, 20):
    xs = [7] * q
    p1, p2, n = sum(xs), sum(x*x for x in xs), sum(x**9 for x in xs)
    assert p1**2 == q * p2
    assert p2**9 == q**7 * n**2
    cases += check(xs)

cases += check([1] * 63 + [10**6])
print(f"PASS: {cases} exact integer profile checks")
