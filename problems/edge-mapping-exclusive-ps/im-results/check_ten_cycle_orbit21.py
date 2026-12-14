#!/usr/bin/env python3
"""Exact independent checks of the finite tables in ten-cycle-orbit-propagation.md.

This verifies the tiny regular-tournament completions and index transfers. It
does not replace the analytic actual-host group/tag argument.
"""
from itertools import combinations, product
import json


def tournaments(n=5):
    pairs = list(combinations(range(n), 2))
    for bits in range(1 << len(pairs)):
        out = [set() for _ in range(n)]
        for k, (a, b) in enumerate(pairs):
            if bits >> k & 1:
                out[a].add(b)
            else:
                out[b].add(a)
        if all(len(x) == 2 for x in out):
            yield out


reg = list(tournaments())
assert len(reg) == 24

# Coherent P-orbit: every successor edge, then the actual-host ordinary-step
# no-common-outneighbor condition at each saturated successor.
coherent = [t for t in reg if all((i + 1) % 5 in t[i] for i in range(5))]
assert len(coherent) == 2
disjoint = [t for t in coherent
            if all(not (t[i] & t[(i + 1) % 5]) for i in range(5))]
assert len(disjoint) == 1
assert disjoint[0] == [{(i + 1) % 5, (i + 3) % 5} for i in range(5)]

# B_i labels Q,R,b,c,d are 0,1,2,3,4. These images come from the
# already fixed unordered p_i-p_j edges.
B = [t for t in reg if t[0] == {1, 2} and t[1] == {3, 4}]
assert len(B) == 2
B.sort(key=lambda t: 0 if 3 in t[2] else 1)
assert B[0] == [{1, 2}, {3, 4}, {1, 3}, {0, 4}, {0, 2}]
assert B[1] == [{1, 2}, {3, 4}, {1, 4}, {0, 2}, {0, 3}]

v = 0
P = [1 + i for i in range(5)]
A = [6 + i for i in range(5)]


def build_images(eps):
    """Build all p_i incident rows from the independent tournament list."""
    F = {}

    def put(x, y, image):
        key = tuple(sorted((x, y)))
        value = frozenset(image)
        assert len(value) == 2 and x not in value and y not in value
        if key in F:
            assert F[key] == value, (key, F[key], value)
        F[key] = value

    for i, p in enumerate(P):
        # A_i regular group, complete forced cycle table.
        put(p, v, [P[(i + 1) % 5], P[(i + 3) % 5]])
        put(p, A[i], [v, A[(i + 1) % 5]])
        put(p, A[(i + 1) % 5], [v, P[(i + 1) % 5]])
        put(p, P[(i + 1) % 5], [A[i], P[(i + 3) % 5]])
        put(p, P[(i + 3) % 5], [A[i], A[(i + 1) % 5]])
        labels = [P[(i + 4) % 5], P[(i + 2) % 5],
                  A[(i + 4) % 5], A[(i + 2) % 5], A[(i + 3) % 5]]
        for k, x in enumerate(labels):
            put(p, x, [labels[z] for z in B[eps[i]][k]])
    return F


all_regular_possible = []
index_cells = 0
for eps in product(range(2), repeat=5):
    F = build_images(eps)
    good = True
    for j in range(5):
        a = A[j]
        triple = {P[(j + k) % 5] for k in (1, 2, 3)}
        group = set(triple)
        for p in triple:
            group |= F[tuple(sorted((a, p)))]
        base = {v, P[(j - 1) % 5], P[j], A[(j + 1) % 5]}
        predicted = [
            {P[(j + 3) % 5], A[(j + (3 if eps[(j + 1) % 5] == 0 else 4)) % 5]},
            {P[(j + 1) % 5], A[(j + (1 if eps[(j + 2) % 5] == 0 else 4)) % 5]},
            {P[(j + 2) % 5], A[(j + (1 if eps[(j + 3) % 5] == 0 else 2)) % 5]},
        ]
        for k in range(1, 4):
            assert F[tuple(sorted((a, P[(j + k) % 5])))] == predicted[k - 1]
            index_cells += 1
        # A regular C_j must fit in five places and be disjoint from the
        # existing group of v (whose four fixed entries already suffice).
        local = len(group) <= 5 and not (group & base)
        assert local == all(eps[(j + k) % 5] == 1 for k in (1, 2, 3))
        good &= local
    if good:
        all_regular_possible.append(eps)
assert all_regular_possible == [(1, 1, 1, 1, 1)]

# The forced C_j completion: labels p_(j+1),p_(j+2),p_(j+3),
# a_(j+2),a_(j+4). The three p rows determine both a rows uniquely.
C = [t for t in reg if t[0] == {2, 4} and t[1] == {0, 4} and t[2] == {1, 3}]
assert len(C) == 1
assert C[0][4] == {2, 3}
assert C[0][3] == {0, 1}

for i, j in combinations(range(5), 2):
    assert ((j - i) % 5 in (1, 3)) != ((i - j) % 5 in (1, 3))

print(json.dumps({
    "regular_tournaments": len(reg),
    "coherent_five_orbits": len(coherent),
    "disjoint_ordinary_orbits": len(disjoint),
    "B_group_completions": len(B),
    "epsilon_vectors_checked": 32,
    "opposite_table_cells_checked": index_cells,
    "globally_regular_epsilon_vectors": all_regular_possible,
    "C_group_completions": len(C),
    "result": "PASS; finite tables only, actual-host argument is analytic"
}, indent=2))
