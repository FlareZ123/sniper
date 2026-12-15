#!/usr/bin/env python3
"""Finite regression checks for the prime H-free families T_n and Q_n."""
from itertools import combinations


def add_edge(adj, u, v):
    assert u != v
    adj.add((min(u, v), max(u, v)))


def adjacent(adj, u, v):
    return (min(u, v), max(u, v)) in adj


def is_module(vertices, adj, subset):
    outside = set(vertices) - set(subset)
    for z in outside:
        profile = {adjacent(adj, z, v) for v in subset}
        if len(profile) > 1:
            return False
    return True


def connected(vertices, adj):
    seen = {next(iter(vertices))}
    frontier = list(seen)
    while frontier:
        u = frontier.pop()
        for v in vertices:
            if v not in seen and adjacent(adj, u, v):
                seen.add(v)
                frontier.append(v)
    return seen == set(vertices)


def subdivided_star(n):
    # c=0, x_i=1+i, y_i=1+n+i
    vertices = set(range(2 * n + 1))
    adj = set()
    for i in range(n):
        add_edge(adj, 0, 1 + i)
        add_edge(adj, 1 + i, 1 + n + i)
    return vertices, adj


def line_k2n(n):
    # A_i=i and B_i=n+i; A and B are cliques with a perfect matching.
    vertices = set(range(2 * n))
    adj = set()
    for i, j in combinations(range(n), 2):
        add_edge(adj, i, j)
        add_edge(adj, n + i, n + j)
    for i in range(n):
        add_edge(adj, i, n + i)
    return vertices, adj


def verify_prime(vertices, adj):
    ordered = sorted(vertices)
    for size in range(2, len(vertices)):
        for subset in combinations(ordered, size):
            if is_module(vertices, adj, subset):
                raise AssertionError(("nontrivial module", subset))


def main():
    for n in range(3, 8):
        t_vertices, t_adj = subdivided_star(n)
        q_vertices, q_adj = line_k2n(n)
        assert len(t_vertices) == 2 * n + 1
        assert len(t_adj) == 2 * n
        assert connected(t_vertices, t_adj)
        assert len(q_vertices) == 2 * n
        assert len(q_adj) == n * (n - 1) + n
        assert connected(q_vertices, q_adj)
        verify_prime(t_vertices, t_adj)
        verify_prime(q_vertices, q_adj)
        for subset in combinations(sorted(q_vertices), 5):
            in_a = sum(v < n for v in subset)
            assert in_a >= 3 or 5 - in_a >= 3
            if in_a >= 3:
                triangle = [v for v in subset if v < n][:3]
            else:
                triangle = [v for v in subset if v >= n][:3]
            assert all(adjacent(q_adj, u, v) for u, v in combinations(triangle, 2))
    print("PASS: T_n and Q_n are connected and prime for n=3..7")
    print("PASS: every five-vertex induced subgraph of Q_n contains a triangle for n=3..7")


if __name__ == "__main__":
    main()
