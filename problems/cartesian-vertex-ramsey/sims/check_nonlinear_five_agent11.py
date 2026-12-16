#!/usr/bin/env python3
"""Exhaustive exact C6 certificate for the explicit C_3^5 coloring."""
from itertools import product

ROWS = (
    "100011101011001110110110001",
    "011101010100110011101010101",
    "001100110101010001010101010",
    "011101010100110011101010101",
    "100011101011001110110100001",
    "110010001010101100001011110",
    "110010001010101100001001110",
    "001100110101010001010101010",
    "011101010100110011101010101",
)
B = "".join(ROWS)
m, n = 3, 5
N = m ** n
assert len(B) == N and set(B) == {"0", "1"}
adj = []
for x in range(N):
    neighbors = set()
    for i in range(n):
        k = m ** i
        a = (x // k) % m
        for d in (-1, 1):
            neighbors.add(x + ((a + d) % m - a) * k)
    adj.append(neighbors)
cycles = set()
def dfs(s, path):
    if len(path) == 6:
        if s in adj[path[-1]]:
            cycles.add(tuple(sorted(path)))
        return
    for v in adj[path[-1]]:
        if v > s and v not in path:
            dfs(s, path + [v])
for s in range(N):
    dfs(s, [s])
assert len(cycles) == 51840
assert all(len({B[v] for v in c}) == 2 for c in cycles)
assert B.count("1") == 123
lines = 0
for i in range(n):
    k = m ** i
    for x in range(N):
        if (x // k) % m == 0:
            assert len({B[x + a*k] for a in range(m)}) == 2
            lines += 1
assert lines == 405
print("PASS: 243 vertices, 51840 distinct C6 vertex supports, 405 nonconstant triangles")
