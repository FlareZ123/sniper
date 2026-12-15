#!/usr/bin/env python3
"""Finite orientation probe for the unresolved c_3 = 10 versus 11 question.

This is experimental evidence, not a proof. One binary variable represents the
direction of each edge; one-hot variables encode each vertex's allowed score.
Every returned witness is rechecked using integer arithmetic.
"""
from __future__ import annotations

import random
import networkx as nx
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import lil_matrix

FORBIDDEN = {1, 2, 5}


def verify_orientation(graph, edges, bits):
    out = {v: 0 for v in graph.nodes}
    for (u, v), bit in zip(edges, bits):
        if bit == 1:
            out[u] += 1
        elif bit == 0:
            out[v] += 1
        else:
            raise AssertionError(f"nonbinary orientation bit: {bit}")
    degrees = dict(graph.degree())
    for v, score in out.items():
        assert score not in FORBIDDEN, (v, score, degrees[v])
        assert 0 <= score <= degrees[v]
    return [out[v] for v in graph.nodes]


def solve_orientation(graph, time_limit=3.0):
    nodes = list(graph.nodes)
    edges = list(graph.edges())
    n, m = len(nodes), len(edges)
    degree = dict(graph.degree())
    options = {v: [k for k in range(degree[v] + 1) if k not in FORBIDDEN] for v in nodes}

    # Variables: x_e in {0,1}, then one-hot y_(v,k) for each allowed score.
    yvars, values = {}, {}
    variable_count = m
    for v in nodes:
        values[v] = options[v]
        yvars[v] = list(range(variable_count, variable_count + len(options[v])))
        variable_count += len(options[v])

    matrix = lil_matrix((2 * n, variable_count), dtype=float)
    lower = np.zeros(2 * n)
    upper = np.zeros(2 * n)
    node_index = {v: i for i, v in enumerate(nodes)}

    for v in nodes:
        one_hot_row = 2 * node_index[v]
        for j in yvars[v]:
            matrix[one_hot_row, j] = 1
        lower[one_hot_row] = upper[one_hot_row] = 1

        score_row = one_hot_row + 1
        constant = 0
        for edge_index, (u, w) in enumerate(edges):
            if v == u:
                matrix[score_row, edge_index] = 1
            elif v == w:
                matrix[score_row, edge_index] = -1
                constant += 1
        for j, score in zip(yvars[v], values[v]):
            matrix[score_row, j] -= score
        lower[score_row] = upper[score_row] = -constant

    result = milp(
        np.zeros(variable_count),
        integrality=np.ones(variable_count),
        bounds=Bounds(np.zeros(variable_count), np.ones(variable_count)),
        constraints=LinearConstraint(matrix.tocsr(), lower, upper),
        options={"time_limit": time_limit},
    )
    if result.status == 2:
        raise AssertionError(
            "MILP found an orientation obstruction: "
            f"n={n}, m={m}, degrees={sorted(degree.values())}, edges={edges}"
        )
    if result.status != 0 or result.x is None:
        raise AssertionError(f"MILP did not finish (status={result.status}): {result.message}")
    bits = [int(round(float(x))) for x in result.x[:m]]
    return verify_orientation(graph, edges, bits)


def check_sigma10(graph):
    degree = dict(graph.degree())
    assert all(degree[u] + degree[v] >= 10 for u, v in graph.edges())


def fixed_fixture():
    # K_{4,5} plus a matching on the four degree-six vertices.
    graph = nx.Graph()
    high, low = range(4), range(4, 9)
    graph.add_nodes_from(range(9))
    graph.add_edges_from((u, v) for u in high for v in low)
    graph.add_edges_from([(0, 1), (2, 3)])
    check_sigma10(graph)
    scores = solve_orientation(graph)
    assert sorted(scores) == [0, 0, 3, 3, 3, 3, 3, 3, 4]
    return scores


def graph_atlas_exhaustion():
    candidates = 0
    for graph in nx.graph_atlas_g():
        if graph.number_of_nodes() < 2 or not nx.is_connected(graph):
            continue
        degree = dict(graph.degree())
        if all(degree[u] + degree[v] >= 10 for u, v in graph.edges()):
            check_sigma10(graph)
            solve_orientation(graph)
            candidates += 1
    assert candidates == 7, candidates
    return candidates


def random_connected_probes():
    rng = random.Random(310615)
    tested = 0
    for n in range(6, 15):
        for probability in (0.4, 0.5, 0.6, 0.7, 0.8):
            for _ in range(12):
                graph = nx.gnp_random_graph(n, probability, seed=rng.randrange(1 << 30))
                if not nx.is_connected(graph):
                    continue
                degree = dict(graph.degree())
                if not all(degree[u] + degree[v] >= 10 for u, v in graph.edges()):
                    continue
                check_sigma10(graph)
                solve_orientation(graph)
                tested += 1
    assert tested >= 150, tested
    return tested


def main():
    scores = fixed_fixture()
    atlas = graph_atlas_exhaustion()
    random_count = random_connected_probes()
    print(f"PASS: fixture scores={scores}; graph-atlas candidates={atlas}; random connected probes={random_count}")
    print("Classification: finite experimental evidence only; no general c_3 conclusion.")


if __name__ == "__main__":
    main()
