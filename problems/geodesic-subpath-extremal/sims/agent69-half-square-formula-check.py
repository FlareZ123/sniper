#!/usr/bin/env python3
"""Exhaustive small-instance cross-check of the half-square path formula.

Enumerates every connected labelled half-square H on r <= 4 row vertices and
every multiset of s <= 5 nonempty clique supports covering E(H). For each
resulting bipartite graph, compares the row-path category formula with an
independent BFS shortest-path count. Also checks the relaxation q <= l*h.
No third-party packages are required.
"""
from collections import deque
from itertools import combinations_with_replacement
from math import comb, prod


def graph_from_mask(r, mask):
    adj = [set() for _ in range(r)]
    edge = 0
    for u in range(r):
        for v in range(u + 1, r):
            if (mask >> edge) & 1:
                adj[u].add(v)
                adj[v].add(u)
            edge += 1
    return adj


def distances(adj):
    result = []
    for root in range(len(adj)):
        d = [-1] * len(adj)
        d[root] = 0
        queue = deque([root])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if d[v] == -1:
                    d[v] = d[u] + 1
                    queue.append(v)
        result.append(d)
    return result


def connected(adj):
    return all(d >= 0 for d in distances(adj)[0])


def clique_supports(adj):
    r = len(adj)
    supports = []
    for mask in range(1, 1 << r):
        vertices = tuple(u for u in range(r) if (mask >> u) & 1)
        if all(v in adj[u] for i, u in enumerate(vertices)
               for v in vertices[i + 1:]):
            supports.append(vertices)
    return supports


def covers_half_square_edges(adj, supports):
    for u in range(len(adj)):
        for v in adj[u]:
            if u < v and not any(u in T and v in T for T in supports):
                return False
    return True


def shortest_row_paths(adj, dist):
    paths = []

    def extend(path, target):
        u = path[-1]
        if u == target:
            paths.append(tuple(path))
            return
        for v in sorted(adj[u]):
            if dist[v][target] + 1 == dist[u][target]:
                extend(path + [v], target)

    for u in range(len(adj)):
        for v in range(u + 1, len(adj)):
            extend([u], v)
    return paths


def half_square_formula(adj, supports):
    """Return (exact category formula, relaxed formula)."""
    r, s = len(adj), len(supports)
    dist = distances(adj)
    row_terms = 0
    for u in range(r):
        degree = sum(u in T for T in supports)
        row_terms += 1 + degree + comb(degree, 2)

    exact_paths = 0
    relaxed_paths = 0
    for path in shortest_row_paths(adj, dist):
        k = len(path)
        if k == 1:
            continue

        category = [-1] * s
        for i, (u, v) in enumerate(zip(path, path[1:])):
            for j, T in enumerate(supports):
                if u in T and v in T:
                    assert category[j] == -1, ("two internal categories", path, T)
                    category[j] = i

        left, right = [], []
        for j, T in enumerate(supports):
            if path[0] in T and all(dist[x][path[-1]] >= k - 1 for x in T):
                assert category[j] == -1, ("left/internal overlap", path, T)
                category[j] = k - 1
                left.append(j)
            if path[-1] in T and all(dist[x][path[0]] >= k - 1 for x in T):
                assert category[j] == -1, ("right/category overlap", path, T)
                category[j] = k
                right.append(j)

        counts = [sum(c == i for c in category) for i in range(k + 1)]
        compatible_pairs = sum(
            min(dist[x][y] for x in supports[i] for y in supports[j]) >= k - 1
            for i in left for j in right
        )
        internal_choices = prod(counts[:k - 1])
        exact_paths += internal_choices * (
            1 + counts[k - 1] + counts[k] + compatible_pairs
        )
        relaxed_paths += internal_choices * (
            1 + counts[k - 1]
        ) * (1 + counts[k])

    # The s column singletons and all row-singleton/incident-column paths.
    base = s + row_terms
    return base + exact_paths, base + relaxed_paths


def bfs_geodesic_score(adj, supports):
    """Independent BFS count on the actual bipartite graph."""
    r, s = len(adj), len(supports)
    n = r + s
    graph = [set() for _ in range(n)]
    for j, support in enumerate(supports):
        for u in support:
            graph[u].add(r + j)
            graph[r + j].add(u)

    total = n  # singleton paths
    for root in range(n):
        d = [-1] * n
        ways = [0] * n
        d[root] = 0
        ways[root] = 1
        queue = deque([root])
        while queue:
            u = queue.popleft()
            for v in graph[u]:
                if d[v] == -1:
                    d[v] = d[u] + 1
                    queue.append(v)
                if d[v] == d[u] + 1:
                    ways[v] += ways[u]
        assert all(x >= 0 for x in d), "constructed graph must be connected"
        for v in range(root + 1, n):
            total += ways[v]
    return total


def main():
    checked = 0
    for r in range(1, 5):
        edge_count = r * (r - 1) // 2
        for s in range(r, 6):
            split_count = 0
            for mask in range(1 << edge_count):
                H = graph_from_mask(r, mask)
                if not connected(H):
                    continue
                types = clique_supports(H)
                for choice in combinations_with_replacement(range(len(types)), s):
                    supports = [types[i] for i in choice]
                    if not covers_half_square_edges(H, supports):
                        continue
                    exact, relaxed = half_square_formula(H, supports)
                    bfs = bfs_geodesic_score(H, supports)
                    assert exact == bfs, (r, s, mask, supports, exact, bfs)
                    assert relaxed >= bfs, (r, s, mask, supports, relaxed, bfs)
                    checked += 1
                    split_count += 1
            print(f"PASS r={r} s={s}: {split_count} support multisets")
    print(f"PASS: {checked} connected support multisets; formula=BFS and relaxed>=BFS")


if __name__ == "__main__":
    main()
