#!/usr/bin/env python3
"""Exact replay of two minimal A4 Cayley fair-traversal certificates."""
from collections import Counter
from itertools import permutations

def compose(p, q):
    return tuple(p[q[i]] for i in range(4))

def inverse(p):
    out = [0] * 4
    for i, j in enumerate(p):
        out[j] = i
    return tuple(out)

def even(p):
    return sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4)) % 2 == 0

G = [p for p in permutations(range(4)) if even(p)]
assert len(G) == 12 and len(set(G)) == 12
index = {g: i for i, g in enumerate(G)}
assert all(compose(g, h) in index for g in G for h in G)
assert all(compose(compose(g, h), k) == compose(g, compose(h, k))
           for g in G for h in G for k in G)
identity = (0, 1, 2, 3)
assert G[0] == identity

a = (1, 0, 3, 2)
b = (1, 2, 0, 3)
binv = inverse(b)
c = (0, 2, 3, 1)
cinv = inverse(c)
assert index[a] == 3 and index[b] == 4 and index[binv] == 6
assert index[c] == 1 and index[cinv] == 2
assert compose(a, a) == identity
assert compose(b, binv) == compose(binv, b) == identity
assert compose(c, cinv) == compose(cinv, c) == identity

def verify_graph(generators, base_paths, expected_orbits, multiplicity):
    orbit_edges = []
    for gen_pair in generators:
        orbit = set()
        for g in G:
            for s in gen_pair:
                orbit.add(tuple(sorted((index[g], index[compose(g, s)]))))
        orbit_edges.append(orbit)
    assert tuple(len(x) for x in orbit_edges) == expected_orbits
    assert all(not (orbit_edges[i] & orbit_edges[j])
               for i in range(len(orbit_edges)) for j in range(i))
    edges = set().union(*orbit_edges)
    counts = Counter()
    for path in base_paths:
        vertices = [G[i] for i in path]
        assert len(vertices) == 12 and len(set(vertices)) == 12
        for x, y in zip(vertices, vertices[1:]):
            step = compose(inverse(x), y)
            assert any(step in gen_pair for gen_pair in generators)
    for g in G:
        for path in base_paths:
            translated = [compose(g, G[i]) for i in path]
            assert len(set(translated)) == 12
            for x, y in zip(translated, translated[1:]):
                edge = tuple(sorted((index[x], index[y])))
                assert edge in edges
                counts[edge] += 1
    assert len(edges) == sum(expected_orbits)
    assert set(counts) == edges
    assert set(counts.values()) == {multiplicity}
    return len(edges)

P = [0, 4, 6, 1, 8, 9, 2, 3, 10, 5, 11, 7]
R = [0, 3, 2, 9, 8, 1, 6, 4, 7, 11, 5, 10]
assert verify_graph(((a,), (b, binv)), [P, P, R], (6, 12), 22) == 18

Q = [0, 1, 2, 10, 9, 11, 5, 3, 4, 6, 8, 7]
T = [0, 4, 6, 8, 1, 9, 10, 2, 3, 5, 11, 7]
assert verify_graph(((b, binv), (c, cinv)), [Q, T], (12, 12), 11) == 24

print("PASS: minimal A4 Cayley type (involution + 3-cycle pair): 12 vertices, 18 edges, 36 paths, multiplicity 22.")
print("PASS: minimal A4 Cayley type (two 3-cycle pairs): 12 vertices, 24 edges, 24 paths, multiplicity 11.")
