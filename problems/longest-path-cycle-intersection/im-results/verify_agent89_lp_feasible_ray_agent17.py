#!/usr/bin/env python3
"""Exact feasible-ray witness for the constraints in orbit_cycle_lp_relaxation_agent89.py.

This is an LP-model counterexample, not a graph counterexample. It uses exact
rational arithmetic and reproduces the committed generator's F=01 constraints.
"""
from fractions import Fraction as Q
from itertools import combinations

RED = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 0)]
BLUE = [(0, 1), (1, 6), (6, 7), (7, 5), (5, 3), (3, 4), (4, 2), (2, 0)]
F = tuple(sorted((0, 1)))


def edge(pair):
    return tuple(sorted(pair))


def check(scale=Q(1), require_c_interval=False):
    base = {
        (0, 1): Q(16), (1, 2): Q(1), (2, 3): Q(1),
        (3, 4): Q(7, 2), (4, 5): Q(1), (5, 6): Q(1),
        (6, 7): Q(1), (7, 0): Q(15, 2),
        (1, 6): Q(1), (7, 5): Q(2), (5, 3): Q(1),
        (4, 2): Q(1), (2, 0): Q(13, 2),
    }
    weights = {edge(k): v * scale for k, v in base.items()}
    alpha = beta = Q(0)

    circumference = sum(weights[edge(e)] for e in BLUE)
    red_sum = sum(weights[edge(e)] for e in RED)
    assert circumference == red_sum
    assert 2 * weights[F] <= circumference
    assert all(v >= 1 for v in weights.values())
    if require_c_interval:
        assert Q(20) <= circumference <= Q(32)

    # F=01 has the two singleton adjacent groups 07 and 12 on both tails.
    tail_lhs = 2 * (weights[edge((7, 0))] - 1) + 2 * (weights[edge((1, 2))] - 1)
    assert alpha + tail_lhs >= 13
    assert beta + tail_lhs >= 13

    # Blue-track replacement: each blue track is no longer than the unique
    # red-core path between its endpoints.
    red_path = [1, 2, 3, 4, 5, 6, 7, 0]
    position = {v: i for i, v in enumerate(red_path)}
    for u, v in BLUE:
        lo, hi = sorted((position[u], position[v]))
        replacement_length = sum(
            weights[edge((red_path[j], red_path[j + 1]))]
            for j in range(lo, hi)
        )
        assert weights[edge((u, v))] <= replacement_length

    # Quotient multigraph: red core plus blue tracks. The committed model
    # excludes the blue cycle and ambiguous common-pair 2-cycles.
    multiedges = []
    for u, v in RED:
        if edge((u, v)) != F:
            multiedges.append((u, v, "R", edge((u, v))))
    for u, v in BLUE:
        multiedges.append((u, v, "B", edge((u, v))))
    blue_ids = {i for i, item in enumerate(multiedges) if item[2] == "B"}

    cycle_count = 0
    for size in range(2, 9):
        for ids in combinations(range(len(multiedges)), size):
            if set(ids) == blue_ids:
                continue
            degree = [0] * 8
            adjacency = [[] for _ in range(8)]
            for i in ids:
                u, v, _, _ = multiedges[i]
                degree[u] += 1
                degree[v] += 1
                adjacency[u].append(v)
                adjacency[v].append(u)
            vertices = [v for v, d in enumerate(degree) if d]
            if len(vertices) < 2 or any(degree[v] != 2 for v in vertices):
                continue
            seen = {vertices[0]}
            stack = [vertices[0]]
            while stack:
                u = stack.pop()
                for v in adjacency[u]:
                    if v not in seen:
                        seen.add(v)
                        stack.append(v)
            if len(seen) != len(vertices):
                continue
            if size == 2:
                first, second = (multiedges[i] for i in ids)
                if first[3] == second[3] and first[2] != second[2]:
                    continue
            cycle_weight = sum(weights[multiedges[i][3]] for i in ids)
            assert cycle_weight <= circumference, (ids, cycle_weight, circumference)
            cycle_count += 1

    delta = alpha + beta - weights[F]
    return circumference, delta, cycle_count, tail_lhs


def main():
    c1, d1, n1, tail1 = check(Q(1), require_c_interval=True)
    c2, d2, n2, tail2 = check(Q(2))
    assert d1 == -16 and d2 == -32
    assert n1 == n2 and tail1 == 13 and tail2 == 30
    print(f"PASS: c={c1}, Delta={d1}, cycles_checked={n1}, tail_lhs={tail1}")
    print(f"PASS: scaled c={c2}, Delta={d2}, cycles_checked={n2}, tail_lhs={tail2}")
    print("Scaling t>=1 gives Delta=-16*t; without a circumference upper bound the LP is unbounded below.")


if __name__ == "__main__":
    main()
