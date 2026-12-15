#!/usr/bin/env python3
"""Exact integer checks for the adaptive-tier Holder inequalities."""
from itertools import product
import random


def check(xs):
    q = len(xs)
    s = sum(x * x for x in xs)
    t = sum(x**4 for x in xs)
    u = sum(x**9 for x in xs)
    assert s**5 * t**2 <= q**5 * u**2, (xs, "first Holder bound")
    assert s**9 <= q**7 * u**2, (xs, "second Holder bound")
    assert s**2 <= q * t, (xs, "Cauchy bound")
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
    s, t, u = sum(x*x for x in xs), sum(x**4 for x in xs), sum(x**9 for x in xs)
    assert s**5 * t**2 == q**5 * u**2
    assert s**9 == q**7 * u**2
    cases += check(xs)

cases += check([1] * 63 + [10**6])
print(f"PASS: {cases} exact integer profile checks")
