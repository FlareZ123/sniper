#!/usr/bin/env python3
"""Exact bounded atlas search for D=7 entrance templates.

This is computational evidence only. It exhausts the NetworkX graph atlas
through seven vertices, but truncates additional stub profiles at:
  * at most two extra stubs for q <= 6;
  * at most one extra stub for q == 7.

All electrical calculations and inequality comparisons use fractions.Fraction,
including exact Gaussian elimination. The omitted larger templates/stub
profiles are not covered by this search.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement

import networkx as nx

D = 7
MAX_EXTRA_SMALL = 2
MAX_EXTRA_Q7 = 1


def inverse(matrix):
    """Exact inverse by Gauss-Jordan elimination."""
    n = len(matrix)
    aug = [
        [F(x) for x in row] + [F(int(i == j)) for j in range(n)]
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
            if row != col and aug[row][col]:
                scale = aug[row][col]
                aug[row] = [
                    x - scale * y for x, y in zip(aug[row], aug[col])
                ]
    return [row[n:] for row in aug]


def candidate_coefficients(d):
    z = F(1, d)
    s = 1 - 2 * z
    r = 1 - z - F(1, d + 1)
    t = d * r + s
    cap = F(d, d + 1) + (d - 1) * s * s / (t * (t + 1))
    rho = ((1 - z) + (d - 2) * cap) / (d * d - d - 1)
    lam = (d + 1) * rho - cap
    return cap, rho, lam


A7, RHO7, LAMBDA7 = candidate_coefficients(D)


def local_values(graph, stubs):
    """Return exact E(H,a) for every possible root a."""
    nodes = list(graph)
    q = len(nodes)
    idx = {v: i for i, v in enumerate(nodes)}
    degree = [graph.degree(v) + stubs[i] for i, v in enumerate(nodes)]
    if any(d < D for d in degree):
        raise ValueError("degree below D")

    conductance = {}
    for u, v in graph.edges():
        i, j = idx[u], idx[v]
        conductance[(min(i, j), max(i, j))] = (
            1 / (1 - F(1, degree[i]) - F(1, degree[j]))
        )

    cross = [F(0) for _ in range(q)]
    for target in range(q):
        remaining = [i for i in range(q) if i != target]
        pos = {v: i for i, v in enumerate(remaining)}
        lap = [[F(0) for _ in remaining] for _ in remaining]
        lap_plus = [[F(0) for _ in remaining] for _ in remaining]

        for (i, j), weight in conductance.items():
            if i != target and j != target:
                x, y = pos[i], pos[j]
                for matrix in (lap, lap_plus):
                    matrix[x][x] += weight
                    matrix[y][y] += weight
                    matrix[x][y] -= weight
                    matrix[y][x] -= weight
            else:
                other = j if i == target else i
                x = pos[other]
                lap[x][x] += weight
                lap_plus[x][x] += F(degree[other], degree[other] - 1)

        green = inverse(lap)
        green_plus = inverse(lap_plus)

        for source in range(q):
            if source == target:
                continue
            col = pos[source]
            dot = F(0)
            for other in graph[nodes[target]]:
                i = idx[other]
                x = pos[i]
                edge = (min(target, i), max(target, i))
                weight = conductance[edge]
                weight_plus = F(degree[i], degree[i] - 1)
                dot += (
                    weight * green[x][col] *
                    weight_plus * green_plus[x][col]
                )
            cross[source] += dot

    reciprocal_sum = sum(F(1, d) for d in degree)
    return [1 + cross[a] - reciprocal_sum for a in range(q)]


def stub_profiles(base, max_extra):
    q = len(base)
    for extra in range(max_extra + 1):
        for locations in combinations_with_replacement(range(q), extra):
            profile = base.copy()
            for i in locations:
                profile[i] += 1
            if sum(profile) > 0:
                yield profile


def main():
    worst_dual = None
    worst_slope = None
    dual_case = None
    slope_case = None
    profiles = 0
    roots = 0

    for graph in nx.graph_atlas_g():
        q = len(graph)
        if q < 3 or q > 7:
            continue
        if not nx.is_connected(graph) or list(nx.bridges(graph)):
            continue

        base = [max(0, D - graph.degree(v)) for v in graph]
        max_extra = MAX_EXTRA_SMALL if q <= 6 else MAX_EXTRA_Q7

        for stubs in stub_profiles(base, max_extra):
            k = sum(stubs)
            values = local_values(graph, stubs)
            dual = RHO7 * q + LAMBDA7 * (k - 2)
            cap_slope = A7 + F(q + k - D - 2, D + 1)
            profiles += 1

            for root, value in enumerate(values):
                if stubs[root] == 0:
                    continue
                roots += 1
                dual_margin = value - dual
                slope_margin = value - cap_slope
                graph6 = nx.to_graph6_bytes(graph, header=False).decode().strip()
                case = (
                    q, k, root, value, dual, cap_slope,
                    tuple(stubs), graph6,
                )
                if worst_dual is None or dual_margin > worst_dual:
                    worst_dual, dual_case = dual_margin, case
                if worst_slope is None or slope_margin > worst_slope:
                    worst_slope, slope_case = slope_margin, case

    print("A7", A7, "rho7", RHO7, "lambda7", LAMBDA7)
    print("profiles", profiles, "entrance_roots", roots)
    print("worst_dual_margin", worst_dual, "case", dual_case)
    print("worst_cap_slope_margin", worst_slope, "case", slope_case)

    if worst_dual is not None and worst_dual > 0:
        raise SystemExit("hub-cap dual counterexample found")
    if worst_slope is not None and worst_slope > 0:
        raise SystemExit("cap-slope counterexample found")


if __name__ == "__main__":
    main()
