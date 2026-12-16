#!/usr/bin/env python3
"""Exhaustive test of the endpoint-landmark edge-addition lemma.

Candidate: if S resolves H and G=H+uv, then S plus one endpoint of uv
resolves G. Test both the universal version (every metric basis and both
endpoints) and the existential version (some basis and one endpoint).
The 2-connected-base subcase is reported separately.
Requires NetworkX. Finite tests are not proofs.
"""
from __future__ import annotations

from itertools import combinations
import json

import networkx as nx


def resolving_sets(graph):
    vertices = list(graph.nodes())
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    for size in range(1, len(vertices) + 1):
        bases = []
        for landmarks in combinations(vertices, size):
            codes = {
                v: tuple(distances[v][s] for s in landmarks)
                for v in vertices
            }
            if len(set(codes.values())) == len(vertices):
                bases.append(landmarks)
        if bases:
            return size, bases
    raise AssertionError("connected graph had no resolving set")


def resolves(graph, landmarks):
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    codes = {
        v: tuple(distances[v][s] for s in landmarks)
        for v in graph.nodes()
    }
    return len(set(codes.values())) == graph.number_of_nodes()


def graph6(graph):
    return nx.to_graph6_bytes(graph, header=False).decode("ascii").strip()


def main():
    tested_edges = 0
    universal_failures = []
    existential_failures = []
    two_connected_universal_failures = []
    two_connected_existential_failures = []

    for h in nx.graph_atlas_g():
        n = h.number_of_nodes()
        if n < 2 or not nx.is_connected(h):
            continue
        dim_h, bases = resolving_sets(h)
        vertices = list(h.nodes())
        for u, v in combinations(vertices, 2):
            if h.has_edge(u, v):
                continue
            g = h.copy()
            g.add_edge(u, v)
            tested_edges += 1
            every_basis_endpoint_works = all(
                resolves(g, tuple(set(basis) | {endpoint}))
                for basis in bases for endpoint in (u, v)
            )
            some_basis_endpoint_works = any(
                resolves(g, tuple(set(basis) | {endpoint}))
                for basis in bases for endpoint in (u, v)
            )
            record = {
                "n": n, "m_H": h.number_of_edges(),
                "dim_H": dim_h, "dim_G": resolving_sets(g)[0],
                "edge": [u, v], "graph6": graph6(h),
            }
            if not every_basis_endpoint_works:
                universal_failures.append(record)
            if not some_basis_endpoint_works:
                existential_failures.append(record)
            if nx.is_biconnected(h):
                if not every_basis_endpoint_works:
                    two_connected_universal_failures.append(record)
                if not some_basis_endpoint_works:
                    two_connected_existential_failures.append(record)

    print(json.dumps({
        "scope": "all connected simple H in graph atlas (n <= 7), all nonedges",
        "tested_edge_additions": tested_edges,
        "universal_lemma_failures": universal_failures,
        "existential_lemma_failures": existential_failures,
        "two_connected_base_universal_failures": two_connected_universal_failures,
        "two_connected_base_existential_failures": two_connected_existential_failures,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
