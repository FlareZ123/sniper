#!/usr/bin/env python3
"""Exact finite regression for the pinched-prefix territory lemma.
Analytic proof is in pinched-prefix-territories-agent30.md; tests are not
an enumeration of all pinched beads or a substitute for that proof.
"""
from itertools import product, combinations


def cut(edges, color):
    return sum(color[u] != color[v] for u, v in edges)


def connected(vertices, edges):
    if not vertices:
        return False
    seen = {next(iter(vertices))}
    while True:
        more = seen | {v for u, v in edges if u in seen and v in vertices} | {
            u for u, v in edges if v in seen and u in vertices}
        if more == seen:
            return seen == vertices
        seen = more


def star(gate_port, lengths, multiplicities):
    # Port names 0,1,2: p,c,d. Gate may be c or d, or a new vertex.
    gate = gate_port if gate_port is not None else 3
    next_vertex = 4
    territories = []
    edges = []
    for i, length, multiplicity in zip(range(3), lengths, multiplicities):
        if i == gate:
            territories.append({i})
            continue
        branch = [i] + list(range(next_vertex, next_vertex + length - 1))
        next_vertex += length - 1
        territories.append(set(branch))
        edges.extend(zip(branch, branch[1:]))
        # Put exits at both ends (repeated endpoint allowed).
        edges.extend((branch[j % length], gate) for j in range(multiplicity))
    return gate, territories, edges


def test_cut_and_rounding(territories, edges):
    vertices = set.union(*territories) | {v for e in edges for v in e}
    color_checks = rounding_checks = 0
    for colors in product((0, 1), repeat=len(vertices)):
        col = dict(zip(sorted(vertices), colors))
        c = cut(edges, col)
        pure = [{col[v] for v in t} for t in territories]
        if any(pure[i] == {0} and pure[j] == {1}
               for i in range(3) for j in range(3)):
            assert c >= 2 and c + (col[1] != col[2]) >= 3
        color_checks += 1
        # Exterior port p ends in A. The other two attach to a connected
        # part of B-W, so mixed endpoint colors imply at least one crossing
        # in that part. This is a lower bound sufficient for the proof.
        for exterior in product((0, 1), repeat=3):
            old = c + sum(col[i] != exterior[i] for i in range(3))
            neighbor = exterior[1] != exterior[2]
            if old + neighbor > 2:
                continue
            for touching in [None] + [i for i in range(3) if len(pure[i]) == 1]:
                if touching is not None:
                    color = col[touching]
                    assert all(p != {1-color} for p in pure)
                elif len(set(col.values())) == 1:
                    color = col[0]
                else:
                    color = int(sum(exterior) >= 2)
                assert sum(color != v for v in exterior) <= old
                rounding_checks += 1
    return color_checks, rounding_checks


def test_projection(gate_port):
    gate, territories, old = star(gate_port, (2, 2, 2), (3, 2, 2))
    # Add a portless appendage and a triangle on exterior vertices, allowing
    # an egg to connect its root branches via either the gate or exterior.
    vertices = set.union(*territories) | {v for e in old for v in e}
    extra = max(vertices) + 1
    old = old + [(gate, extra), (gate, extra)]
    outside = set(range(extra+1, extra+4))
    ext = sorted(outside)
    outer = list(combinations(ext, 2)) + list(zip(range(3), ext))
    old += outer
    new = [(u, v) for u, v in old if extra not in (u, v)]
    all_vertices = sorted(vertices | {extra} | outside)
    count = 0
    for mask in range(1, 1 << len(all_vertices)):
        egg = {v for i, v in enumerate(all_vertices) if mask >> i & 1}
        if not egg & outside or not connected(egg, old):
            continue
        projection = egg & outside
        for i in range(3):
            if i in egg:
                projection |= territories[i]
        if gate in egg:
            projection.add(gate)
        assert connected(projection, new)
        for v in projection:
            preimage = (v if v in outside or v == gate else
                        next(i for i,t in enumerate(territories) if v in t))
            assert preimage in egg
        count += 1
    return count


def main():
    cut_checks = rounding_checks = projections = 0
    for gate_port in (None, 1, 2):
        for lengths in product((1, 2, 3), repeat=3):
            for m1, m2 in product((2, 3), repeat=2):
                _, territories, edges = star(gate_port, lengths, (3, m1, m2))
                a,b = test_cut_and_rounding(territories, edges)
                cut_checks += a
                rounding_checks += b
        projections += test_projection(gate_port)
    # One elementary triangle-territory instance with all cuts between
    # whole territories >=3 after adding the virtual right edge.
    territories = [{0,3}, {1,4}, {2,5}]
    edges = [(0,3),(1,4),(2,5),(3,4),(3,5),(4,5),
             (3,4),(3,5)]
    a,b = test_cut_and_rounding(territories, edges)
    cut_checks += a
    rounding_checks += b
    print(f"PASS: {cut_checks} exact cut colorings, {rounding_checks} rounding states, {projections} connected egg projections")


if __name__ == '__main__':
    main()
