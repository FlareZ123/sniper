#!/usr/bin/env python3
"""Check all integer candidates in the n=9 analytic reduction and the 42 witness."""
from itertools import combinations
from math import comb

rows = []
for m in range(39):
    for a in range(m + 1):
        E, F = 5*a + m - 126, 4*m - 3*a - 84
        if E < 0 or F < 0:
            continue
        pmin = max(3*a - 36, (9*a - 108 - 3*F + 1)//2)
        if pmin <= 2*E:
            rows.append((m,a,m-a,E,F,2*E-pmin))
assert rows == [(38,20,18,12,8,0), (38,21,17,17,5,1), (38,22,16,22,2,2)]
A = {frozenset(map(int,t)) for t in
    "013 234 035 135 245 026 146 056 256 017 027 237 147 347 167 467 128 048 058 458 368 078 578".split()}
X = set(map(frozenset, combinations(range(9),3)))
Y = set(map(frozenset, combinations(range(9),4)))
B = {U for U in Y if not any(T <= U for T in A)}
assert A == {T for T in X if not any(T <= U for U in B)}
assert len(A)==23 and len(B)==19
assert B == {frozenset(map(int,t)) for t in
    "0124 0125 0145 1236 0346 3456 1257 0457 0367 3567 0238 1348 2358 0168 2468 1568 1378 2478 2678".split()}
print("38 frontier:", rows)
print("Closed 42 witness:", len(A),len(B))
