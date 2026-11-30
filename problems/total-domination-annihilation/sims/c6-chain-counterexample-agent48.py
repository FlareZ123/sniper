#!/usr/bin/env python3
"""Exact certificate correcting the k=3 C6-chain sharpness example."""
from itertools import combinations

# Three cycles: C1 and C2 share v0; C2 and C3 share adjacent v0,v1.
cycles = [
    ["v0", "a1", "b1", "c1", "d1", "e1"],
    ["v0", "v1", "b2", "c2", "d2", "e2"],
    ["v1", "a3", "b3", "c3", "d3", "e3"],
]
vertices = sorted({v for cycle in cycles for v in cycle})
edges = set()
for cycle in cycles:
    for i, u in enumerate(cycle):
        v = cycle[(i + 1) % 6]
        edges.add(tuple(sorted((u, v))))
adj = {v: set() for v in vertices}
for u, v in edges:
    adj[u].add(v)
    adj[v].add(u)

D = {"v0", "c1", "d1", "v1", "b2", "c2", "b3", "c3"}
assert all(adj[v] & D for v in vertices)
assert len(vertices) == 16 and len(edges) == 18
assert sorted(len(adj[v]) for v in vertices) == [2] * 14 + [4] * 2

for size in range(1, 8):
    for chosen in combinations(vertices, size):
        S = set(chosen)
        if all(adj[v] & S for v in vertices):
            raise AssertionError(("unexpected smaller total dominating set", S))

# Nine degree-two vertices already have degree sum 18=m; a tenth adds degree 4.
assert 9 * 2 == len(edges) and 9 * 2 + 4 > len(edges)
print("PASS: n=16, m=18, a=9, gamma_t=8; explicit 8-set and no set of size <=7.")
