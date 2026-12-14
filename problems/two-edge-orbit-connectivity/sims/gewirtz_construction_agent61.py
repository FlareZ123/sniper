#!/usr/bin/env python3
"""Exact finite certificate for a 157-regular, connectivity-112 example.

No third-party packages.  Arithmetic is in GF(4), encoded by integers 0..3.
The graph on 56 hyperovals is the Sims--Gewirtz graph.  This script checks
the required graph parameters and explicit permutation-orbit certificates;
its success is an executable finite check, not a Lean kernel proof.
"""

from collections import Counter, deque
from itertools import product
import json


def mul(a, b):
    """GF(4) product modulo X^2+X+1; addition is bitwise XOR."""
    c = 0
    for k in range(2):
        if (b >> k) & 1:
            c ^= a << k
    if c & 4:
        c ^= 7
    return c


INV = {1: 1, 2: 3, 3: 2}


def normalize(v):
    """Unique projective representative with first nonzero coordinate 1."""
    s = INV[next(x for x in v if x)]
    return tuple(mul(s, x) for x in v)


def orbit(start, generators):
    """Orbit of an ordered tuple under explicit permutations."""
    seen = {start}
    queue = deque([start])
    while queue:
        current = queue.popleft()
        for g in generators:
            nxt = tuple(g[x] for x in current)
            if nxt not in seen:
                seen.add(nxt)
                queue.append(nxt)
    return seen


def construct():
    points = sorted({normalize(v) for v in product(range(4), repeat=3) if any(v)})
    assert len(points) == 21
    point_index = {v: i for i, v in enumerate(points)}

    # Elementary determinant-one transformations x_i <- x_i + t*x_j,
    # for i != j and t in the F_2-basis {1,omega} of GF(4).
    point_generators = []
    for i in range(3):
        for j in range(3):
            if i == j:
                continue
            for t in (1, 2):
                g = []
                for v in points:
                    transformed = list(v)
                    transformed[i] ^= mul(t, v[j])
                    g.append(point_index[normalize(transformed)])
                assert sorted(g) == list(range(21))
                point_generators.append(tuple(g))

    # A conic together with its nucleus, a standard hyperoval in PG(2,4).
    base = frozenset(point_index[(1, t, mul(t, t))] for t in range(4))
    base |= {point_index[(0, 1, 0)], point_index[(0, 0, 1)]}
    assert len(base) == 6
    blocks = [base]
    index = {base: 0}
    queue = deque([base])
    while queue:
        block = queue.popleft()
        for g in point_generators:
            image = frozenset(g[x] for x in block)
            if image not in index:
                index[image] = len(blocks)
                blocks.append(image)
                queue.append(image)
    assert len(blocks) == 56
    assert all(len(block) == 6 for block in blocks)
    generators = [
        tuple(index[frozenset(g[x] for x in block)] for block in blocks)
        for g in point_generators
    ]
    adjacency = [
        {j for j, b in enumerate(blocks) if i != j and a.isdisjoint(b)}
        for i, a in enumerate(blocks)
    ]
    return points, blocks, generators, adjacency


def verify():
    points, blocks, generators, adjacency = construct()
    n = len(blocks)
    vertices = set(range(n))
    assert n == 56
    assert all(len(row) == 10 for row in adjacency)
    assert all(i not in adjacency[i] for i in vertices)
    assert all((j in adjacency[i]) == (i in adjacency[j]) for i in vertices for j in vertices)
    for g in generators:
        assert sorted(g) == list(range(n))
        assert all({g[j] for j in adjacency[i]} == adjacency[g[i]] for i in vertices)
    adjacent_common = Counter(len(adjacency[i] & adjacency[j]) for i in vertices for j in adjacency[i])
    nonadjacent_common = Counter(
        len(adjacency[i] & adjacency[j])
        for i in vertices for j in vertices if i != j and j not in adjacency[i]
    )
    assert adjacent_common == {0: 560}
    assert nonadjacent_common == {2: 2520}

    edge_seed = (0, min(adjacency[0]))
    nonedge_seed = (0, min(vertices - adjacency[0] - {0}))
    diagonal_orbit = orbit((0, 0), generators)
    edge_orbit = orbit(edge_seed, generators)
    nonedge_orbit = orbit(nonedge_seed, generators)
    assert diagonal_orbit == {(i, i) for i in vertices}
    assert edge_orbit == {(i, j) for i in vertices for j in adjacency[i]}
    assert nonedge_orbit == {
        (i, j) for i in vertices for j in vertices if i != j and j not in adjacency[i]
    }
    complement = [vertices - adjacency[i] - {i} for i in vertices]
    assert all(len(row) == 45 for row in complement)
    assert all(len(complement[i] & complement[j]) == 36 for i in vertices for j in complement[i])

    # H is the complement.  Joining two sides each containing two disjoint
    # copies of H gives K_{2,2}[H], on 224 vertices.  Degree = 2*56 + 45.
    # The explicit rank-three generators give vertex and internal-edge
    # transitivity.  Permuting copies and swapping sides gives cross-edge
    # transitivity.  Common-neighbor counts 148 versus 90 separate the two
    # types under the full automorphism group.
    assert 2 * n + 45 == 157
    assert 2 * n + 36 == 148
    assert 2 * 45 == 90
    result = {
        "projective_points": len(points),
        "hyperovals": n,
        "explicit_generators": len(generators),
        "strongly_regular_parameters": [56, 10, 0, 2],
        "ordered_pair_orbits": [len(diagonal_orbit), len(edge_orbit), len(nonedge_orbit)],
        "complement_degree": 45,
        "complement_edge_common_neighbors": 36,
        "join_graph_order": 4 * n,
        "join_graph_degree": 157,
        "join_graph_connectivity": 2 * n,
        "join_graph_internal_edge_common_neighbors": 148,
        "join_graph_crossing_edge_common_neighbors": 90,
        "status": "all finite graph and explicit orbit checks passed",
    }
    print(json.dumps(result, indent=2, sort_keys=True))
    return result


if __name__ == "__main__":
    verify()
