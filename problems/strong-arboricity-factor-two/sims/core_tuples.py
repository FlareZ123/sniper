#!/usr/bin/env python3
"""Exhaustive eight-pattern count of admissible injective spoke tuples."""
from itertools import combinations, product
from math import comb

edges = list(combinations(range(4), 2))
opposite = [(i, j) for i, j in combinations(range(6), 2)
            if not set(edges[i]) & set(edges[j])]
assert len(opposite) == 3
counts = {}
for bits in product([0, 1], repeat=3):
    colors = list(range(6))
    for merge, (i, j) in zip(bits, opposite):
        if merge:
            colors[j] = colors[i]
    allowed = [set(range(8)) - {colors[j] for j, e in enumerate(edges)
                               if i in e} for i in range(4)]
    assert all(len(a) == 5 for a in allowed)
    count = sum(len(set(s)) == 4 for s in product(*allowed))
    assert count == [270, 218, 168, 120][sum(bits)]
    counts[bits] = count
print(counts)
assert max(counts.values()) == 270
N = max(counts.values()) + 1
assert 4 + N + 5 * comb(N, 2) == 183200
print("PASS: N=271, order=183200")
