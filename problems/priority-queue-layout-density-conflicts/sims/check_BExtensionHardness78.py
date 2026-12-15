#!/usr/bin/env python3
"""Exhaustive small-instance checks for the #BIS/list-colouring reduction."""
from itertools import product


def independent_count(n_left, n_right, edges):
    n = n_left + n_right
    return sum(
        1
        for mask in range(1 << n)
        if all(not ((mask >> u) & 1 and (mask >> v) & 1) for u, v in edges)
    )


def list_coloring_count(n_left, n_right, edges):
    count = 0
    for left_colors in product((0, 1), repeat=n_left):
        for right_colors in product((0, 2), repeat=n_right):
            colors = left_colors + right_colors
            if all(colors[u] != colors[v] for u, v in edges):
                count += 1
    return count


def connected(n_vertices, edges):
    adjacency = [[] for _ in range(n_vertices)]
    for u, v in edges:
        adjacency[u].append(v)
        adjacency[v].append(u)
    seen = {0}
    stack = [0]
    while stack:
        u = stack.pop()
        for v in adjacency[u]:
            if v not in seen:
                seen.add(v)
                stack.append(v)
    return len(seen) == n_vertices


def augmented_graph(n_left, n_right, edges):
    x = n_left + n_right
    y = x + 1
    augmented = list(edges) + [(x, y)]
    augmented += [(x, n_left + j) for j in range(n_right)]
    augmented += [(i, y) for i in range(n_left)]
    return n_left + 1, n_right + 1, augmented


for n_left, n_right in ((1, 1), (2, 2), (3, 2), (3, 3)):
    all_edges = [
        (i, n_left + j)
        for i in range(n_left)
        for j in range(n_right)
    ]
    tested = 0
    for mask in range(1 << len(all_edges)):
        edges = [e for k, e in enumerate(all_edges) if (mask >> k) & 1]
        independent = independent_count(n_left, n_right, edges)
        colourings = list_coloring_count(n_left, n_right, edges)
        if independent != colourings:
            raise AssertionError((n_left, n_right, mask, independent, colourings))
        nl2, nr2, augmented = augmented_graph(n_left, n_right, edges)
        augmented_count = independent_count(nl2, nr2, augmented)
        expected = independent + (1 << n_left) + (1 << n_right)
        if augmented_count != expected:
            raise AssertionError((n_left, n_right, mask, augmented_count, expected))
        if not connected(nl2 + nr2, augmented):
            raise AssertionError(("augmentation is not connected", n_left, n_right, mask))
        tested += 1
    print(f"PASS: {tested} bipartite graphs with parts {n_left}x{n_right}")
print("PASS: exact #BIS/list-colouring bijection and connected augmentation identity")
