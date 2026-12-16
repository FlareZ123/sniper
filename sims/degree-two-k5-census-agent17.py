#!/usr/bin/env python3
"""Exact census for d=(2,2,2,2,2) and the fixed K5 support."""
from itertools import combinations

N = 5
ARCS = [(u, v) for u in range(N) for v in range(N) if u != v]
ROW = [0] * N
COL = [0] * N
for j, (u, v) in enumerate(ARCS):
    ROW[u] |= 1 << j
    COL[v] |= 1 << j

directed = 0
reciprocal_hist = {}
for mask in range(1 << len(ARCS)):
    if all((mask & ROW[v]).bit_count() == 2 and
           (mask & COL[v]).bit_count() == 2 for v in range(N)):
        directed += 1
        reciprocal_pairs = sum(
            bool(mask & (1 << ARCS.index((u, v)))) and
            bool(mask & (1 << ARCS.index((v, u))))
            for u, v in combinations(range(N), 2)
        )
        reciprocal_hist[reciprocal_pairs] = reciprocal_hist.get(reciprocal_pairs, 0) + 1

EDGES = list(combinations(range(N), 2))
undirected = 0
orientations = factorizations = 0
for mask in range(1 << len(EDGES)):
    degree = [0] * N
    outdegree = [0] * N
    indegree = [0] * N
    reddegree = [0] * N
    for j, (u, v) in enumerate(EDGES):
        if (mask >> j) & 1:
            degree[u] += 1
            degree[v] += 1
            outdegree[u] += 1
            indegree[v] += 1
            reddegree[u] += 1
            reddegree[v] += 1
        else:
            outdegree[v] += 1
            indegree[u] += 1
    undirected += degree == [2] * N
    orientations += outdegree == [2] * N and indegree == [2] * N
    factorizations += reddegree == [2] * N

assert (directed, undirected) == (216, 12)
assert reciprocal_hist == {0: 24, 2: 120, 3: 60, 5: 12}
assert (orientations, factorizations) == (24, 12)
print(f"PASS: all 2^20 digraphs; D(2^5)={directed}; G(2^5)={undirected}; D/G^2=3/2")
print(f"reciprocal-pair histogram: {dict(sorted(reciprocal_hist.items()))}")
print(f"K5 fixed support: O={orientations}; C={factorizations}; O/C=2")
