"""Exact graph enumeration, not polynomial evaluation. Python 3 standard library."""
from itertools import combinations

L = [(2, 2), (2, 3), (2, 3), (2, 3), (3, 3)]
edges = []
n = len(L) + 1
for i, ab in enumerate(L):
    for length in ab:
        u = i
        for _ in range(length - 1):
            edges.append((u, n))
            u = n
            n += 1
        edges.append((u, i + 1))
edges.append((len(L), 0))
m = len(edges)
assert (n, m) == (21, 26)
assert len({frozenset(e) for e in edges}) == m
assert all(u != v for u, v in edges)
r = m - n + 1
A, B = [0] * (r + 1), [0] * (r + 1)
for k in range(r + 1):
    for D in combinations(range(m), k):
        parent = list(range(n))
        deleted = set(D)
        def root(v):
            while parent[v] != v:
                v = parent[v]
            return v
        for j, (u, v) in enumerate(edges):
            if j not in deleted:
                parent[root(u)] = root(v)
        if len({root(v) for v in range(n)}) == 1:
            (B if m - 1 in deleted else A)[k] += 1
assert A == [1, 25, 280, 1850, 7607, 17945, 18300]
assert B == [0, 1, 25, 249, 1235, 3050, 3000]
levels = [a + b for a, b in zip(A, B)]
assert B[5] + A[6] == 21350 > max(levels) == 21300
print("n,m:", n, m, "A:", A, "B:", B, "levels:", levels,
      "antichain:", B[5] + A[6])
