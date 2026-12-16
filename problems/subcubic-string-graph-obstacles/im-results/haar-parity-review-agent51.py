#!/usr/bin/env python3
"""Finite diagnostics for the abelian Haar remote-pair parity construction.

This is deliberately not a proof: it checks small concrete finite abelian groups,
including odd and even orders, several admissible shift pairs, arbitrary cyclic
orders of the E_x,O_x vertex pairs, remote-pair symmetry, and Eulerian partner
incidence. The mathematical argument is in abelian-haar-parity-agent80.md.
"""
from itertools import product
import random


def run_case(moduli, b, c, seeds=range(20)):
    elems = list(product(*(range(m) for m in moduli)))
    zero = tuple(0 for _ in moduli)

    def add(x, y):
        return tuple((u + v) % m for u, v, m in zip(x, y, moduli))

    def neg(x):
        return tuple((-u) % m for u, m in zip(x, moduli))

    def sub(x, y):
        return add(x, neg(y))

    offsets = {zero, b, neg(b), c, neg(c), sub(b, c), sub(c, b)}
    assert len(offsets) == 7, "the seven-offset hypothesis must hold"

    shifts = {"A": zero, "B": b, "C": c}
    edges = []
    edge_id = {}
    for kind in "ABC":
        for x in elems:
            edge_id[kind, x] = len(edges)
            edges.append((kind, x, ("E", x), ("O", add(x, shifts[kind]))))

    def adjacent(v, w):
        if v == w:
            return True
        if v[0] == "E" and w[0] == "O":
            return sub(w[1], v[1]) in set(shifts.values())
        if w[0] == "E" and v[0] == "O":
            return sub(v[1], w[1]) in set(shifts.values())
        return False

    selected = set()

    def add_pair(e, f):
        assert e != f
        selected.add(tuple(sorted((e, f))))

    # Same-type selections: AA offsets +/- (b-c), BB offsets +/- c,
    # CC offsets +/- b. Store unordered pairs only once.
    same_delta = {"A": sub(b, c), "B": c, "C": b}
    for kind, delta in same_delta.items():
        for x in elems:
            add_pair(edge_id[kind, x], edge_id[kind, add(x, delta)])
            add_pair(edge_id[kind, x], edge_id[kind, sub(x, delta)])

    # All remote mixed pairs, using the canonical type order AB, AC, BC.
    for left, right in (("A", "B"), ("A", "C"), ("B", "C")):
        for x in elems:
            e = edges[edge_id[left, x]]
            for y in elems:
                f = edges[edge_id[right, y]]
                if not any(adjacent(v, w) for v in e[2:] for w in f[2:]):
                    add_pair(edge_id[left, x], edge_id[right, y])

    # Every selected pair is remote, and each edge's partner subgraph is Eulerian.
    for i, j in selected:
        e, f = edges[i], edges[j]
        assert not any(adjacent(v, w) for v in e[2:] for w in f[2:])
    for i in range(len(edges)):
        degree = {}
        for j, k in selected:
            if i == j:
                partner = edges[k]
            elif i == k:
                partner = edges[j]
            else:
                continue
            for v in partner[2:]:
                degree[v] = degree.get(v, 0) + 1
        assert all(d % 2 == 0 for d in degree.values()), (moduli, edges[i], degree)

    observed = set()
    for seed in seeds:
        order = elems[:]
        random.Random(seed).shuffle(order)
        rank = {x: i for i, x in enumerate(order)}

        def position(v):
            return 2 * rank[v[1]] + (v[0] == "O")

        def crosses(e, f):
            a, b0 = sorted((position(e[2]), position(e[3])))
            c0, d = sorted((position(f[2]), position(f[3])))
            return (a < c0 < b0) != (a < d < b0)

        parity = sum(crosses(edges[i], edges[j]) for i, j in selected) % 2
        assert parity == len(elems) % 2, (moduli, b, c, seed, parity)
        observed.add(parity)

    print({"moduli": moduli, "order": len(elems), "selected_pairs": len(selected),
           "crossing_parities": sorted(observed), "partner_even": True})


if __name__ == "__main__":
    run_case((7,), (1,), (3,))
    run_case((7,), (1,), (5,))
    run_case((3, 3), (1, 0), (0, 1))
    run_case((3, 3), (1, 0), (1, 1))
    run_case((8,), (1,), (3,))
    run_case((2, 7), (0, 1), (0, 3))
    run_case((7, 7), (1, 0), (0, 1), seeds=range(5))
