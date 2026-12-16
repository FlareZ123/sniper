"""Literal degree-211 attainer diagnostic, independent of minimum arithmetic.

The universal lower bound and connectivity against arbitrary smaller cuts
are proved in ../im-results/prime-valency-modules-agent40.md.  This file verifies the finite adjacency,
degrees, automorphism generators, orbit coverage, and the displayed cut.
"""

from collections import Counter, deque
from itertools import combinations
import json


PAIRS = list(combinations(range(13), 2))
PAIR_INDEX = {pair: i for i, pair in enumerate(PAIRS)}
A = len(PAIRS)
N = 4 * A


def adjacent(x, y):
    cx, ix = divmod(x, A)
    cy, iy = divmod(y, A)
    if cx // 2 != cy // 2:
        return True
    return cx == cy and not (set(PAIRS[ix]) & set(PAIRS[iy]))


NEIGHBORS = [set(y for y in range(N) if adjacent(x, y)) for x in range(N)]
EDGES = {(x, y) for x in range(N) for y in NEIGHBORS[x] if x < y}


def ground_generator(copy, permutation):
    result = list(range(N))
    for i, pair in enumerate(PAIRS):
        moved = tuple(sorted(permutation[v] for v in pair))
        result[copy * A + i] = copy * A + PAIR_INDEX[moved]
    return result


def copy_generator(permutation):
    return [permutation[c] * A + i for c in range(4) for i in range(A)]


GENERATORS = []
for copy in range(4):
    GENERATORS.append(ground_generator(copy, [(i + 1) % 13 for i in range(13)]))
    swap = list(range(13))
    swap[0], swap[1] = swap[1], swap[0]
    GENERATORS.append(ground_generator(copy, swap))
GENERATORS += [copy_generator([1, 0, 2, 3]),
               copy_generator([0, 1, 3, 2]),
               copy_generator([2, 3, 0, 1])]


def orbit(seed, action):
    seen = {seed}
    queue = deque([seed])
    while queue:
        x = queue.popleft()
        for g in GENERATORS:
            y = action(g, x)
            if y not in seen:
                seen.add(y)
                queue.append(y)
    return seen


def components(vertices):
    remaining = set(vertices)
    answer = []
    while remaining:
        root = remaining.pop()
        block = {root}
        queue = deque([root])
        while queue:
            x = queue.popleft()
            unseen = NEIGHBORS[x] & remaining
            remaining.difference_update(unseen)
            block.update(unseen)
            queue.extend(unseen)
        answer.append(len(block))
    return sorted(answer)


assert A == 78 and N == 312
assert all(len(row) == 211 for row in NEIGHBORS)
assert components(range(N)) == [N]
for g in GENERATORS:
    assert sorted(g) == list(range(N))
    assert all(tuple(sorted((g[x], g[y]))) in EDGES for x, y in EDGES)

vertex_orbit = orbit(0, lambda g, x: g[x])
internal = {(x, y) for x, y in EDGES if x // A == y // A}
external = EDGES - internal
internal_orbit = orbit(min(internal), lambda g, e: tuple(sorted((g[e[0]], g[e[1]]))))
external_orbit = orbit(min(external), lambda g, e: tuple(sorted((g[e[0]], g[e[1]]))))
assert vertex_orbit == set(range(N))
assert internal_orbit == internal
assert external_orbit == external
internal_common = Counter(len(NEIGHBORS[x] & NEIGHBORS[y]) for x, y in internal)
external_common = Counter(len(NEIGHBORS[x] & NEIGHBORS[y]) for x, y in external)
assert internal_common == {192: 8580}
assert external_common == {110: 24336}
assert components(range(2 * A, N)) == [A, A]

print(json.dumps(dict(vertices=N, degree=211, edges=len(EDGES),
                     verified_automorphism_generators=len(GENERATORS),
                     vertex_orbit_size=len(vertex_orbit),
                     internal_edge_orbit_size=len(internal_orbit),
                     external_edge_orbit_size=len(external_orbit),
                     internal_common_neighbor_counts=dict(internal_common),
                     external_common_neighbor_counts=dict(external_common),
                     displayed_cut_size=2 * A,
                     components_after_displayed_cut=[A, A],
                     scope='Literal finite witness; arbitrary-cut lower proof is analytic'),
                 indent=2))
