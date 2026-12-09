#!/usr/bin/env python3
"""Exact PG(2,4) double-arc obstruction in Singer coordinates.

F_4 = F_2[w]/(w^2+w+1), F_64 = F_4[t]/(t^3+w).
Projective points are F_64^*/F_4^*, cyclic of order 21. Lines are
translates of the trace-zero difference set. Inversion is negation.
"""
from itertools import combinations

def mul4(a, b):
    p = 0
    for i in range(2):
        if (b >> i) & 1:
            p ^= a << i
    if p & 4:
        p ^= 7
    return p

def mul(a, b):
    c = [0] * 5
    for i in range(3):
        for j in range(3):
            c[i+j] ^= mul4((a >> (2*i)) & 3, (b >> (2*j)) & 3)
    for i in (4, 3):
        c[i-3] ^= mul4(2, c[i])
    return c[0] | (c[1] << 2) | (c[2] << 4)

def power(a, n):
    r = 1
    while n:
        if n & 1:
            r = mul(r, a)
        a = mul(a, a)
        n >>= 1
    return r

def trace(a):
    return a ^ power(a, 4) ^ power(a, 16)

# t^3+w is irreducible: a cubic with no F_4 root (nonzero cubes=1).
assert all(power(a, 63) == 1 for a in range(1, 64))
g = next(a for a in range(2, 64) if power(a, 21) != 1 and power(a, 9) != 1)
assert len({power(g, i) for i in range(63)}) == 63
assert power(g, 21) in (2, 3)
D = {i for i in range(21) if trace(power(g, i)) == 0}
assert len(D) == 5
lines = [sum(1 << ((i+j) % 21) for i in D) for j in range(21)]
inv_lines = [sum(1 << ((j-i) % 21) for i in D) for j in range(21)]
assert len(set(lines)) == len(set(inv_lines)) == 21
assert all(sum((L >> i & 1) and (L >> j & 1) for L in lines) == 1
           for i, j in combinations(range(21), 2))

def arc(mask, design):
    return all((mask & L).bit_count() <= 2 for L in design)

# Any nonempty simultaneous arc can be translated to contain 0, and
# translating preserves both designs. Count all 5-sets through 0.
n = ordinary = double = 0
for extra in combinations(range(1, 21), 4):
    mask = 1 | sum(1 << i for i in extra)
    n += 1
    if arc(mask, lines):
        ordinary += 1
        if arc(mask, inv_lines):
            double += 1
assert n == 4845 and ordinary == 240 and double == 0
print(f'g={g}, trace-zero exponents={sorted(D)}')
print(f'5-sets through 0: {n}; ordinary arcs: {ordinary}; simultaneous arcs: {double}; PASS')
