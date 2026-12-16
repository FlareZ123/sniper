#!/usr/bin/env python3
"""Independent exact checks for Agent 5's connected equality classification.

This checker only corroborates the local path-opening and theta calculations;
the unrestricted classification is proved analytically in the accompanying
review. It uses exhaustive subset search, with no floating-point arithmetic.
"""
from itertools import combinations, product


def total_domination_number(n, edges):
    adj = [0] * n
    for u, v in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    if any(x == 0 for x in adj):
        raise ValueError("graph has an isolated vertex")
    for k in range(1, n + 1):
        for vertices in combinations(range(n), k):
            chosen = sum(1 << v for v in vertices)
            if all(neighbors & chosen for neighbors in adj):
                return k
    raise AssertionError("no total dominating set")


def annihilation_number(n, edges):
    degrees = [0] * n
    for u, v in edges:
        degrees[u] += 1
        degrees[v] += 1
    budget = len(edges)
    total = 0
    answer = 0
    for degree in sorted(degrees):
        if total + degree > budget:
            break
        total += degree
        answer += 1
    return answer


def fixed_boundary_cost(t, root_selected, outside_selected, cycle):
    """Minimum selected vertices off the root for a 4t+2 path/cycle gadget."""
    order = 4 * t + 2
    edges = [(i, i + 1) for i in range(order - 1)]
    if cycle:
        edges.append((0, order - 1))
    adjacency = [0] * order
    for u, v in edges:
        adjacency[u] |= 1 << v
        adjacency[v] |= 1 << u
    best = order + 1
    for chosen in range(1 << order):
        if bool(chosen & 1) != bool(root_selected):
            continue
        valid = True
        for vertex in range(order):
            neighbors = adjacency[vertex] & chosen
            if vertex == 0 and outside_selected:
                neighbors |= 1 << order
            if not neighbors:
                valid = False
                break
        if valid:
            best = min(best, chosen.bit_count() - root_selected)
    return best


def theta_graph(lengths):
    edges = []
    next_vertex = 2
    for length in lengths:
        previous = 0
        for _ in range(1, length):
            vertex = next_vertex
            next_vertex += 1
            edges.append((previous, vertex))
            previous = vertex
        edges.append((previous, 1))
    return next_vertex, edges


def main():
    path_cases = 0
    for t in range(1, 5):
        for root, outside in product((0, 1), repeat=2):
            expected = 2 * t + 2 - root - outside
            path_cost = fixed_boundary_cost(t, root, outside, cycle=False)
            cycle_cost = fixed_boundary_cost(t, root, outside, cycle=True)
            assert path_cost == cycle_cost == expected, (
                t, root, outside, path_cost, cycle_cost, expected
            )
            path_cases += 1

    theta_cases = 0
    for parameters in product(range(2), repeat=3):
        lengths = [4 * t + 1 for t in parameters]
        if lengths.count(1) <= 1:
            n, edges = theta_graph(lengths)
            assert total_domination_number(n, edges) == annihilation_number(n, edges) + 1
            theta_cases += 1

        lengths = [4 * t + 3 for t in parameters]
        n, edges = theta_graph(lengths)
        assert total_domination_number(n, edges) <= annihilation_number(n, edges)
        theta_cases += 1

    print(
        f"PASS: {path_cases} fixed-boundary path/cycle cases; "
        f"{theta_cases} exact theta instances."
    )


if __name__ == "__main__":
    main()
