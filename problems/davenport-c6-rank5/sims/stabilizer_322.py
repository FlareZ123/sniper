#!/usr/bin/env python3
"""Exact local affine stabilizer for a pure pair and a distinguished pair."""
from itertools import product

def mat_vec(A, x):
    return tuple(sum(A[i][j] * x[j] for j in range(3)) % 2 for i in range(3))

def det3(A):
    # Determinant over F2; minus equals plus.
    return (A[0][0]*(A[1][1]*A[2][2]+A[1][2]*A[2][1])
           +A[0][1]*(A[1][0]*A[2][2]+A[1][2]*A[2][0])
           +A[0][2]*(A[1][0]*A[2][1]+A[1][1]*A[2][0])) % 2

pure = {(0,0,0),(1,0,0)}
distinguished = {(0,0,1),(1,0,1)}
remaining = [(0,1,0),(1,1,0),(0,1,1),(1,1,1)]
pair_partition = {frozenset((remaining[0],remaining[1])),
                   frozenset((remaining[2],remaining[3]))}
H = []
for entries in product(range(2), repeat=9):
    A = (entries[:3], entries[3:6], entries[6:9])
    if det3(A) != 1:
        continue
    for t in product(range(2), repeat=3):
        def f(x):
            return tuple((u+v) % 2 for u,v in zip(mat_vec(A,x),t))
        if {f(x) for x in pure} != pure:
            continue
        if {f(x) for x in distinguished} != distinguished:
            continue
        H.append(f)
assert len(H) == 16
perms = set()
for f in H:
    perms.add(tuple(remaining.index(f(x)) for x in remaining))
assert len(perms) == 8
for p in perms:
    mapped = {frozenset((remaining[p[0]],remaining[p[1]])),
              frozenset((remaining[p[2]],remaining[p[3]]))}
    assert mapped == pair_partition
print('affine stabilizer size:', len(H))
print('induced permutation group on remaining four:', len(perms))
print('preserved partition sizes:', sorted(len(x) for x in pair_partition))
print('PASS')
