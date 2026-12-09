#!/usr/bin/env python3
"""Exhaustively enumerate connected simple Eulerian graphs with an even edge
count through seven vertices and count two-edge cuts whose two sides each
have at least three vertices and an even number of internal edges.

Eulerian subgraphs of K_n are enumerated exactly once by choosing all
non-star edges and uniquely filling the star edges to make every non-root
vertex even. This is finite corroboration of the local two-cut estimates,
not a proof for arbitrary order.
"""
from itertools import combinations


def eulerian_graphs(n):
    edges = list(combinations(range(n), 2))
    star = {(0, i) for i in range(1, n)}
    free_edges = [e for e in edges if e not in star]
    for mask in range(1 << len(free_edges)):
        parity = [0] * n
        chosen = []
        for j, (u, v) in enumerate(free_edges):
            if mask >> j & 1:
                chosen.append((u, v))
                parity[u] ^= 1
                parity[v] ^= 1
        for i in range(1, n):
            if parity[i]:
                chosen.append((0, i))
                parity[0] ^= 1
                parity[i] ^= 1
        assert not any(parity)
        if len(chosen) % 2 == 0:
            yield chosen


def components(n, edges, removed=frozenset()):
    adj = [[] for _ in range(n)]
    for j, (u, v) in enumerate(edges):
        if j not in removed:
            adj[u].append(v)
            adj[v].append(u)
    labels = [-1] * n
    groups = []
    for start in range(n):
        if labels[start] >= 0:
            continue
        label = len(groups)
        stack = [start]
        labels[start] = label
        group = []
        while stack:
            u = stack.pop()
            group.append(u)
            for v in adj[u]:
                if labels[v] < 0:
                    labels[v] = label
                    stack.append(v)
        groups.append(group)
    return labels, groups


def valid_two_cuts(n, edges):
    labels, groups = components(n, edges)
    if len(groups) != 1:
        return 0
    count = 0
    for i, j in combinations(range(len(edges)), 2):
        labels, groups = components(n, edges, frozenset((i, j)))
        if len(groups) != 2 or min(map(len, groups)) < 3:
            continue
        internal = [0, 0]
        for k, (u, v) in enumerate(edges):
            if k in (i, j):
                continue
            if labels[u] == labels[v]:
                internal[labels[u]] += 1
        if internal[0] % 2 == 0 and internal[1] % 2 == 0:
            count += 1
    return count


def main():
    for n in range(3, 8):
        connected = 0
        histogram = {}
        for edges in eulerian_graphs(n):
            _, groups = components(n, edges)
            if len(groups) != 1:
                continue
            connected += 1
            cuts = valid_two_cuts(n, edges)
            histogram[cuts] = histogram.get(cuts, 0) + 1
            assert (cuts + 1) * 3**n <= 4**n

        maximum = max(histogram, default=0)
        print(f"n={n}: connected even-edge Eulerian graphs={connected}; "
              f"max valid cuts={maximum}; histogram={dict(sorted(histogram.items()))}")


if __name__ == "__main__":
    main()
