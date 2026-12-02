#!/usr/bin/env python3
"""Finite local lemma for max induced tree order four; no order bound on G.
All masks are G-neighbor masks, and all tests check induced 5-vertex trees.
"""
from itertools import combinations
N = 10
FULL = (1 << N) - 1
A = [0] * N

def add(a, i, j):
    a[i] |= 1 << j
    a[j] |= 1 << i

for i in range(5):
    add(A, i, (i + 1) % 5)
    for j in (i, (i + 1) % 5, (i + 3) % 5):
        add(A, 5 + i, j)
    for j in range(5, 5 + i):
        add(A, 5 + i, j)

def bits(s):
    while s:
        v = (s & -s).bit_length() - 1
        yield v
        s ^= 1 << v

def tree(a, w):
    if sum((a[i] & w).bit_count() for i in bits(w)) != 8:
        return False
    seen = 0
    frontier = w & -w
    while frontier:
        seen |= frontier
        nbrs = 0
        for i in bits(frontier):
            nbrs |= a[i]
        frontier = nbrs & w & ~seen
    return seen == w

def masks(k):
    return [sum(1 << i for i in s) for s in combinations(range(N), k)]

M3, M4, M5 = [masks(k) for k in (3, 4, 5)]
assert not any(tree(A, w) for w in M5)

def one(p):
    return [A[i] | (((p >> i) & 1) << N) for i in range(N)] + [p]

def two(p, q, e):
    b = [A[i] | (((p >> i) & 1) << N) | (((q >> i) & 1) << (N+1))
         for i in range(N)] + [p, q]
    if e:
        add(b, N, N+1)
    return b

allowed = [p for p in range(1 << N)
           if not any(tree(one(p), w | (1 << N)) for w in M4)]
clones = {A[i] | (1 << i): i for i in range(N)}
assert len(clones) == N
H = [FULL ^ A[i] ^ (1 << i) for i in range(N)]
missing = [w for w in masks(2) if not any((H[i] & w) == w for i in range(N))]
assert len(missing) == 10
expected = {0, *clones, FULL, *(FULL ^ (1 << i) for i in range(N)),
            *(FULL ^ w for w in missing)}
assert set(allowed) == expected and len(allowed) == 32
other = expected - {0, *clones}
assert len(other) == 21
assert all(((FULL ^ p) & 31).bit_count() <= 1 for p in other)

def prohibited(p, q, e):
    b = two(p, q, e)
    return any(tree(b, w | (3 << N)) for w in M3)

zero_cases = 0
for q in allowed:
    if q:
        assert prohibited(0, q, 1)
        zero_cases += 1
clone_cases = 0
for p, i in clones.items():
    for q in allowed:
        # If outside vertices x,y distinguish x from core vertex i,
        # the x-y edge differs from the i-y edge.
        e = 1 - ((q >> i) & 1)
        assert prohibited(p, q, e)
        clone_cases += 1
print(f'core rows={A}')
print(f'one-row masks checked={1<<N}, allowed={len(allowed)}, other={len(other)}')
print(f'zero/nonzero edges forbidden={zero_cases}; clone-distinguishing cases forbidden={clone_cases}')
print('PASS: exact finite local lemma')
