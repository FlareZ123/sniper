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



def force_process(graph: nx.Graph, initial) -> bool:
    black = set(initial)
    while len(black) < graph.number_of_nodes():
        available = []
        for u in sorted(black):
            white = [v for v in graph.neighbors(u) if v not in black]
            if len(white) == 1:
                available.append((u, white[0]))
        if not available:
            return False
        _, v = available[0]
        black.add(v)
    return True


def zero_forcing_number(graph: nx.Graph) -> int:
    vertices = tuple(sorted(graph.nodes()))
    for size in range(1, len(vertices) + 1):
        for initial in combinations(vertices, size):
            if force_process(graph, initial):
                return size
    raise AssertionError("connected graph has no zero-forcing set")

def cycle_rank(graph: nx.Graph) -> int:
    return graph.number_of_edges() - graph.number_of_nodes() + nx.number_connected_components(graph)


def graph6(graph: nx.Graph) -> str:
    return nx.to_graph6_bytes(graph, header=False).decode("ascii").strip()


def check_bfs_counterexample():
    graph = nx.Graph()
    graph.add_edges_from([
        ("r", "a"), ("r", "b"),
        ("a", "v"), ("a", "w"), ("b", "v"), ("b", "w"),
        ("v", "x"), ("v", "y"), ("w", "x"), ("w", "y"),
    ])
    tree_edges = {
        frozenset(edge) for edge in [
            ("r", "a"), ("r", "b"), ("a", "v"),
            ("a", "w"), ("v", "x"), ("v", "y"),
        ]
    }
    cotree = [
        [u, v] for u, v in graph.edges()
        if frozenset((u, v)) not in tree_edges
    ]
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    landmarks = ("r", "b", "w")
    code_x = [distances["x"][s] for s in landmarks]
    code_y = [distances["y"][s] for s in landmarks]
    return {
        "is_2_connected": nx.is_biconnected(graph),
        "bfs_levels": nx.single_source_shortest_path_length(graph, "r"),
        "cotree_edges": cotree,
        "landmarks_from_shallower_endpoint_rule": list(landmarks),
        "x_code": code_x,
        "y_code": code_y,
        "collision": code_x == code_y,
    }


def main() -> None:
    tested = 0
    edge_addition_tests = 0
    subdivision_tests = 0
    bound_counterexamples = []
    edge_counterexamples = []
    subdivision_counterexamples = []
    local_delta_counterexamples = []
    local_delta_tests = 0
    ear_counterexamples = []
    ear_tests = 0

    for graph in nx.graph_atlas_g():
        n = graph.number_of_nodes()
        if n < 2 or not nx.is_connected(graph):
            continue

        # Test the stronger local inequality phi(H+e) <= phi(H)+1.
        dimension = metric_dimension(graph)
        z_number = zero_forcing_number(graph)
        phi = dimension - z_number
        for u, v in list(graph.edges()):
            smaller = graph.copy()
            smaller.remove_edge(u, v)
            if nx.is_connected(smaller):
                local_delta_tests += 1
                smaller_phi = metric_dimension(smaller) - zero_forcing_number(smaller)
                if phi > smaller_phi + 1:
                    local_delta_counterexamples.append({
                        "n": n, "m": graph.number_of_edges(),
                        "dim_H": metric_dimension(smaller),
                        "Z_H": zero_forcing_number(smaller),
                        "dim_G": dimension, "Z_G": z_number,
                        "edge": [u, v], "graph6": graph6(graph),
                    })

        if n < 3 or not nx.is_biconnected(graph):
            continue
        tested += 1
        # Add an ear (a new internally disjoint u-v path) and test
        # whether metric dimension rises by at most one.
        for u, v in combinations(list(graph.nodes()), 2):
            for internal_count in (1, 2):
                ear_graph = graph.copy()
                new_vertices = list(range(n, n + internal_count))
                ear_graph.add_nodes_from(new_vertices)
                ear_path = [u] + new_vertices + [v]
                ear_graph.add_edges_from(zip(ear_path, ear_path[1:]))
                if nx.is_biconnected(ear_graph):
                    ear_tests += 1
                    ear_dimension = metric_dimension(ear_graph)
                    if ear_dimension > dimension + 1:
                        ear_counterexamples.append({
                            "n": n, "m": graph.number_of_edges(),
                            "dimension_before": dimension,
                            "dimension_after": ear_dimension,
                            "endpoints": [u, v],
                            "internal_vertices": internal_count,
                            "graph6": graph6(graph),
                        })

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
        "bfs_shallower_rule_regression": check_bfs_counterexample(),
        "tested_graphs": tested,
        "redundant_edge_cases": edge_addition_tests,
        "subdivision_cases": subdivision_tests,
        "counterexamples_to_dim_le_c_plus_1": bound_counterexamples,
        "counterexamples_to_redundant_edge_lemma": edge_counterexamples,
        "counterexamples_to_subdivision_lemma": subdivision_counterexamples,
        "local_delta_tests": local_delta_tests,
        "counterexamples_to_phi_edge_addition_le_phi_plus_1": local_delta_counterexamples,
        "ear_extension_tests": ear_tests,
        "counterexamples_to_ear_increase_le_one": ear_counterexamples,
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
