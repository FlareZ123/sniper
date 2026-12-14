#!/usr/bin/env python3
"""Exact Agent89 replay of the order-20 two-theta-plus-triangle fixture.

Run from repository root:
  python3 agents/agent89/discovery/cap20_two_theta_fixture.py

The source catalog is imported directly, so the membership check exercises the
pinned cap20_catalog.free_eleven generator rather than a reimplementation.
"""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
SIMS = ROOT / "problems/nonbacktracking-stationary-hitting/sims/cap20_agent57"
sys.path.insert(0, str(SIMS))
import cap20_catalog as catalog

N = 20
ROOT_VERTEX = 0
A = set(range(9))
B = set(range(9, 20))
# Missing graph on the 11-shore: two K4-e theta components and a triangle.
F11 = set()
for block in (range(9, 13), range(13, 17)):
    block = list(block)
    for u, v in combinations(block, 2):
        if (u, v) not in ((block[0], block[1]),):
            F11.add((u, v))
for u, v in combinations(range(17, 20), 2):
    F11.add((u, v))
F11 = {tuple(sorted(e)) for e in F11}
# The two degree-3 vertices in each K4-e component receive one cut edge.
CROSS = {(1, 11), (2, 12), (3, 15), (4, 16)}
F9 = {(0, v) for v in range(1, 5)}
MISSING = F9 | F11
EDGES = []
for u, v in combinations(range(N), 2):
    if u in A and v in B:
        if (u, v) in CROSS:
            EDGES.append((u, v))
    elif (u, v) not in MISSING:
        EDGES.append((u, v))

def degrees(n, edges):
    d = [0] * n
    for u, v in edges:
        d[u] += 1
        d[v] += 1
    return d

def connected(n, edges):
    adj = [[] for _ in range(n)]
    for u, v in edges:
        adj[u].append(v)
        adj[v].append(u)
    seen = {0}
    todo = [0]
    while todo:
        u = todo.pop()
        for v in adj[u]:
            if v not in seen:
                seen.add(v)
                todo.append(v)
    return len(seen) == n

def solve(M, b):
    M = [list(map(F, row)) + [F(x)] for row, x in zip(M, b)]
    n = len(b)
    for c in range(n):
        p = next(i for i in range(c, n) if M[i][c])
        M[c], M[p] = M[p], M[c]
        q = M[c][c]
        M[c] = [x / q for x in M[c]]
        for i in range(n):
            if i == c:
                continue
            q = M[i][c]
            if q:
                M[i] = [x - q * y for x, y in zip(M[i], M[c])]
    return [M[i][-1] for i in range(n)]

def target_currents(target, modified):
    ids = [i for i in range(N) if i != target]
    ix = {v: i for i, v in enumerate(ids)}
    G = [[F(0) for _ in ids] for _ in ids]
    for u, v in EDGES:
        w = F(6, 7) if modified and target in (u, v) else F(1)
        if u != target:
            G[ix[u]][ix[u]] += w
        if v != target:
            G[ix[v]][ix[v]] += w
        if u != target and v != target:
            G[ix[u]][ix[v]] -= w
            G[ix[v]][ix[u]] -= w
    rhs = [F(0) for _ in ids]
    rhs[ix[ROOT_VERTEX]] = F(1)
    potential = solve(G, rhs)
    values = []
    for u, v in EDGES:
        if target in (u, v):
            other = v if u == target else u
            w = F(6, 7) if modified else F(1)
            values.append(w * potential[ix[other]])
    return values

# The exact source generator must include the disconnected missing graph.
target_sig = catalog.canonical(11, F11)[1]
candidates = catalog.free_eleven(4)
assert any(catalog.canonical(11, E)[1] == target_sig
           and sorted(ds) == [0] * 7 + [1] * 4
           for E, ds in candidates)

assert len(F11) == 13
assert sorted(degrees(11, F11)) == [2] * 7 + [3] * 4
assert len(EDGES) == 78
assert degrees(N, EDGES) == [4] + [8] * 19
assert connected(N, EDGES)
assert sum(1 for u, v in EDGES if (u in A) != (v in A)) == 4

Jcross = F(0)
J0 = F(0)
for target in range(1, N):
    original = target_currents(target, False)
    modified = target_currents(target, True)
    Jcross += sum(x * y for x, y in zip(original, modified))
    J0 += sum(x * x for x in original)

T = F(19) * F(1674427, 8769900) - F(2) * F(4172173, 26309700)
assert Jcross == F(8890167115206232620097271,
                   3217073576970060910694592)
assert J0 == F(6499295065897, 2312893472400)
assert T == F(87097993, 26309700)
assert Jcross <= J0 < T
print("PASS: generator contains the two-theta-plus-triangle missing graph")
print("degrees:", degrees(N, EDGES), "edges:", len(EDGES), "cut:", 4)
print("Jcross:", Jcross)
print("J0:", J0)
print("target:", T)
print("strict margin:", T - Jcross)
