#!/usr/bin/env python3
"""Construct and exactly check the first two members of the replacement H_r family."""
from itertools import combinations


def construct(r):
    edges = set()
    labels = {}
    next_vertex = 0

    def vertex(label):
        nonlocal next_vertex
        value = next_vertex
        next_vertex += 1
        labels[value] = label
        return value

    def edge(u, v):
        edges.add(tuple(sorted((u, v))))

    base = [vertex(label) for label in ("C", "A", "B", "B", "A", "C")]
    for u, v in zip(base, base[1:]):
        edge(u, v)
    closing_paths = []

    def extend_c_leaf(leaf):
        parent = next(
            u if v == leaf else v
            for u, v in edges
            if u == leaf or v == leaf
        )
        b1, b2, a, c = [vertex(label) for label in ("B", "B", "A", "C")]
        for u, v in ((leaf, b1), (b1, b2), (b2, a), (a, c)):
            edge(u, v)
        closing_paths.append((parent, c))
        return c

    extend_c_leaf(base[0])
    extend_c_leaf(base[-1])
    parent = base[2]
    for _ in range(r):
        b, a, c = [vertex(label) for label in ("B", "A", "C")]
        for u, v in ((parent, b), (b, a), (a, c)):
            edge(u, v)
        extend_c_leaf(c)
        parent = b

    for root, leaf in closing_paths:
        edge(root, leaf)

    n = next_vertex
    adjacency = [0] * n
    for u, v in edges:
        adjacency[u] |= 1 << v
        adjacency[v] |= 1 << u
    return n, edges, adjacency, [x.bit_count() for x in adjacency]


def total_domination_number(n, adjacency):
    for size in range(1, n + 1):
        for chosen_vertices in combinations(range(n), size):
            chosen = sum(1 << v for v in chosen_vertices)
            if all(neighbors & chosen for neighbors in adjacency):
                return size
    raise AssertionError("no total dominating set")


def annihilation_number(degrees, m):
    total = answer = 0
    for degree in sorted(degrees):
        if total + degree > m:
            break
        total += degree
        answer += 1
    return answer


def main():
    for r in (0, 1):
        n, edges, adjacency, degrees = construct(r)
        m = len(edges)
        a = annihilation_number(degrees, m)
        gamma = total_domination_number(n, adjacency)
        assert (n, m, a, gamma) == (14 + 7 * r, 15 + 8 * r, 7 + 4 * r, 8 + 4 * r)
        assert min(degrees) == 2 and max(degrees) == 3
        assert degrees.count(2) == 12 + 5 * r
        assert degrees.count(3) == 2 + 2 * r
        print(f"r={r}: n={n}, m={m}, a={a}, gamma_t={gamma}, delta={min(degrees)}")
    print("PASS: the first two H_r graphs are noncycle delta-two equality examples.")


if __name__ == "__main__":
    main()
