#!/usr/bin/env python3
"""Exact order-seven Gram rigidity check; Python 3 standard library only."""
from itertools import permutations
from collections import Counter

p = 7
D = frozenset((0, 1, 3))
B = tuple(tuple(int((j-i)%p in D) for j in range(p)) for i in range(p))
N = tuple(tuple(3*B[j][i]-1 for j in range(p)) for i in range(p))
assert all(sum(N[i][k]*B[k][j] for k in range(p)) == 6*(i==j)
           for i in range(p) for j in range(p))
assert all(sum(B[i][k]*B[j][k] for k in range(p)) == 1+2*(i==j)
           for i in range(p) for j in range(p))
rows = tuple(tuple((m>>j)&1 for j in range(p)) for m in range(1<<p))

def shift(m, i):
    return sum(((m>>j)&1)<<((j+i)%p) for j in range(p))

remaining = set(range(1<<p)); orbits = []
while remaining:
    m = min(remaining)
    orb = frozenset(shift(m,i) for i in range(p))
    remaining -= orb
    orbits.append(orb)
assert len(orbits) == 20
line = frozenset(shift(sum(1<<j for j in D),i) for i in range(p))
coline = frozenset(127^m for m in line)
expected = {frozenset((0,)), frozenset((127,)), line, coline}

perms = bad = 0
for sigma in permutations(range(p)):
    # W=6O=N*P_sigma*B, and B' = B*O.
    W = tuple(tuple(sum(N[i][k]*B[sigma[k]][j] for k in range(p))
                    for j in range(p)) for i in range(p))
    if all(v in (0,6) for row in W for v in row):
        assert all(sum(row)==6 for row in W)
        assert all(sum(W[i][j] for i in range(p))==6 for j in range(p))
        perms += 1
        continue
    bad += 1
    valid = set()
    for orb in orbits:
        if all(all(sum(rows[m][i]*W[i][j] for i in range(p)) in (0,6)
                       for j in range(p)) for m in orb):
            valid.add(orb)
    assert valid == expected, (sigma,valid)
assert (perms,bad)==(168,4872)
print(f'PASS: {perms} column permutations, {bad} non-permutation Gram isometries; exactly four complete cyclic orbits survive in every non-permutation case')
