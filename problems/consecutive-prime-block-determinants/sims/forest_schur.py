#!/usr/bin/env python3
"""Exact half-span Schur reduction for consecutive-prime divisibility matrices.

Input JSON: {"primes": [...], "effective_orders": [...]}
The input p_j values must be actual primes; the effective orders h_j must be
positive even divisors of p_j - 1. Primality and exact multiplicative-order
values are trusted inputs, not recomputed by this reducer.
The program removes h_j > W columns, splits the active set at W/2,
and either detects a high-only cycle (determinant 0) or computes the
integer Schur complement on the low-order core by one forest traversal.
"""
from __future__ import annotations

import argparse
import json
import math
import sys
from collections import deque


def bareiss_det(matrix: list[list[int]]) -> int:
    """Fraction-free exact determinant; det([])=1."""
    n = len(matrix)
    if n == 0:
        return 1
    if any(len(row) != n for row in matrix):
        raise ValueError("determinant input must be square")
    a = [row[:] for row in matrix]
    sign = 1
    previous = 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot_row = next((r for r in range(k + 1, n) if a[r][k]), None)
            if pivot_row is None:
                return 0
            a[k], a[pivot_row] = a[pivot_row], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * pivot - a[i][k] * a[k][j]
                if numerator % previous:
                    raise ArithmeticError("Bareiss division was not exact")
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = pivot
    return sign * a[n - 1][n - 1]


def build_active_graph(primes: list[int], orders: list[int]):
    if len(primes) != len(orders) or not primes:
        raise ValueError("primes and effective_orders must have equal nonzero length")
    if any(primes[i] >= primes[i + 1] for i in range(len(primes) - 1)):
        raise ValueError("primes must be strictly increasing")
    for p, h in zip(primes, orders):
        if h <= 0 or h % 2 or (p - 1) % h:
            raise ValueError(f"effective order {h} must be a positive even divisor of {p-1}")

    width = primes[-1] - primes[0]
    active = [i for i, h in enumerate(orders) if h <= width]
    active_set = set(active)
    low = [i for i in active if 2 * orders[i] <= width]
    high = [i for i in active if 2 * orders[i] > width]
    low_set, high_set = set(low), set(high)
    index = {p: i for i, p in enumerate(primes)}

    outgoing = {i: [] for i in active}
    incoming = {i: [] for i in active}
    for j in active:
        h = orders[j]
        for k in range(1, width // h + 1):
            for source_prime in (primes[j] - k * h, primes[j] + k * h):
                i = index.get(source_prime)
                if i is not None and i in active_set:
                    outgoing[i].append(j)
                    incoming[j].append(i)

    for j in active:
        if len(incoming[j]) > width // orders[j]:
            raise AssertionError(f"target {j} exceeds the interval indegree bound")
    for j in high:
        if len(incoming[j]) > 1:
            raise AssertionError(f"high target {j} has multiple predecessors")
    return width, active, low, high, outgoing, incoming


def reduce_block(primes: list[int], orders: list[int]) -> dict:
    width, active, low, high, outgoing, incoming = build_active_graph(primes, orders)
    low_pos = {v: i for i, v in enumerate(low)}
    high_set = set(high)
    indegree = {v: sum(1 for u in incoming[v] if u in high_set) for v in high}
    queue = deque(v for v in high if indegree[v] == 0)
    topo = []
    while queue:
        u = queue.popleft()
        topo.append(u)
        for v in outgoing[u]:
            if v in high_set:
                indegree[v] -= 1
                if indegree[v] == 0:
                    queue.append(v)

    if len(topo) != len(high):
        return {
            "status": "high_cycle",
            "determinant": 0,
            "width": width,
            "active_indices": active,
            "low_indices": low,
            "high_indices": high,
            "indegrees": {str(k): len(incoming[k]) for k in active},
            "indegree_bounds": {str(k): width // orders[k] for k in active},
            "K": None,
        }

    root: dict[int, int | None] = {}
    depth: dict[int, int] = {}
    for y in topo:
        parents = incoming[y]
        parent = parents[0] if parents else None
        if parent is None:
            root[y], depth[y] = None, 0
        elif parent in low_set:
            root[y], depth[y] = parent, 1
        else:
            root[y] = root[parent]
            depth[y] = depth[parent] + 1 if root[y] is not None else 0

    k_matrix = [[int(i == j) for j in range(len(low))] for i in range(len(low))]
    for u in low:
        for v in outgoing[u]:
            if v in low_set:
                k_matrix[low_pos[u]][low_pos[v]] += 1
    for y in high:
        u = root[y]
        if u is None:
            continue
        contribution = -1 if depth[y] % 2 else 1
        for v in outgoing[y]:
            if v in low_set:
                k_matrix[low_pos[u]][low_pos[v]] += contribution

    # Every segment z -> x -> y with x,y high has a gcd divisor of its
    # same-half endpoint gap, and satisfies the exact lcm lower bound.
    two_edge_constraints = []
    for x in high:
        parents = incoming[x]
        if not parents:
            continue
        z = parents[0]  # z may be low or high
        for y in outgoing[x]:
            if y not in high_set:
                continue
            g = math.gcd(orders[x], orders[y])
            gap = abs(primes[z] - primes[y])
            if gap == 0 or gap % g:
                raise AssertionError("two-edge gcd does not divide endpoint gap")
            if not (width * width < 4 * g * (primes[x] - 1)):
                raise AssertionError("two-edge gcd lower bound failed")
            two_edge_constraints.append({
                "source": z, "middle": x, "target": y,
                "gcd": g, "endpoint_gap": gap,
                "lower_bound_holds": True,
            })

    determinant = bareiss_det(k_matrix)
    return {
        "status": "acyclic_high_forest",
        "determinant": determinant,
        "width": width,
        "active_indices": active,
        "low_indices": low,
        "high_indices": high,
        "indegrees": {str(k): len(incoming[k]) for k in active},
        "indegree_bounds": {str(k): width // orders[k] for k in active},
        "K": k_matrix,
        "roots": {str(k): root[k] for k in high},
        "depths": {str(k): depth[k] for k in high},
        "two_edge_constraints": two_edge_constraints,
        "high_outdegrees": {
            str(k): sum(1 for v in outgoing[k] if v in high_set) for k in high
        },
    }


def full_active_det(primes: list[int], orders: list[int]) -> int:
    """Reference determinant of the active principal submatrix, for tests."""
    _, active, _, _, outgoing, _ = build_active_graph(primes, orders)
    pos = {v: i for i, v in enumerate(active)}
    matrix = [[int(i == j) for j in range(len(active))] for i in range(len(active))]
    for u in active:
        for v in outgoing[u]:
            matrix[pos[u]][pos[v]] += 1
    return bareiss_det(matrix)


def self_test() -> None:
    # Synthetic divisibility labels test the graph algebra, not exact ord_p(2).
    # A low->high->low path cancels a direct low->low edge in K.
    p, h = [7, 11, 13, 17], [6, 2, 4, 16]
    result = reduce_block(p, h)
    assert result["status"] == "acyclic_high_forest"
    assert result["K"] == [[1, 0], [0, 1]]
    assert result["determinant"] == full_active_det(p, h) == 1

    # A low-rooted high tree of depth two has alternating exits that cancel.
    p, h = [37, 49, 73], [36, 2, 24]
    result = reduce_block(p, h)
    assert result["status"] == "acyclic_high_forest"
    assert result["two_edge_constraints"] == [{
        "source": 1, "middle": 2, "target": 0,
        "gcd": 12, "endpoint_gap": 12, "lower_bound_holds": True,
    }]
    assert result["determinant"] == full_active_det(p, h) == 1

    # A high-only two-cycle forces determinant zero.
    p, h = [7, 11, 13], [6, 2, 6]
    result = reduce_block(p, h)
    assert result["status"] == "high_cycle"
    assert result["determinant"] == full_active_det(p, h) == 0

    # An empty low-order core with an acyclic high graph has determinant one.
    p, h = [7, 11, 13], [6, 10, 12]
    result = reduce_block(p, h)
    assert result["low_indices"] == []
    assert result["determinant"] == full_active_det(p, h) == 1

    assert bareiss_det([]) == 1
    assert bareiss_det([[0, 1], [1, 0]]) == -1


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        self_test()
        print("self-test: PASS")
        return
    data = json.load(sys.stdin)
    result = reduce_block(data["primes"], data["effective_orders"])
    print(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    main()
