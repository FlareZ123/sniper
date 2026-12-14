#!/usr/bin/env python3
"""Finite checks for the one-layer profile-swap involution."""
from itertools import product


def construct(core, twin, tuft):
    clusters = []
    next_vertex = 0
    for v in range(len(core)):
        size = twin.get(v, 0) + 1
        clusters.append(list(range(next_vertex, next_vertex + size)))
        next_vertex += size
    adj = [set() for _ in range(next_vertex)]

    def edge(a, b):
        adj[a].add(b)
        adj[b].add(a)

    for v, cluster in enumerate(clusters):
        for i, a in enumerate(cluster):
            for b in cluster[i + 1:]:
                edge(a, b)
        for w in core[v]:
            if v < w:
                for a in cluster:
                    for b in clusters[w]:
                        edge(a, b)

    for v, count in tuft.items():
        root = clusters[v][0]
        for _ in range(count):
            leaf = len(adj)
            adj.append(set())
            edge(root, leaf)
    return adj


def statistics(adj):
    n = len(adj)
    closed = [adj[v] | {v} for v in range(n)]
    sibling = max(sum(closed[u] == closed[v] for u in range(n)) - 1
                  for v in range(n))
    leaves = [v for v in range(n) if len(adj[v]) == 1]
    tuft = max(sum(leaf in adj[v] for leaf in leaves)
               for v in range(n))
    return sibling, tuft


def main():
    c4 = [{1, 3}, {0, 2}, {1, 3}, {0, 2}]
    # Per vertex: no decoration, twin expansion of 1 or 2, or tuft of 1 or 2.
    choices = (None, ("S", 1), ("S", 2), ("T", 1), ("T", 2))
    checked = 0
    for assignment in product(choices, repeat=4):
        twin = {v: item[1] for v, item in enumerate(assignment)
                if item and item[0] == "S"}
        tuft = {v: item[1] for v, item in enumerate(assignment)
                if item and item[0] == "T"}
        graph = construct(c4, twin, tuft)
        swapped = construct(c4, tuft, twin)
        want = (max(twin.values(), default=0), max(tuft.values(), default=0))
        assert statistics(graph) == want, (assignment, statistics(graph), want)
        assert statistics(swapped) == (want[1], want[0]), assignment
        assert len(graph) == len(swapped), assignment
        checked += 1
    print(f"verified {checked} disjoint-profile assignments on C4")


if __name__ == "__main__":
    main()
