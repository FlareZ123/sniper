#!/usr/bin/env python3
"""Exact classification of prime simple graphs on five vertices and rooted orbits."""
from itertools import combinations, permutations

N = 5
EDGES = list(combinations(range(N), 2))
EDGE_INDEX = {edge: i for i, edge in enumerate(EDGES)}
PERMS = list(permutations(range(N)))


def adjacent(mask, u, v):
    if u == v:
        return 0
    return (mask >> EDGE_INDEX[tuple(sorted((u, v)))]) & 1


def is_prime(mask):
    """A graph is prime iff it has no module of size 2, 3, or 4."""
    for subset in range(1 << N):
        size = subset.bit_count()
        if not (1 < size < N):
            continue
        for outside in range(N):
            if (subset >> outside) & 1:
                continue
            values = {
                adjacent(mask, outside, inside)
                for inside in range(N)
                if (subset >> inside) & 1
            }
            if len(values) > 1:
                break
        else:
            return False
    return True


def permute(mask, perm):
    out = 0
    for i, (u, v) in enumerate(EDGES):
        if (mask >> i) & 1:
            out |= 1 << EDGE_INDEX[tuple(sorted((perm[u], perm[v])))]
    return out


def canonical(mask):
    return min(permute(mask, perm) for perm in PERMS)


def degree_sequence(mask):
    return tuple(sorted((sum(adjacent(mask, v, u) for u in range(N) if u != v)
                         for v in range(N)), reverse=True))


def vertex_orbits(mask):
    automorphisms = [p for p in PERMS if permute(mask, p) == mask]
    unseen = set(range(N))
    orbits = []
    while unseen:
        v = min(unseen)
        orbit = sorted({p[v] for p in automorphisms})
        orbits.append(orbit)
        unseen.difference_update(orbit)
    return orbits, automorphisms


def mask_of(edge_list):
    return sum(1 << EDGE_INDEX[tuple(sorted(edge))] for edge in edge_list)


p5 = mask_of([(0, 1), (1, 2), (2, 3), (3, 4)])
c5 = mask_of([(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)])
bull = mask_of([(0, 1), (1, 2), (2, 0), (0, 3), (1, 4)])
co_p5 = ((1 << len(EDGES)) - 1) ^ p5
standard = {canonical(mask) for mask in (p5, c5, bull, co_p5)}

prime_reps = sorted({canonical(mask) for mask in range(1 << len(EDGES))
                     if is_prime(mask)})
assert len(prime_reps) == 4, prime_reps
assert set(prime_reps) == standard, (prime_reps, standard)

expected = {
    (2, 2, 2, 1, 1): "P5",
    (3, 3, 2, 1, 1): "bull",
    (2, 2, 2, 2, 2): "C5",
    (3, 3, 2, 2, 2): "complement-P5",
}
assert len(expected) == 4
for mask in prime_reps:
    degrees = degree_sequence(mask)
    assert degrees in expected, degrees
    orbits, automorphisms = vertex_orbits(mask)
    edges = [edge for i, edge in enumerate(EDGES) if (mask >> i) & 1]
    print(expected[degrees], "edges=", edges, "degree=", degrees,
          "orbits=", orbits, "automorphisms=", len(automorphisms))

print("PASS: all 1024 labelled graphs classified; exactly four prime isomorphism types.")
