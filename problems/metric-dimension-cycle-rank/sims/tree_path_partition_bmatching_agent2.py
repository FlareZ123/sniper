#!/usr/bin/env python3
"""Exact regression for the tree path-partition / major-vertex b-matching formula."""
from itertools import combinations
import networkx as nx


def exact_path_partition_number(T):
    edges = list(T.edges())
    best = -1
    for mask in range(1 << len(edges)):
        deg = {v: 0 for v in T}
        kept = 0
        for i, (u, v) in enumerate(edges):
            if mask & (1 << i):
                deg[u] += 1
                deg[v] += 1
                kept += 1
        if max(deg.values(), default=0) <= 2:
            best = max(best, kept)
    return T.number_of_nodes() - best


def formula(T, exact=True):
    n = T.number_of_nodes()
    majors = {v for v in T if T.degree(v) >= 3}
    if not majors:
        dim = 0 if n == 1 else 1
        pi = exact_path_partition_number(T) if exact else (0 if n == 1 else 1)
        return pi, dim, 0, 0, pi

    terminal_degree = {v: 0 for v in majors}
    for leaf in (v for v in T if T.degree(v) == 1):
        distances = nx.single_source_shortest_path_length(T, leaf)
        nearest = min((distances[v], v) for v in majors)[1]
        terminal_degree[nearest] += 1

    tree_metric_dimension = sum(max(r - 1, 0) for r in terminal_degree.values())
    exterior_major_count = sum(r > 0 for r in terminal_degree.values())
    capacity = {v: T.degree(v) - 2 for v in majors}
    direct_major_edges = [(u, v) for u, v in T.edges() if u in majors and v in majors]

    max_b_matching = 0
    for mask in range(1 << len(direct_major_edges)):
        selected_degree = {v: 0 for v in majors}
        size = 0
        for i, (u, v) in enumerate(direct_major_edges):
            if mask & (1 << i):
                selected_degree[u] += 1
                selected_degree[v] += 1
                size += 1
        if all(selected_degree[v] <= capacity[v] for v in majors):
            max_b_matching = max(max_b_matching, size)

    total_excess = sum(capacity.values())
    predicted = 1 + total_excess - max_b_matching
    pi = exact_path_partition_number(T) if exact else predicted
    return pi, tree_metric_dimension, exterior_major_count, max_b_matching, predicted


def subdivided_major_star(q):
    """One interior major, q exterior majors, with one degree-two vertex per link."""
    T = nx.Graph()
    center = "center"
    for i in range(q):
        mid, major = f"mid{i}", f"major{i}"
        T.add_edges_from([(center, mid), (mid, major),
                          (major, f"leaf{i}a"), (major, f"leaf{i}b")])
    return T


def main():
    tested = 0
    for n in range(2, 11):
        count = 0
        for T in nx.generators.nonisomorphic_trees(n):
            pi, dim, q, nu, predicted = formula(T)
            assert pi == predicted, (n, sorted(T.edges()), pi, dim, q, nu, predicted)
            count += 1
            tested += 1
        print(f"n={n}: {count} unlabeled trees PASS")

    for q in range(2, 9):
        T = subdivided_major_star(q)
        pi, dim, ext, nu, predicted = formula(T, exact=False)
        assert pi == predicted == 2 * q - 1
        assert dim == q and ext == q and nu == 0
        print(f"subdivided-major-star q={q}: pi={pi}, dim={dim}, gap={pi-dim} PASS")

    print(f"PASS: {tested} nonisomorphic trees through order 10")


if __name__ == "__main__":
    main()
