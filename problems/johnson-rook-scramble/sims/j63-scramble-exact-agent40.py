#!/usr/bin/env python3
"""Exact finite checks for Agent 40's sn(J(6,3))=16 manuscript.

No third-party packages are required. Vertices are 3-subsets of range(6).
The mathematical proof is in ../im-results/j63-scramble-exact-agent40.md.
"""
from itertools import combinations

N = 20
VERTICES = list(combinations(range(6), 3))
INDEX = {v: i for i, v in enumerate(VERTICES)}
ADJ = [0] * N

for i, a in enumerate(VERTICES):
    for j, b in enumerate(VERTICES):
        if i != j and len(set(a) & set(b)) == 2:
            ADJ[i] |= 1 << j

assert len(VERTICES) == 20
assert all(mask.bit_count() == 9 for mask in ADJ)
assert sum(mask.bit_count() for mask in ADJ) // 2 == 90

def edge_boundary(mask):
    return sum((ADJ[i] & ~mask).bit_count()
               for i in range(N) if (mask >> i) & 1)

# Exhaust all U with 2 <= |U| <= 10; complements cover sizes 10..18.
minimum_by_size = {}
for size in range(2, 11):
    best = N * 9
    for chosen in combinations(range(N), size):
        mask = sum(1 << i for i in chosen)
        best = min(best, edge_boundary(mask))
    minimum_by_size[size] = best

assert minimum_by_size == {
    2: 16, 3: 21, 4: 24, 5: 29, 6: 30,
    7: 33, 8: 34, 9: 33, 10: 30,
}

# Independent 4-family: pairwise intersections have size at most one.
independent = [
    (0, 2, 4), (0, 3, 5), (1, 2, 5), (1, 3, 4)
]
assert all(len(set(a) & set(b)) <= 1
           for a, b in combinations(independent, 2))

# Six-vertex upper-bound witness: induced graph is exactly 3K2.
witness = [
    (0, 1, 2), (0, 3, 5), (0, 4, 5),
    (1, 2, 5), (1, 3, 4), (2, 3, 4)
]
witness_ids = [INDEX[x] for x in witness]
witness_mask = sum(1 << i for i in witness_ids)
induced_edges = []
for i in witness_ids:
    for j in witness_ids:
        if i < j and ((ADJ[i] >> j) & 1):
            induced_edges.append((VERTICES[i], VERTICES[j]))
assert len(induced_edges) == 3
assert all(sum((ADJ[i] >> j) & 1 for j in witness_ids) == 1
           for i in witness_ids)
assert len(witness) == 6 and witness_mask.bit_count() == 6

print("PASS: J(6,3) has 20 vertices, degree 9, and 90 edges")
print("PASS: exact minimum edge cuts by |U|=2..10:",
      minimum_by_size)
print("PASS: independent 4-family attains alpha(J(6,3))=4")
print("PASS: six-vertex witness induces exactly 3K2")
print("Theorem supported: sn(J(6,3)) = 16")
