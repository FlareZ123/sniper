#!/usr/bin/env python3
"""Exact finite check of the explicit f(61)<=52 construction.

This verifies the graph construction and the structural inputs to its join
connectivity proof. It does not formalize the lower-bound arguments or claim
an exhaustive search for vertex cuts.
"""

import itertools
import json


def canonical(v):
    first = next(x for x in v if x)
    inv = 1 if first == 1 else 2
    return tuple((inv * x) % 3 for x in v)


vectors = sorted({
    canonical(v)
    for v in itertools.product(range(3), repeat=3)
    if any(v)
})
assert len(vectors) == 13


def dot(u, v):
    return sum(x * y for x, y in zip(u, v)) % 3


# The 13 canonical vectors represent both points and normal forms of lines.
H = [set() for _ in range(26)]
for i, point in enumerate(vectors):
    for j, line_normal in enumerate(vectors):
        if dot(point, line_normal) != 0:
            H[i].add(13 + j)
            H[13 + j].add(i)
assert {len(nbrs) for nbrs in H} == {9}
assert sum(map(len, H)) // 2 == 117


def components(adj, vertices):
    unseen = set(vertices)
    sizes = []
    while unseen:
        todo = [unseen.pop()]
        size = 0
        while todo:
            vertex = todo.pop()
            size += 1
            nxt = adj[vertex] & unseen
            unseen.difference_update(nxt)
            todo.extend(nxt)
        sizes.append(size)
    return sorted(sizes)


assert components(H, range(26)) == [26]
assert min(len(H[i] & H[j]) for i in range(13) for j in range(i)) == 6

# Fiber indices 0,1 form the left side, and 2,3 form the right side.
X = [set() for _ in range(104)]
internal = []
cross = []
for fiber in range(4):
    for u in range(26):
        for v in H[u]:
            X[26 * fiber + u].add(26 * fiber + v)
            if u < v:
                internal.append((26 * fiber + u, 26 * fiber + v))
for u in range(52):
    for v in range(52, 104):
        X[u].add(v)
        X[v].add(u)
        cross.append((u, v))

assert {len(nbrs) for nbrs in X} == {61}
assert all(u not in nbrs for u, nbrs in enumerate(X))
assert all(u in X[v] for u, nbrs in enumerate(X) for v in nbrs)
assert len(internal) == 468
assert len(cross) == 2704
assert sum(map(len, X)) // 2 == 3172
assert {len(X[u] & X[v]) for u, v in internal} == {52}
assert {len(X[u] & X[v]) for u, v in cross} == {18}
assert components(X, range(104)) == [104]
assert components(X, range(52)) == [26, 26]
assert components(X, range(52, 104)) == [26, 26]
assert all(set(range(52, 104)) <= X[u] for u in range(52))
assert all(set(range(52)) <= X[v] for v in range(52, 104))

print(json.dumps({
    "status": "PASS",
    "field": "F_3",
    "projective_points": 13,
    "projective_lines": 13,
    "H_order": 26,
    "H_degree": 9,
    "H_edges": 117,
    "X_order": 104,
    "X_degree": 61,
    "X_edges": 3172,
    "internal_edges": 468,
    "cross_edges": 2704,
    "internal_common_neighbors": 52,
    "cross_common_neighbors": 18,
    "join_side_size": 52,
    "components_after_deleting_a_whole_side": [26, 26],
    "scope": "Exact construction and structural connectivity inputs; no lower-bound formalization."
}, indent=2))
