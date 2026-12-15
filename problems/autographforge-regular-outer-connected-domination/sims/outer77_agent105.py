#!/usr/bin/env python3
"""Independent exact replay for the 77-vertex regular OCD counterexample."""
from itertools import combinations
from collections import Counter, deque
from math import comb

S = frozenset([1, 3, 4, 5, 6, 8, 10, 11, 12, 16, 20])

def diff(a, b):
    return 12 * ((a // 12 - b // 12) % 2) + 4 * ((a // 4 - b // 4) % 3) + ((a - b) % 4)

def c_adj(a, b):
    return diff(a, b) in S

C = [{u for u in range(24) if c_adj(u, v)} for v in range(24)]
assert all(len(row) == 11 and v not in row for v, row in enumerate(C))
assert all((u in C[v]) == (v in C[u]) for u in range(24) for v in range(24))
triple_counts = Counter(len(C[a] & C[b] & C[c]) for a, b, c in combinations(range(24), 3))
assert sum(triple_counts.values()) == comb(24, 3) and 0 not in triple_counts
assert not set.intersection(*(C[a] for a in range(4)))

N, x, y, z = 77, 74, 75, 76
H = set(range(48))
K = set(range(48, 74))

def attach(u):
    if u in H:
        return x if u < 24 else z
    if u == 48:
        return x
    if u == 49:
        return z
    return y

A = [set() for _ in range(N)]

def edge(u, v):
    assert u != v
    A[u].add(v)
    A[v].add(u)

for u, v in combinations(H, 2):
    if not c_adj(u % 24, v % 24):
        edge(u, v)
for u, v in combinations(K, 2):
    edge(u, v)
for u in H | K:
    edge(u, attach(u))
edge(x, y)
edge(y, z)
assert {len(row) for row in A} == {26}
FULL = (1 << N) - 1
OPEN = [sum(1 << v for v in row) for row in A]
CLOSED = [row | (1 << v) for v, row in enumerate(OPEN)]

def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b

def connected(mask):
    if not mask:
        return False
    seen = mask & -mask
    todo = seen
    while todo:
        v = (todo & -todo).bit_length() - 1
        todo ^= 1 << v
        new = OPEN[v] & mask & ~seen
        todo |= new
        seen |= new
    return seen == mask

def covers(D, neighborhoods):
    cov = 0
    for v in D:
        cov |= neighborhoods[v]
    return cov == FULL

assert connected(FULL)
assert all(connected(FULL ^ (1 << v)) for v in range(N))
assert covers([x,y,z], OPEN)
D5 = [0,25,26,27,50]
assert covers(D5, CLOSED) and connected(FULL ^ sum(1 << v for v in D5))
# Enumerate every set of size <=4 independently of the formal cut proof.
counts = []
for k in range(5):
    total = dom = 0
    for D in combinations(range(N), k):
        total += 1
        if covers(D, CLOSED):
            dom += 1
            assert not connected(FULL ^ sum(1 << v for v in D)), D
    assert total == comb(N, k)
    counts.append((k, total, dom))
assert counts[0][2] == counts[1][2] == counts[2][2] == 0
# Degree counting: 77 > 2*(26+1), giving gamma >= 3.
# Double Roman: weight w covers at most (26+1)*w/3 vertices,
# hence w >= ceil(3*77/27) = 9. Weight 9 on connectors attains it.
assert 77 > 2*27 and 3*77 > 8*27 and 3*77 <= 9*27
print('Label triple common-neighbor counts:', sorted(triple_counts.items()))
print('Graph: n=77, d=26, connected after each single-vertex deletion')
print('Exhaustive size, subsets, dominating subsets:', counts)
print('gamma=gamma_t=3; gamma_oc=5; gamma_dR=9')
print('PASS: exact violation 5 > 2*3-2')
