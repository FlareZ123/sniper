#!/usr/bin/env python3
"""Exact regression for the one-vertex-slack sibling/tuft boundary theorem.

Requires NetworkX 3.6.1. The proof in the accompanying note is universal;
this finite atlas check is only a reproducible regression through order 7.
"""
from collections import defaultdict

import networkx as nx


def parameters(graph):
    classes = defaultdict(list)
    for vertex in graph:
        closed = frozenset((vertex, *graph.neighbors(vertex)))
        classes[closed].append(vertex)
    sibling = max((len(vertices) - 1 for vertices in classes.values()), default=0)
    tuft = max(
        (sum(graph.degree(w) == 1 for w in graph.neighbors(v)) for v in graph),
        default=0,
    )
    return sibling, tuft


def templates(s, t):
    # S={0,...,s}; u=s+1; v=s+2; L={s+3,...,s+t+2}.
    S = list(range(s + 1))
    u, v = s + 1, s + 2
    leaves = list(range(s + 3, s + t + 3))

    def clique_core():
        graph = nx.Graph()
        graph.add_nodes_from(range(s + t + 3))
        graph.add_edges_from(
            (a, b) for i, a in enumerate(S) for b in S[i + 1 :]
        )
        return graph

    type_a = clique_core()
    type_a.add_edges_from((a, u) for a in S)
    type_a.add_edges_from((a, v) for a in S)
    type_a.add_edges_from((v, leaf) for leaf in leaves)

    type_b = clique_core()
    type_b.add_edges_from((a, u) for a in S)
    type_b.add_edge(u, v)
    type_b.add_edges_from((v, leaf) for leaf in leaves)
    return type_a, type_b


def main():
    atlas = [
        graph
        for graph in nx.graph_atlas_g()
        if 3 <= graph.number_of_nodes() <= 7 and nx.is_connected(graph)
    ]
    for n in range(5, 8):
        boundary = defaultdict(list)
        for graph in atlas:
            if graph.number_of_nodes() != n:
                continue
            s, t = parameters(graph)
            if s >= 1 and t >= 1 and s + t == n - 3:
                boundary[s, t].append(graph)

        summary = {}
        for (s, t), graphs in sorted(boundary.items()):
            type_a, type_b = templates(s, t)
            assert len(graphs) == 2, (n, s, t, len(graphs))
            assert sum(nx.is_isomorphic(g, type_a) for g in graphs) == 1
            assert sum(nx.is_isomorphic(g, type_b) for g in graphs) == 1
            summary[s, t] = len(graphs)
        print(f"order {n}: {summary}")

    print("PASS: all connected graph-atlas cases through order 7.")


if __name__ == "__main__":
    main()
