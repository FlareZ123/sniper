#!/usr/bin/env python3
"""Independent finite replay for Agent26's gem/co-gem seed.

No packages required. The theorem for all t>=1 is analytic.
"""
from itertools import combinations

base = tuple((p, x) for p in range(3) for x in range(3))
E = tuple((a, b) for a, b in combinations(base, 2) if a[0] != b[0])
n = len(E)

def adjacent(e, f):
    common = set(e) & set(f)
    if len(common) != 1:
        return False
    a = common.pop()
    b = next(x for x in e if x != a)
    c = next(x for x in f if x != a)
    return not (b[0] != c[0] and (a[1] + b[1] + c[1]) % 3 == a[0])

A = [[adjacent(e, f) for f in E] for e in E]
assert n == 27 and all(sum(row) == 8 for row in A)

def is_gem(S, flip=None):
    d = [0] * 5
    for i, j in combinations(range(5), 2):
        u, v = S[i], S[j]
        if A[u][v] ^ (flip is not None and {u, v} == set(flip)):
            d[i] += 1
            d[j] += 1
    # Degree 4 apex is unique; removing it leaves degrees 1,1,2,2.
    return sorted(d) == [2, 2, 3, 3, 4]

assert not any(is_gem(S) for S in combinations(range(n), 5))
counts = [0, 0]
for u, v in combinations(range(n), 2):
    rest = [x for x in range(n) if x not in (u, v)]
    assert any(is_gem((u, v, *S), (u, v)) for S in combinations(rest, 3))
    counts[int(A[u][v])] += 1

# The companion co-gem host has independence number 3 and contains P4.
def clique(S):
    return all(A[u][v] for u, v in combinations(S, 2))
assert any(clique(S) for S in combinations(range(n), 3))
assert not any(clique(S) for S in combinations(range(n), 4))
P = (6, 0, 1, 3)
assert all(A[P[i]][P[j]] == (j == i + 1)
           for i, j in combinations(range(4), 2))
# In the complement, each vertex has a neighbor and two independent
# common antineighbors. This is the cross-component witness property.
for u in range(n):
    assert any(not A[u][v] and u != v and
               any(A[x][y] and A[u][x] and A[u][y] and A[v][x] and A[v][y]
                   for x, y in combinations(range(n), 2))
               for v in range(n))
assert counts == [243, 108]
print(f"PASS: {n} vertices; {counts[1]} edge deletions; {counts[0]} nonedge additions; seed port and clique properties")
