#!/usr/bin/env python3
"""Exact small-graph audit of candidate 2-connected metric-dimension lemmas.

Requires NetworkX.  The graph atlas is exhaustive up to seven vertices.
This is finite evidence only; it is not a proof of any general statement.
"""
from __future__ import annotations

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
                vertex: tuple(distances[vertex][landmark] for landmark in landmarks)
                for vertex in vertices
            }
            if len(set(codes.values())) == len(vertices):
                return size
    raise AssertionError("connected graph had no resolving set")


def cycle_rank(graph: nx.Graph) -> int:
    return graph.number_of_edges() - graph.number_of_nodes() + nx.number_connected_components(graph)


def graph6(graph: nx.Graph) -> str:
    return nx.to_graph6_bytes(graph, header=False).decode("ascii").strip()


def main() -> None:
    tested = 0
    edge_addition_tests = 0
    subdivision_tests = 0
    bound_counterexamples = []
    edge_counterexamples = []
    subdivision_counterexamples = []

    for graph in nx.graph_atlas_g():
        n = graph.number_of_nodes()
        if n < 3 or not nx.is_connected(graph) or not nx.is_biconnected(graph):
            continue
        tested += 1
        dimension = metric_dimension(graph)
        rank = cycle_rank(graph)
        if dimension > rank + 1:
            bound_counterexamples.append({
                "n": n, "m": graph.number_of_edges(), "c": rank,
                "dimension": dimension, "graph6": graph6(graph),
            })

        for u, v in list(graph.edges()):
            smaller = graph.copy()
            smaller.remove_edge(u, v)
            if nx.is_biconnected(smaller):
                edge_addition_tests += 1
                smaller_dimension = metric_dimension(smaller)
                if dimension > smaller_dimension + 1:
                    edge_counterexamples.append({
                        "n": n, "m": graph.number_of_edges(),
                        "dimension_before": smaller_dimension,
                        "dimension_after": dimension,
                        "edge": [u, v], "graph6": graph6(graph),
                    })

            subdivided = graph.copy()
            subdivided.remove_edge(u, v)
            w = max(subdivided.nodes()) + 1
            subdivided.add_edges_from([(u, w), (w, v)])
            subdivision_tests += 1
            subdivided_dimension = metric_dimension(subdivided)
            if subdivided_dimension > dimension:
                subdivision_counterexamples.append({
                    "n": n, "m": graph.number_of_edges(),
                    "dimension_before": dimension,
                    "dimension_after": subdivided_dimension,
                    "edge": [u, v], "graph6": graph6(graph),
                })

    result = {
        "scope": "all 2-connected simple graphs in NetworkX graph atlas (n <= 7)",
        "tested_graphs": tested,
        "redundant_edge_cases": edge_addition_tests,
        "subdivision_cases": subdivision_tests,
        "counterexamples_to_dim_le_c_plus_1": bound_counterexamples,
        "counterexamples_to_redundant_edge_lemma": edge_counterexamples,
        "counterexamples_to_subdivision_lemma": subdivision_counterexamples,
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
