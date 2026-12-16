#!/usr/bin/env python3
"""Exact finite diagnostic for the four-point parabola theorem (p=5).

No external packages; enumerate all multiplicity histograms with N=16 and
height<=4, then exact mod-5 subset-sum dynamic programming for lengths 1..4.
The general theorem is analytic, and this finite test is not its proof.
"""
from itertools import product

p = 5
N = 4 * (p - 1)
points = [(x, (x * x + 1) % p) for x in range(p)]
histograms = successful = 0

for multiplicities in product(range(p), repeat=p):
    if sum(multiplicities) != N:
        continue
    histograms += 1
    reachable = [set() for _ in range(p)]
    reachable[0].add((0, 0))
    for (x, y), multiplicity in zip(points, multiplicities):
        for _ in range(multiplicity):
            for length in range(p - 2, -1, -1):
                for a, b in tuple(reachable[length]):
                    reachable[length + 1].add(((a + x) % p, (b + y) % p))
    good = any((0, 0) in reachable[length] for length in range(1, p))
    if not good:
        raise AssertionError(f"zero-sum-free histogram: {multiplicities}")
    successful += 1

assert histograms == successful == 70, (histograms, successful)
print(f"PASS p={p} N={N} histograms={histograms} zero_sum_witnesses={successful}")
