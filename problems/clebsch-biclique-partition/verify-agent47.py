#!/usr/bin/env python3
"""Exact verification of bp(Clebsch)=11.

Uses the Cayley-graph character basis for the spectrum and an explicit
11-star edge partition. Standard library only; no floating-point eigenvalues.
"""
from collections import Counter
from itertools import product

V = [x for x in product((0, 1), repeat=5) if sum(x) % 2 == 0]


def distance(x, y):
    return sum(a != b for a, b in zip(x, y))


E = {
    (x, y)
    for x in V for y in V
    if x < y and distance(x, y) == 4
}
assert len(V) == 16
assert len(E) == 40
assert all(sum(v in edge for edge in E) == 5 for v in V)

# Five weight-four words are pairwise at distance two, hence independent.
S = {x for x in V if sum(x) == 4}
C = sorted(set(V) - S)
assert len(S) == 5 and len(C) == 11
assert all(distance(x, y) != 4 for i, x in enumerate(sorted(S))
           for y in sorted(S)[i + 1:])

# Assign every edge to its lexicographically first endpoint in the vertex cover.
stars = {c: [] for c in C}
for edge in sorted(E):
    centers = [v for v in edge if v in stars]
    assert centers
    center = min(centers)
    leaf = edge[1] if edge[0] == center else edge[0]
    stars[center].append(leaf)

partition = {
    tuple(sorted((center, leaf)))
    for center, leaves in stars.items()
    for leaf in leaves
}
assert partition == E
assert len(partition) == 40
assert all(stars[c] for c in C)  # all 11 stars are nonempty
assert all(len(set(leaves)) == len(leaves) for leaves in stars.values())

# The dual of the even-weight subgroup is F2^5/<11111>; choose
# representatives of weights 0, 1, and 2.
dual = [s for s in product((0, 1), repeat=5) if sum(s) <= 2]
assert len(dual) == 16


def dot2(s, x):
    return sum(a * b for a, b in zip(s, x)) % 2


characters = [
    [(-1) ** dot2(s, x) for x in V]
    for s in dual
]

# Orthogonality proves that these 16 characters form a basis.
for i in range(16):
    for j in range(16):
        inner = sum(characters[i][k] * characters[j][k] for k in range(16))
        assert inner == (16 if i == j else 0)

# Verify A chi_s = lambda_s chi_s exactly, with
# lambda_s=(-1)^|s|(5-2|s|).
spectrum = []
for s, chi in zip(dual, characters):
    weight = sum(s)
    eigenvalue = (-1) ** weight * (5 - 2 * weight)
    for x, value in zip(V, chi):
        image = sum(
            chi[V.index(y)]
            for y in V if distance(x, y) == 4
        )
        assert image == eigenvalue * value
    spectrum.append(eigenvalue)

assert Counter(spectrum) == Counter({5: 1, -3: 5, 1: 10})
positive_inertia = sum(value > 0 for value in spectrum)
assert positive_inertia == 11

print("Clebsch graph: 16 vertices, 40 edges, degree 5")
print("Exact spectrum: 5^1, 1^10, (-3)^5; positive inertia = 11")
print("Independent set / vertex cover sizes: 5 / 11")
print("Explicit edge-disjoint star partition: 11 stars, 40 edges")
print("Therefore the biclique partition number is exactly 11.")
