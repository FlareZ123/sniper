#!/usr/bin/env python3
"""Independent explicit-graph check of the fixed-(n,d) triameter spectrum.

This is corroboration of an analytic theorem, not a proof by finite testing.
No nonstandard Python packages are required.
"""
from collections import deque
from itertools import combinations


def maximum(n, d):
    if d == 1:
        return 2 * n - 2
    q, r = divmod(n, d + 1)
    if q == 1:
        return 3 if r == 0 else 4 if r == 1 else 6
    return 6 * q - 5 + 2 * r if r <= 2 else 6 * q


def spectrum(n, d):
    if d == n - 1:
        return (3,)
    if d == n - 2:
        return (4,)
    return range(5, maximum(n, d) + 1)


def witness(n, d, p):
    if p <= 4:
        edges = list(combinations(range(n), 2))
        if p == 4:
            edges.remove((0, 1))
        return n, edges
    if p % 2:
        m = (p - 3) // 2
        edges = [(0, 1), (0, 2), (1, 2)]
        edges += [(0 if j == 1 else j + 1, j + 2) for j in range(1, m + 1)]
        w = [1] * (m + 3)
        if d >= 2:
            if p == 5:
                w[0] = d
            else:
                q = (p + 5) // 6
                w[0] = d - 1
                w[m + 1] = d  # tip-index t=2
                for t in range(5, 3 * q - 3, 3):
                    w[m + 3 - t] = d - 1
        pad_at = 1  # A triangle root not adjacent to the fixed degree-d tip.
    else:
        m = (p - 4) // 2
        edges = [(0, 1), (0, 2)]
        edges += [(0 if j == 1 else j + 1, j + 2) for j in range(1, m + 1)]
        w = [1] * (m + 3)
        if d >= 2:
            w[0] = d
            if p >= 8:
                q = (p + 5) // 6
                w[m + 1] = d
                for t in range(5, 3 * q - 3, 3):
                    w[m + 3 - t] = d - 1
        pad_at = 1  # The other short leaf still has degree d.
    assert min(w) >= 1
    assert sum(w) <= n, (n, d, p, w)
    w[pad_at] += n - sum(w)
    bags, next_vertex = [], 0
    for size in w:
        bags.append(list(range(next_vertex, next_vertex + size)))
        next_vertex += size
    expanded = []
    for bag in bags:
        expanded.extend(combinations(bag, 2))
    for i, j in edges:
        expanded.extend((a, b) for a in bags[i] for b in bags[j])
    return n, expanded


def invariants(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        assert u != v
        adj[u].add(v)
        adj[v].add(u)
    distances = []
    for start in range(n):
        dist = [-1] * n
        dist[start] = 0
        queue = deque([start])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if dist[v] == -1:
                    dist[v] = dist[u] + 1
                    queue.append(v)
        assert min(dist) >= 0
        distances.append(dist)
    triameter = max(distances[a][b] + distances[a][c] + distances[b][c]
                    for a, b, c in combinations(range(n), 3))
    return min(map(len, adj)), triameter


def main():
    count = 0
    for n in range(3, 25):
        for d in range(1, n):
            for p in spectrum(n, d):
                g = witness(n, d, p)
                assert invariants(*g) == (d, p), (n, d, p)
                count += 1
    print(f"PASS: {count} explicit graphs, all proposed triameters at every (n,d) through n=24")


if __name__ == "__main__":
    main()
