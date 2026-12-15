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



def gf4_mul(a, b):
    if a == 0 or b == 0:
        return 0
    if a == 1:
        return b
    if b == 1:
        return a
    return {(2, 2): 3, (2, 3): 1, (3, 2): 1, (3, 3): 2}[(a, b)]


def projective_normalize(vector):
    for first in vector:
        if first:
            inverse = {1: 1, 2: 3, 3: 2}[first]
            return tuple(gf4_mul(inverse, x) for x in vector)
    raise AssertionError("zero projective vector")


def affine_plane_order_four_factor_certificate():
    # AG(2,4): remove one point and its five projective lines from PG(2,4).
    vectors = list(__import__("itertools").product(range(4), repeat=3))
    projective = sorted({projective_normalize(v) for v in vectors if v != (0, 0, 0)})
    deleted_point = (0, 0, 1)
    points = [p for p in projective if p != deleted_point]
    lines = [ell for ell in projective if ell[2] != 0]
    assert len(points) == 20 and len(lines) == 16

    def incident(point, line):
        total = 0
        for x, y in zip(point, line):
            total ^= gf4_mul(x, y)
        return total == 0

    # Each pair is a selected incidence (point, affine line). This is an
    # explicit 2-factor certificate: every line is selected twice, while
    # each point is selected 0, 3, or 4 times.
    selected = [
        ((1, 0, 0), (0, 0, 1)), ((1, 0, 0), (0, 1, 1)),
        ((1, 0, 0), (0, 1, 2)), ((1, 0, 0), (0, 1, 3)),
        ((1, 0, 1), (1, 0, 1)), ((1, 0, 1), (1, 1, 1)),
        ((1, 0, 1), (1, 2, 1)), ((1, 0, 1), (1, 3, 1)),
        ((1, 0, 2), (1, 1, 3)), ((1, 0, 2), (1, 2, 3)),
        ((1, 0, 2), (1, 3, 3)),
        ((1, 0, 3), (1, 0, 2)), ((1, 0, 3), (1, 1, 2)),
        ((1, 0, 3), (1, 2, 2)),
        ((1, 1, 0), (0, 0, 1)), ((1, 1, 0), (1, 1, 2)),
        ((1, 1, 0), (1, 1, 3)),
        ((1, 1, 1), (0, 1, 1)), ((1, 1, 1), (1, 0, 1)),
        ((1, 1, 1), (1, 3, 2)),
        ((1, 1, 2), (0, 1, 3)), ((1, 1, 2), (1, 0, 3)),
        ((1, 1, 2), (1, 3, 1)),
        ((1, 1, 3), (0, 1, 2)), ((1, 1, 3), (1, 0, 2)),
        ((1, 1, 3), (1, 3, 3)),
        ((1, 3, 0), (1, 2, 1)), ((1, 3, 0), (1, 2, 2)),
        ((1, 3, 0), (1, 2, 3)),
        ((1, 3, 2), (1, 0, 3)), ((1, 3, 2), (1, 1, 1)),
        ((1, 3, 2), (1, 3, 2)),
    ]
    assert len(selected) == 32
    point_counts = {p: 0 for p in points}
    line_counts = {ell: 0 for ell in lines}
    for point, line in selected:
        assert point in point_counts and line in line_counts
        assert incident(point, line), (point, line)
        point_counts[point] += 1
        line_counts[line] += 1
    assert set(point_counts.values()) <= {0, 3, 4}
    assert set(line_counts.values()) == {2}
    assert sorted(point_counts.values()).count(3) == 8
    assert sorted(point_counts.values()).count(4) == 2
    assert sum(point_counts.values()) == 32
    return point_counts, line_counts


def main():
    scores = fixed_fixture()
    point_counts, line_counts = affine_plane_order_four_factor_certificate()
    atlas = graph_atlas_exhaustion()
    random_count = random_connected_probes()
    print(f"PASS: K4,5+matching scores={scores}; AG(2,4) factor points={len(point_counts)}, lines={len(line_counts)}")
    print(f"PASS: graph-atlas candidates={atlas}; random connected probes={random_count}")
    print("Classification: finite experimental evidence only; no general c_3 conclusion.")


if __name__ == "__main__":
    main()
