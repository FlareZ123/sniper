#!/usr/bin/env python3
"""Exhaustive exact census for the all-two degree sequence on five vertices."""
from itertools import combinations

n = 5
edges = list(combinations(range(n), 2))
directed = undirected = 0

for mask in range(1 << len(edges)):
    outdegree = [0] * n
    indegree = [0] * n
    degree = [0] * n
    for bit, (u, v) in enumerate(edges):
        if (mask >> bit) & 1:
            outdegree[u] += 1
            indegree[v] += 1
        else:
            outdegree[v] += 1
            indegree[u] += 1
        if (mask >> bit) & 1:
            degree[u] += 1
            degree[v] += 1
    directed += outdegree == [2] * n and indegree == [2] * n
    undirected += degree == [2] * n

assert directed == 24
assert undirected == 12
print(f"D(2^5)={directed}; G(2^5)={undirected}; D/G^2={directed}/{undirected**2}=1/6")
print("K5 fixed support: O=24 balanced orientations, C=12 ordered 2-factorizations, O/C=2")
