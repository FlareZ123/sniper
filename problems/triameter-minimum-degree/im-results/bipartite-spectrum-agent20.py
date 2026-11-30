#!/usr/bin/env python3
"""Direct checks of new bipartite spectrum witnesses; standard library only."""
from collections import deque
from itertools import combinations


def threshold(L, d):
    assert L >= 3 and d >= 1
    if d == 1:
        return L + 1
    if L == 3:
        return max(2 * d, d + 3)
    if d == 2:
        return L + 3
    h, s = divmod(L, 4)
    return (2 * h * d + 3, (2 * h + 1) * d + 2,
            (2 * h + 2) * d, (2 * h + 2) * d + 1)[s]


def witness(L, d, extra=0):
    m = L - 2
    w = [1] * (m + 3)
    w[0] = d
    edges = [(0, 1), (0, 2)]
    edges += [(0 if j == 1 else j + 1, j + 2)
              for j in range(1, m + 1)]
    if d >= 2:
        for t in range(1, m + 1):
            v = m + 3 - t
            if t == 2:
                w[v] = d
            elif t >= 3 and t % 4 in (2, 3):
                w[v] = d - 1
    w[1] += max(0, d - (w[1] + w[2] + w[3]))
    assert sum(w) == threshold(L, d), (L, d, w)
    w[1] += extra
    bags, n = [], 0
    for weight in w:
        bags.append(list(range(n, n + weight)))
        n += weight
    adj = [set() for _ in range(n)]
    for u, v in edges:
        for a in bags[u]:
            for b in bags[v]:
                adj[a].add(b)
                adj[b].add(a)
    return adj


def invariants(adj):
    n = len(adj)
    color = [-1] * n
    color[0] = 0
    queue = deque([0])
    while queue:
        u = queue.popleft()
        for v in adj[u]:
            if color[v] < 0:
                color[v] = 1 - color[u]
                queue.append(v)
            else:
                assert color[v] != color[u]
    assert min(color) >= 0
    dist = []
    for start in range(n):
        row = [-1] * n
        row[start] = 0
        queue = deque([start])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if row[v] < 0:
                    row[v] = row[u] + 1
                    queue.append(v)
        dist.append(row)
    tri = max(dist[a][b] + dist[b][c] + dist[c][a]
              for a, b, c in combinations(range(n), 3))
    return min(map(len, adj)), tri


def main():
    count = 0
    for L in range(3, 11):
        for d in (1, 2, 3, 6):
            for extra in (0, 1, 7):
                adj = witness(L, d, extra)
                assert len(adj) == threshold(L, d) + extra
                assert invariants(adj) == (d, 2 * L), (L, d, extra)
                count += 1
    print(f"PASS: {count} explicit bipartite witnesses; exact degree and global triameter, including padding")


if __name__ == '__main__':
    main()
