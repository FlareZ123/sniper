#!/usr/bin/env python3
"""Exact diagnostics for the quadratic clique construction, standard library only.

This program is supporting finite evidence.  The all-parameter theorem is proved
in ../im-results/cubic-clique-bound-agent77.md and does not depend on these instances.
"""

from __future__ import annotations

import argparse
import hashlib
import itertools
import json
import time


class Field:
    def __init__(self, q: int, modulus: int | None = None):
        self.q = q
        self.modulus = modulus
        if modulus is None:
            assert q >= 2 and all(q % d for d in range(2, int(q**0.5) + 1))
        else:
            assert q >= 4 and q & (q - 1) == 0
            assert modulus.bit_length() == q.bit_length()
        self.add_table = [[self.add(a, b) for b in range(q)] for a in range(q)]
        self.mul_table = [[self.mul(a, b) for b in range(q)] for a in range(q)]
        for a in range(1, q):
            assert sorted(self.mul_table[a]) == list(range(q))
        for a, b, c in itertools.product(range(q), repeat=3):
            assert self.mul(a, self.add(b, c)) == self.add(self.mul(a, b), self.mul(a, c))
            assert self.mul(a, self.mul(b, c)) == self.mul(self.mul(a, b), c)

    def add(self, a: int, b: int) -> int:
        return (a + b) % self.q if self.modulus is None else a ^ b

    def neg(self, a: int) -> int:
        return (-a) % self.q if self.modulus is None else a

    def mul(self, a: int, b: int) -> int:
        if self.modulus is None:
            return a * b % self.q
        result = 0
        while b:
            if b & 1:
                result ^= a
            b >>= 1
            a <<= 1
            if a & self.q:
                a ^= self.modulus
        return result


def build(k: int, f: Field):
    q, size = f.q, f.q**2
    assert 2 <= k <= q and q >= 2 * (k - 1)
    n = k * size
    vertices = [(i, a, b) for i in range(k) for a in range(q) for b in range(q)]
    adjacency = [0] * n
    clique_masks = [((1 << size) - 1) << (i * size) for i in range(k)]
    for v, (i, a, b) in enumerate(vertices):
        adjacency[v] = clique_masks[i] ^ (1 << v)
    for i, j in itertools.combinations(range(k), 2):
        for a, b, x in itertools.product(range(q), repeat=3):
            # t_i=i and t_j=j are distinct field elements.
            y = f.add(f.add(f.mul(a, x), f.mul(i, f.mul(x, x))),
                      f.add(f.mul(j, f.mul(a, a)), f.neg(b)))
            v, w = i * size + a * q + b, j * size + x * q + y
            adjacency[v] |= 1 << w
            adjacency[w] |= 1 << v
    return vertices, adjacency, clique_masks


def verify(k: int, f: Field, exhaustive_two_cops: bool = False):
    start = time.perf_counter()
    q, size = f.q, f.q**2
    vertices, adjacency, clique_masks = build(k, f)
    n, degree = len(vertices), size - 1 + (k - 1) * q
    assert all(a.bit_count() == degree for a in adjacency)
    assert all(not ((adjacency[v] >> v) & 1) for v in range(n))
    intersection_counts = [0, 0, 0]
    for j in range(k):
        outside = [v for v in range(n) if vertices[v][0] != j]
        masks = [(adjacency[v] >> (j * size)) & ((1 << size) - 1) for v in outside]
        assert all(m.bit_count() == q for m in masks)
        for u, v in itertools.combinations(range(len(outside)), 2):
            count = (masks[u] & masks[v]).bit_count()
            assert count <= 2
            if vertices[outside[u]][0] == vertices[outside[v]][0]:
                assert count <= 1
            intersection_counts[count] += 1
    nonedges = 0
    for v, w in itertools.combinations(range(n), 2):
        assert bool((adjacency[v] >> w) & 1) == bool((adjacency[w] >> v) & 1)
        if not ((adjacency[v] >> w) & 1):
            assert adjacency[v] & adjacency[w]
            nonedges += 1
    assert nonedges > 0
    transversal = [i * size + (i if f.modulus is not None or q == 2 else 1) for i in range(k)]
    assert all(not ((adjacency[v] >> w) & 1) for v, w in itertools.combinations(transversal, 2))
    safety = None
    if exhaustive_two_cops:
        assert k == 3
        closed = [adjacency[v] | (1 << v) for v in range(n)]
        all_vertices = (1 << n) - 1
        configurations = transitions = 0
        minimum_safe = n
        minimum_escape = n
        for c1, c2 in itertools.combinations_with_replacement(range(n), 2):
            safe = all_vertices ^ (closed[c1] | closed[c2])
            assert safe
            minimum_safe = min(minimum_safe, safe.bit_count())
            configurations += 1
            for v in range(n):
                if v == c1 or v == c2:
                    continue
                escape = closed[v] & safe
                assert escape
                minimum_escape = min(minimum_escape, escape.bit_count())
                transitions += 1
        safety = {
            "cop_position_multisets": configurations,
            "nonoccupied_robber_states": transitions,
            "minimum_safe_initial_vertices": minimum_safe,
            "minimum_safe_robber_moves_including_stay": minimum_escape,
        }
    edge_encoding = "\n".join(
        f"{v} {w}" for v, w in itertools.combinations(range(n), 2)
        if (adjacency[v] >> w) & 1
    ).encode() + b"\n"
    return {
        "k": k,
        "q": q,
        "binary_modulus": f.modulus,
        "vertices": n,
        "degree": degree,
        "edges": n * degree // 2,
        "diameter": 2,
        "outside_pair_intersections_0_1_2": intersection_counts,
        "independent_transversal": transversal,
        "edge_list_sha256": hashlib.sha256(edge_encoding).hexdigest(),
        "two_cop_safety": safety,
        "seconds": round(time.perf_counter() - start, 6),
        "status": "PASS",
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--large", action="store_true", help="include the 2304-vertex GF(16) example")
    args = parser.parse_args()
    specs = [(2, 2, None), (2, 3, None), (3, 4, 0b111), (3, 5, None),
             (4, 7, None), (5, 8, 0b1011), (6, 11, None)]
    if args.large:
        specs.append((9, 16, 0b10011))
    reports = [verify(k, Field(q, modulus), exhaustive_two_cops=(k == 3))
               for k, q, modulus in specs]
    print(json.dumps({"construction": "quadratic-clique-cop-agent77", "reports": reports}, indent=2))


if __name__ == "__main__":
    main()
