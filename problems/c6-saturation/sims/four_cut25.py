#!/usr/bin/env python3
"""Literal checks used by nonadjacent-four-cut-agent25.md; no rank census."""
from itertools import combinations

def graph(n, edges):
    g = [set() for _ in range(n)]
    for a,b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b and b not in g[a]
        g[a].add(b); g[b].add(a)
    return g

def endpoints(g, start, length):
    out = set()
    def dfs(v, visited, remaining):
        if not remaining:
            out.add(v)
            return
        for w in g[v] - visited:
            dfs(w, visited | {w}, remaining-1)
    dfs(start, {start}, length)
    return out

def saturated(g):
    return all(endpoints(g, u, 5) == set(range(len(g))) - {u} - g[u]
               for u in range(len(g)))

def connected(g, omit=None):
    nodes = set(range(len(g))) - ({omit} if omit is not None else set())
    seen = {min(nodes)}
    todo = list(seen)
    while todo:
        for v in g[todo.pop()] & nodes - seen:
            seen.add(v); todo.append(v)
    return seen == nodes

W = graph(11, [(0,1),(0,2),(0,5),(1,3),(2,3),(2,4),(2,9),
               (3,5),(4,6),(5,7),(5,10),(6,8),(7,9),(8,10)])
assert sum(map(len,W))//2 == 14 and saturated(W)
assert all(not (W[u] & W[v]) for u in range(11) for v in W[u])
missing = [sorted(set(range(11)) - {u} - endpoints(W,u,4)) for u in range(11)]
assert all(len(row) >= 2 for row in missing), missing
print("W: saturated, triangle-free, missing four-path counts:", list(map(len, missing)))

edges = [(0,2),(0,3),(0,4),(0,5),(1,6),(1,7),(2,3),(2,4),(2,5),
         (3,4),(3,5),(4,5),(4,6),(4,7),(6,7)]
H = graph(8, edges)
G = graph(11, edges+[(0,8),(8,9),(9,10),(10,1)])
assert saturated(G) and all(connected(G,u) for u in range(11))
assert connected(H) and not connected(H,4) and not saturated(H)
I = {a for a in H[0] if a not in endpoints(H,1,5)}
J = {b for b in H[1] if b not in endpoints(H,0,5)}
assert I == {4} and J == set(), (I,J)
assert 3*(len(edges)-8+1)-8 == 16
print("High-defect cut example: D=16, I={4}, J=empty")
print("PASS")
