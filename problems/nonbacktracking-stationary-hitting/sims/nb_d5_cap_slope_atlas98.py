#!/usr/bin/env python3
"""Exact finite atlas check for the proposed D=5 cap-slope inequality.

This checks only graph-atlas representatives through 7 vertices and stub
profiles within a small extra-stub budget above the minimum degree deficits.
It is not a proof of the unrestricted inequality.
"""
from fractions import Fraction
from itertools import combinations_with_replacement

import networkx as nx


D = 5
CAP5 = Fraction(88571, 96954)
TRIANGLE3 = Fraction(16, 15)


def inverse(matrix):
    """Gauss-Jordan inverse over exact Fractions."""
    n = len(matrix)
    aug = [
        [Fraction(x) for x in row]
        + [Fraction(int(i == j)) for j in range(n)]
        for i, row in enumerate(matrix)
    ]
    for col in range(n):
        pivot = next((i for i in range(col, n) if aug[i][col]), None)
        if pivot is None:
            raise ValueError("singular grounded Laplacian")
        aug[col], aug[pivot] = aug[pivot], aug[col]
        scale = aug[col][col]
        aug[col] = [x / scale for x in aug[col]]
        for row in range(n):
            if row == col or not aug[row][col]:
                continue
            scale = aug[row][col]
            aug[row] = [
                x - scale * y for x, y in zip(aug[row], aug[col])
            ]
    return [row[n:] for row in aug]


def local_values(graph, stubs):
    """Return exact E(H,a) for every possible entrance a.

    For target v, the base conductance on uv is
      1 / (1 - 1/d_u - 1/d_v).
    Increasing the target-star resistance by 1/d_v changes that
    conductance to d_u/(d_u-1). The grounded Laplacian inverse gives
    the unit-current on each target-star edge.
    """
    nodes = list(graph)
    q = len(nodes)
    degree = [graph.degree(v) + stubs[i] for i, v in enumerate(nodes)]
    if any(d < D for d in degree):
        raise ValueError("global degree below D")

    index = {v: i for i, v in enumerate(nodes)}
    conductance = {}
    for u, v in graph.edges():
        i, j = index[u], index[v]
        conductance[(min(i, j), max(i, j))] = (
            Fraction(1, 1)
            / (1 - Fraction(1, degree[i]) - Fraction(1, degree[j]))
        )

    cross = [Fraction(0) for _ in range(q)]
    for target in range(q):
        remaining = [i for i in range(q) if i != target]
        position = {vertex: i for i, vertex in enumerate(remaining)}
        lap = [[Fraction(0) for _ in remaining] for _ in remaining]
        lap_plus = [[Fraction(0) for _ in remaining] for _ in remaining]

        for (i, j), weight in conductance.items():
            if i != target and j != target:
                x, y = position[i], position[j]
                lap[x][x] += weight
                lap[y][y] += weight
                lap[x][y] -= weight
                lap[y][x] -= weight
                lap_plus[x][x] += weight
                lap_plus[y][y] += weight
                lap_plus[x][y] -= weight
                lap_plus[y][x] -= weight
            else:
                other = j if i == target else i
                x = position[other]
                lap[x][x] += weight
                lap_plus[x][x] += Fraction(
                    degree[other], degree[other] - 1
                )

        green = inverse(lap)
        green_plus = inverse(lap_plus)

        for source in range(q):
            if source == target:
                continue
            source_col = position[source]
            dot = Fraction(0)
            for other in remaining:
                if not graph.has_edge(nodes[target], nodes[other]):
                    continue
                x = position[other]
                weight = conductance[
                    (min(target, other), max(target, other))
                ]
                weight_plus = Fraction(degree[other], degree[other] - 1)
                p = weight * green[x][source_col]
                p_plus = weight_plus * green_plus[x][source_col]
                dot += p * p_plus
            cross[source] += dot

    reciprocal_degrees = sum(Fraction(1, d) for d in degree)
    return [1 + cross[a] - reciprocal_degrees for a in range(q)]


def stub_profiles(base, max_extra):
    q = len(base)
    for extra in range(max_extra + 1):
        for locations in combinations_with_replacement(range(q), extra):
            stubs = base.copy()
            for v in locations:
                stubs[v] += 1
            if sum(stubs) > 0:
                yield stubs


def main():
    # Sanity-check the exact current calculation on the two reference cases.
    cap_graph = nx.complete_graph(6)
    cap_stubs = [1, 0, 0, 0, 0, 0]
    assert local_values(cap_graph, cap_stubs)[0] == CAP5

    triangle = nx.complete_graph(3)
    assert local_values(triangle, [1, 1, 1])[0] == TRIANGLE3

    worst_margin = None
    worst_case = None
    tested_profiles = 0
    tested_roots = 0
    equalities = []

    for graph in nx.graph_atlas_g():
        q = len(graph)
        if q < 3 or q > 7 or not nx.is_connected(graph):
            continue
        if list(nx.bridges(graph)):
            continue

        base = [max(0, D - graph.degree(v)) for v in range(q)]
        # Keep the finite search focused on the low-stub profiles nearest
        # the conjectured cap extremizer.
        max_extra = 2 if q <= 6 else 1

        for stubs in stub_profiles(base, max_extra):
            k = sum(stubs)
            if q + k < D + 2:
                raise AssertionError("admissibility bound q+k>=D+2 failed")
            values = local_values(graph, stubs)
            bound = CAP5 + Fraction(q + k - D - 2, D + 1)
            tested_profiles += 1

            for entrance, value in enumerate(values):
                if stubs[entrance] == 0:
                    continue
                tested_roots += 1
                margin = value - bound
                case = (
                    q,
                    k,
                    entrance,
                    value,
                    bound,
                    tuple(stubs),
                    nx.to_graph6_bytes(graph, header=False).decode().strip(),
                )
                if worst_margin is None or margin > worst_margin:
                    worst_margin, worst_case = margin, case
                if margin == 0:
                    equalities.append(case)

    print(f"profiles={tested_profiles} roots={tested_roots}")
    print(f"worst_exact_margin={worst_margin}")
    print(f"worst_case={worst_case}")
    print(f"exact_equalities={equalities}")

    if worst_margin is not None and worst_margin > 0:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
