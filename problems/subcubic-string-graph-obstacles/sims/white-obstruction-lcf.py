#!/usr/bin/env python3
"""Exact GF(2) test of White's full remote-edge-pair obstruction for G(m,s).

A nonzero residual proves non-stringness by White's obstruction theorem.
A zero residual is inconclusive; it does not prove stringness.
No third-party packages are required.
"""
from itertools import combinations


def make_graph(m, s):
    edges = []
    for i in range(m):
        edges.extend([
            (("e", i), ("o", i)),
            (("o", i), ("e", (i + 1) % m)),
            (("e", i), ("o", (i + s) % m)),
        ])
    return edges


def full_white_obstruction(m, s):
    edges = make_graph(m, s)
    adjacency = {frozenset(edge) for edge in edges}

    def remote(edge1, edge2):
        return (
            len(set(edge1 + edge2)) == 4
            and not any(
                frozenset((u, v)) in adjacency
                for u in edge1
                for v in edge2
            )
        )

    remote_pairs = [
        (i, j)
        for i, j in combinations(range(len(edges)), 2)
        if remote(edges[i], edges[j])
    ]
    coordinate = {pair: k for k, pair in enumerate(remote_pairs)}
    width = len(remote_pairs)

    position = {
        **{("e", i): 2 * i for i in range(m)},
        **{("o", i): 2 * i + 1 for i in range(m)},
    }

    def cross(edge1, edge2):
        a, b = sorted(position[v] for v in edge1)
        c, d = sorted(position[v] for v in edge2)
        return a < c < b < d or c < a < d < b

    crossing_vector = 0
    for k, (i, j) in enumerate(remote_pairs):
        if cross(edges[i], edges[j]):
            crossing_vector |= 1 << k

    # Finger-move vectors, represented as bitsets over remote unordered pairs.
    basis = {}
    for edge_index, edge in enumerate(edges):
        for vertex in position:
            if vertex in edge:
                continue
            vector = 0
            for partner_index, partner in enumerate(edges):
                if vertex not in partner:
                    continue
                key = tuple(sorted((edge_index, partner_index)))
                k = coordinate.get(key)
                if k is not None:
                    vector ^= 1 << k
            while vector:
                pivot = vector.bit_length() - 1
                if pivot in basis:
                    vector ^= basis[pivot]
                else:
                    basis[pivot] = vector
                    break

    residual = crossing_vector
    while residual:
        pivot = residual.bit_length() - 1
        if pivot not in basis:
            break
        residual ^= basis[pivot]

    return {
        "m": m,
        "s": s,
        "remote_pair_count": width,
        "finger_move_rank": len(basis),
        "obstruction_nonzero": bool(residual),
        "residual_weight": residual.bit_count(),
    }


def main():
    for s in range(2, 11):
        results = [
            full_white_obstruction(m, s)
            for m in range(2 * s + 3, min(5 * s + 5, 38))
        ]
        print(
            f"s={s}: "
            + ", ".join(
                f"m={r['m']}:{'NONZERO' if r['obstruction_nonzero'] else 'zero'}"
                for r in results
            )
        )


if __name__ == "__main__":
    main()
