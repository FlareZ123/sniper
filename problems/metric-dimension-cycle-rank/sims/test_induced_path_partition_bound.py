#!/usr/bin/env python3
"""Exact small-graph test of dim(G) <= p_ind(G) + c(G).

Here p_ind(G) is the minimum number of parts in a vertex partition where
each part induces a path. Dynamic programming over vertex subsets computes
p_ind exactly. The graph atlas is exhaustive up to seven vertices.
Requires NetworkX. Finite tests are not proofs.
"""
from __future__ import annotations

from functools import lru_cache
from itertools import combinations
import json

import networkx as nx


def metric_dimension(graph: nx.Graph) -> int:
    vertices = list(graph.nodes())
    if len(vertices) <= 1:
        return 0
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    for size in range(1, len(vertices) + 1):
        for landmarks in combinations(vertices, size):
            codes = {
                v: tuple(distances[v][s] for s in landmarks)
                for v in vertices
            }
            if len(set(codes.values())) == len(vertices):
                return size
    raise AssertionError("connected graph had no resolving set")


def induced_path_partition_number(graph: nx.Graph) -> int:
    vertices = sorted(graph.nodes())
    n = len(vertices)
    index = {v: i for i, v in enumerate(vertices)}
    paths_by_vertex = [[] for _ in vertices]

    for mask in range(1, 1 << n):
        chosen = [vertices[i] for i in range(n) if mask & (1 << i)]
        subgraph = graph.subgraph(chosen)
        if len(chosen) == 1:
            is_path = True
        else:
            is_path = (
                nx.is_connected(subgraph)
                and subgraph.number_of_edges() == len(chosen) - 1
                and max(dict(subgraph.degree()).values()) <= 2
            )
        if is_path:
            for v in chosen:
                paths_by_vertex[index[v]].append(mask)

    @lru_cache(maxsize=None)
    def dp(mask: int) -> int:
        if mask == 0:
            return 0
        low = mask & -mask
        i = low.bit_length() - 1
        best = n + 1
        for path_mask in paths_by_vertex[i]:
            if path_mask & mask == path_mask:
                best = min(best, 1 + dp(mask ^ path_mask))
        return best

    return dp((1 << n) - 1)


def zero_forcing_number(graph: nx.Graph) -> int:
    vertices = tuple(sorted(graph.nodes()))
    for size in range(1, len(vertices) + 1):
        for initial in combinations(vertices, size):
            black = set(initial)
            while len(black) < len(vertices):
                available = []
                for u in sorted(black):
                    white = [v for v in graph.neighbors(u) if v not in black]
                    if len(white) == 1:
                        available.append((u, white[0]))
                if not available:
                    break
                black.add(available[0][1])
            if len(black) == len(vertices):
                return size
    raise AssertionError("connected graph has no zero-forcing set")


def graph6(graph):
    return nx.to_graph6_bytes(graph, header=False).decode("ascii").strip()


def main():
    tested = 0
    counterexamples = []
    p_ind_exceeds_z = []
    for graph in nx.graph_atlas_g():
        if graph.number_of_nodes() < 1 or not nx.is_connected(graph):
            continue
        tested += 1
        p_ind = induced_path_partition_number(graph)
        z = zero_forcing_number(graph)
        dim = metric_dimension(graph)
        c = graph.number_of_edges() - graph.number_of_nodes() + 1
        if p_ind > z:
            p_ind_exceeds_z.append({
                "n": graph.number_of_nodes(), "m": graph.number_of_edges(),
                "p_ind": p_ind, "Z": z, "graph6": graph6(graph),
            })
        if dim > p_ind + c:
            counterexamples.append({
                "n": graph.number_of_nodes(), "m": graph.number_of_edges(),
                "p_ind": p_ind, "c": c, "dim": dim,
                "Z": z, "graph6": graph6(graph),
            })

    print(json.dumps({
        "scope": "all connected simple graphs in NetworkX graph atlas (n <= 7)",
        "tested_graphs": tested,
        "counterexamples_to_dim_le_p_ind_plus_c": counterexamples,
        "counterexamples_to_p_ind_le_Z": p_ind_exceeds_z,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
