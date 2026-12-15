#!/usr/bin/env python3
"""Exact integer checks for the optimized-cutoff tier power-mean inequality."""
from itertools import product
import random


def check(xs):
    q = len(xs)
    p = sum(x**6 for x in xs)
    n = sum(x**29 for x in xs)
    assert p**29 <= q**23 * n**6, (xs, "Holder bound")
    return 1


cases = 0
for q in range(1, 6):
    for xs in product(range(1, 8), repeat=q):
        cases += check(xs)

rng = random.Random(501509)
for q in range(1, 65):
    for _ in range(200):
        cases += check([rng.randint(1, 10**4) for _ in range(q)])

for q in range(1, 20):
    xs = [7] * q
    p, n = sum(x**6 for x in xs), sum(x**29 for x in xs)
    assert p**29 == q**23 * n**6
    cases += check(xs)

cases += check([1] * 63 + [10**4])
print(f"PASS: {cases} exact integer profile checks")
