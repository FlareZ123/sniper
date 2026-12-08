#!/usr/bin/env python3
"""Exact finite diagnostics for the bounded-complement saturation theorem.

Requires NetworkX and SymPy. The theorem itself is proved analytically in the
accompanying manuscript; this script checks the six-vertex obstruction and all
isomorphism classes on seven vertices with complement maximum degree at most 2.
"""
from itertools import combinations
from math import comb

import networkx as nx
from sympy import Matrix


def k_matchings(graph, k):
    edges = list(graph.edges())
    found = []

    def extend(start, chosen, used):
        if len(chosen) == k:
            found.append(tuple(chosen))
            return
        for i in range(start, len(edges)):
            u, v = edges[i]
            if u not in used and v not in used:
                extend(i + 1, chosen + [(u, v)], used | {u, v})

    extend(0, [], set())
    return found


def matching_polynomial_rank(graph, k):
    vertices = sorted(graph.nodes())
    monomials = list(combinations(vertices, k))
    column = {monomial: i for i, monomial in enumerate(monomials)}
    rows = []
    for matching in k_matchings(graph, k):
        row = [0] * len(monomials)
        terms = [((), 1)]
        for u, v in matching:
            terms = [
                (chosen + (u,), coefficient)
                for chosen, coefficient in terms
            ] + [
                (chosen + (v,), -coefficient)
                for chosen, coefficient in terms
            ]
        for chosen, coefficient in terms:
            row[column[tuple(sorted(chosen))]] += coefficient
        rows.append(row)
    return Matrix(rows).rank() if rows else 0


def target_dimension(n, k):
    # The complete-graph degree-k space is S^(n-k,k).
    return comb(n, k) - comb(n, k - 1)


def triangular_prism():
    graph = nx.Graph()
    graph.add_nodes_from(range(6))
    graph.add_edges_from([
        (0, 1), (1, 2), (2, 0),
        (3, 4), (4, 5), (5, 3),
        (0, 3), (1, 4), (2, 5),
    ])
    return graph


def main():
    prism = triangular_prism()
    complement = nx.complement(prism)
    assert nx.is_isomorphic(complement, nx.cycle_graph(6))
    assert max(dict(complement.degree()).values()) == 2
    actual = matching_polynomial_rank(prism, 3)
    expected = target_dimension(6, 3)
    assert actual == 4 and expected == 5
    print(
        f"triangular prism: complement=C6, Delta=2, "
        f"rank(P3)={actual}, target={expected}"
    )

    checked = 0
    for graph in nx.graph_atlas_g():
        if len(graph) != 7:
            continue
        if max(dict(nx.complement(graph).degree()).values(), default=0) > 2:
            continue
        checked += 1
        for k in range(1, 7 // 2 + 1):
            actual = matching_polynomial_rank(graph, k)
            expected = target_dimension(7, k)
            assert actual == expected, (sorted(graph.edges()), k, actual, expected)
    assert checked == 29
    print(
        f"n=7 atlas: {checked} complement-Delta<=2 isomorphism classes; "
        "all k=1,2,3 saturated"
    )


if __name__ == "__main__":
    main()
