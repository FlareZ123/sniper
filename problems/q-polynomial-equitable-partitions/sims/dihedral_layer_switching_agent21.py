#!/usr/bin/env python3
"""Exhaustive sanity check for the dihedral layer-switching grid."""

from itertools import product


def mul(m, x, y):
    a, e = x
    b, f = y
    return ((a + (b if e == 0 else -b)) % m, (e + f) % 2)


def inv(m, x):
    a, e = x
    return ((-a) % m, 0) if e == 0 else (a, 1)


def tau(m, x):
    a, e = x
    return ((-a) % m, 1 - e)


def graph(m, connection):
    vertices = [(a, e) for e in range(2) for a in range(m)]
    adjacency = {x: set() for x in vertices}
    for x in vertices:
        for s in connection:
            y = mul(m, x, s)
            if y != x:
                adjacency[x].add(y)
    return vertices, adjacency


def equitable(vertices, adjacency, cells):
    cell_of = {v: i for i, cell in enumerate(cells) for v in cell}
    for cell in cells:
        signatures = {
            tuple(sum(1 for w in adjacency[v] if cell_of[w] == j)
                  for j in range(len(cells)))
            for v in cell
        }
        if len(signatures) != 1:
            return False
    return True


def inverse_closed_sets(m):
    vertices = [(a, e) for e in range(2) for a in range(m)]
    unseen = set(vertices) - {(0, 0)}
    pairs = []
    while unseen:
        x = min(unseen)
        orbit = tuple(sorted({x, inv(m, x)}))
        pairs.append(orbit)
        unseen.difference_update(orbit)
    for bits in product((0, 1), repeat=len(pairs)):
        yield {x for bit, pair in zip(bits, pairs) if bit for x in pair}


def check_order(m):
    checked = 0
    for connection in inverse_closed_sets(m):
        vertices, adjacency = graph(m, connection)
        layers = [
            {(a, 0) for a in range(m)},
            {(a, 1) for a in range(m)},
        ]
        unseen = set(vertices)
        orbits = []
        while unseen:
            x = min(unseen)
            y = tau(m, x)
            assert y != x
            assert y in unseen
            assert tau(m, y) == x
            orbits.append({x, y})
            unseen.remove(x)
            unseen.remove(y)
        for x in vertices:
            for y in adjacency[x]:
                assert tau(m, y) in adjacency[tau(m, x)]
        assert equitable(vertices, adjacency, layers)
        assert equitable(vertices, adjacency, orbits)
        for cell in orbits:
            assert len(cell & layers[0]) == 1
            assert len(cell & layers[1]) == 1
        checked += 1
    return checked


if __name__ == "__main__":
    for m in range(2, 9):
        print(m, check_order(m))
