#!/usr/bin/env python3
"""Exact certificate for Alexandersson--Sulzgruber C7.13 counterexample.

The reduction to whole path packages is proved in the manuscript.
"""
from collections import Counter
from itertools import combinations
from math import comb

weights = [6] * 10 + [1] * 6
paths = []
next_vertex = 2
arcs = []
for w in weights:
    path = list(range(next_vertex, next_vertex + w))
    next_vertex += w
    paths.append(path)
    arcs += [(0, path[0]), (1, path[0])]
    arcs += list(zip(path, path[1:]))

assert next_vertex == 68 and len(arcs) == 82
assert len(set(arcs)) == 82 and all(u < v for u, v in arcs)
assert len({v for path in paths for v in path}) == 66
counts = Counter()
for k in range(len(paths) + 1):
    for J in combinations(range(len(paths)), k):
        if sum(weights[i] for i in J) != 6:
            continue
        J = set(J)
        for root2 in (0, 1):
            B2 = {root2} | {v for i in J for v in paths[i]}
            B1 = set(range(68)) - B2
            assert len(B1) == 61 and len(B2) == 7
            forced = [(u, v) for u, v in arcs if (u in B2) == (v in B2)]
            forward = [(u, v) for u, v in arcs if u in B1 and v in B2]
            indegrees = Counter(v for u, v in forced)
            assert len(forced) == 66
            assert all(indegrees[v] == (0 if v < 2 else 1) for v in range(68))
            assert len(forward) == k
            for j in range(len(forward) + 1):
                counts[66 + j] += comb(len(forward), j)
coeffs = [counts[i] for i in range(66, 73)]
assert coeffs == [22, 32, 30, 40, 30, 12, 2]
assert counts[67] > counts[68] < counts[69]
print("n=68, arcs=82, alpha=(61,7), coefficients degrees 66..72:", coeffs)
