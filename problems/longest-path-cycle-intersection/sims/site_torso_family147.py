#!/usr/bin/env python3
"""Exact affine path certificates excluding one unbounded eight-site family.

No numerical solver, external package, or finite parameter sweep is used.
Each weight is the pair (coefficient of q, constant), q any integer >= 0.
The graph-theoretic bridge is Theorem 5 in uniform_draft.md, not this script.
"""

from collections import Counter

RED = (0, 1, 2, 3, 4, 5, 6, 7)
BLUE = (0, 1, 2, 3, 5, 4, 7, 6)
F = (5, 6)


def edge(a, b):
    return tuple(sorted((a, b)))


def tour(word):
    return [edge(word[i], word[(i + 1) % len(word)]) for i in range(len(word))]


R, B = tour(RED), tour(BLUE)
MULT = Counter(R + B)
GROUPS = tuple(sorted(MULT))
EXPECTED = ((0, 1), (0, 6), (0, 7), (1, 2), (2, 3), (3, 4),
            (3, 5), (4, 5), (4, 7), (5, 6), (6, 7))
assert GROUPS == EXPECTED
BASE = (5, 2, 3, 1, 5, 3, 2, 1, 1, -1, 1)
WEIGHT = {e: (int(0 in e), b) for e, b in zip(GROUPS, BASE)}
C = (2, 18)
SINGLES = {e for e in GROUPS if MULT[e] == 1}
assert SINGLES == {(0, 6), (0, 7), (3, 4), (3, 5), (4, 7), F}


def add(*values):
    return tuple(sum(value[i] for value in values) for i in (0, 1))


def scale(n, value):
    return tuple(n * x for x in value)


def path(word, start, end, deleted=()):
    """Check literal simplicity and all surviving-track multiplicities."""
    vertices = tuple(int(ch) for ch in word)
    assert vertices and vertices[0] == start and vertices[-1] == end
    assert all(0 <= v < 8 for v in vertices)
    assert len(vertices) == len(set(vertices))
    removed = Counter(deleted)
    groups = tuple(edge(a, b) for a, b in zip(vertices, vertices[1:]))
    assert all(MULT[e] > removed[e] for e in groups)
    return add(*(WEIGHT[e] for e in groups))


assert add(*(WEIGHT[e] for e in R)) == C
assert add(*(WEIGHT[e] for e in B)) == C
assert WEIGHT[F] == (0, -1)
assert WEIGHT[(3, 5)] == (0, 2)
assert WEIGHT[(4, 7)] == (0, 1)

# Each entry uses e first, F second. Endpoint pairings are checked explicitly.
F_EXCLUSIONS = (
    ((0, 6), "0123476", "67012345"),
    ((0, 7), "0123476", "76012345"),
    ((3, 4), "32106745", "45321076"),
    ((3, 5), "32106745", "54321076"),
    ((4, 7), "4321076", "7012345"),
)
assert {e for e, _, _ in F_EXCLUSIONS} == SINGLES - {F}
for e, uw, vw in F_EXCLUSIONS:
    a, b = e
    u, v = int(uw[-1]), int(vw[-1])
    assert {(u, v)} <= {(F[0], F[1]), (F[1], F[0])}
    lhs = add(WEIGHT[e], WEIGHT[F],
              path(uw, a, u, (e, F)), path(vw, b, v, (e, F)))
    assert lhs == scale(2, C)

# Three occupied non-F singletons are incompatible with site 5.
SITE_SINGLE = (
    ((0, 6), "012345", "67012345"),
    ((0, 7), "012345", "76012345"),
    ((3, 4), "32106745", "4701235"),
)
assert {e for e, _, _ in SITE_SINGLE} == SINGLES - {F, (3, 5), (4, 7)}
for e, uw, vw in SITE_SINGLE:
    lhs = add(WEIGHT[e], path(uw, e[0], 5, (e,)),
              path(vw, e[1], 5, (e,)))
    assert lhs == scale(2, C)

# The only further site nodes are 6 and 7; both are forbidden by S2.
SITE_SITE = ((6, "54321076", (2, 19)),
             (7, "54321067", (2, 18)))
for v, word, expected in SITE_SITE:
    actual = path(word, 5, v)
    assert actual == expected
    assert actual[0] == C[0] and actual[1] >= C[1]

# Consequently F must be unoccupied by connectedness of G-S and the five
# F exclusions. Group 47 has capacity 0; group 35 has capacity exactly 1.
# Site 5 has at most the five site neighbors 0,...,4 and that one vertex.
upper_degree = 5 + (WEIGHT[(3, 5)][1] - 1)
assert upper_degree == 6 < 9

print("PASS: exact affine identities for 5 F-isolation, 3 site-single and "
      "2 site-site exclusions; all literal paths simple and available; "
      "site-5 compatibility degree <=6 for every integer q>=0.")
