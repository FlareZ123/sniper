#!/usr/bin/env python3
"""Finite configuration checks for the J(8,3) scramble interval 43 <= sn <= 44."""
from itertools import combinations

V = list(combinations(range(8), 3))
IDX = {v: i for i, v in enumerate(V)}
N = len(V)
ADJ = [set() for _ in V]
for i, a in enumerate(V):
    for j, b in enumerate(V):
        if i != j and len(set(a) & set(b)) == 2:
            ADJ[i].add(j)

assert N == 56
assert all(len(row) == 15 for row in ADJ)

# The 12-vertex upper-bound witness: four components of order three.
F = [
    (0, 1, 7), (0, 4, 7), (1, 3, 7),
    (1, 2, 4), (1, 4, 5), (1, 4, 6),
    (2, 5, 6), (2, 5, 7), (5, 6, 7),
    (0, 2, 3), (0, 3, 5), (0, 3, 6),
]
assert len(set(F)) == 12
remaining = set(F)
components = []
while remaining:
    seed = remaining.pop()
    component = {seed}
    stack = [seed]
    while stack:
        a = stack.pop()
        for b in list(remaining):
            if len(set(a) & set(b)) == 2:
                remaining.remove(b)
                component.add(b)
                stack.append(b)
    components.append(component)
assert sorted(map(len, components)) == [3, 3, 3, 3]

# Every connected 3-vertex egg has at least two internal edges,
# hence boundary <= 3*15 - 2*2 = 41.
max_connected_triple_boundary = 0
for C in combinations(range(N), 3):
    chosen = set(C)
    seen = {C[0]}
    stack = [C[0]]
    while stack:
        i = stack.pop()
        for j in ADJ[i] & chosen - seen:
            seen.add(j)
            stack.append(j)
    if len(seen) == 3:
        internal_edges = sum(len(ADJ[i] & chosen) for i in C) // 2
        boundary = 3 * 15 - 2 * internal_edges
        max_connected_triple_boundary = max(max_connected_triple_boundary, boundary)
assert max_connected_triple_boundary == 41

# Auxiliary alpha_2(J(8,3))=10 witness: only three induced edges.
F2 = [
    (0, 1, 4), (0, 2, 6), (0, 5, 7), (1, 2, 4), (1, 3, 5),
    (1, 6, 7), (2, 3, 6), (2, 5, 7), (3, 4, 7), (4, 5, 6),
]
edges = [(a, b) for a, b in combinations(F2, 2) if len(set(a) & set(b)) == 2]
assert len(edges) == 3
assert all(sum(len(set(a) & set(b)) == 2 for b in F2 if b != a) <= 1 for a in F2)

print("PASS: J(8,3) has 56 vertices and degree 15")
print("PASS: upper-bound witness has four connected components of size three")
print("PASS: maximum boundary of a connected 3-vertex egg is 41")
print("PASS: alpha_2(J(8,3)) witness induces maximum degree one")
