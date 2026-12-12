#!/usr/bin/env python3
"""Finite certificates for the two-front proof; no parameter extrapolation.
Run with Python 3 (without -O). Uses only standard library and exact integers.
"""
from itertools import product

S = (1, 3, 6, 8, 9)
C = 1404
CUTS = (0, 84, 84, 126, 210, 196, 252, 266, 308, 378, 378,
        434, 434, 490, 546, 560, 616)

def mex(values):
    seen = set(values)
    k = 0
    while k in seen:
        k += 1
    return k

def grundy(c, count):
    g = []
    for n in range(count):
        g.append(mex(g[n-s] for s in (*S, c) if s <= n))
    return g

g = grundy(C, 22*C)
rows = [g[r*C:(r+1)*C] for r in range(22)]
start = [(rows[r][:a], rows[r][a:a+14]) for r, a in enumerate(CUTS)]
front = [(w[:14], w[250:430], w[430:442], w[550:800], w[800:814])
         for w in rows[17:22]]

def L(j, x):
    a, b, m, _, _ = front[j]
    return a[x%14] if x < 250 else b[x-250] if x < 430 else m[(x-430)%12]

def R(j, x):
    _, _, m, b, a = front[j]
    return m[(x-430)%12] if x < 550 else b[x-550] if x < 800 else a[(x-800)%14]

def E(r, x):
    if r == 17:
        return L(0, x) if x < 450 else R(0, x)
    a, b = start[r]
    return a[x] if x < len(a) else b[(x-len(a))%14]

# The finite test intervals cover all nonperiodic portions of the identities;
# see the proof for the explicit tail reduction, not a heuristic extrapolation.
for j, F in product(range(5), (L, R)):
    shift = (95 if F == L else 179) if j == 0 else 0
    for x in range(-14, 1014):
        options = [F((j-1)%5, x)] + [F(j, x-shift-s) for s in S]
        assert F(j, x-shift) == mex(options), (j, F.__name__, x)

for j, x in product(range(5), range(14)):
    offset = 1 if j == 0 else 4
    assert front[j][0][x] == front[(j-1)%5][4][(x+offset-800)%14]

for r, x in product(range(18), range(1014)):
    if r == 0:
        options = [E(r, x-s) for s in S if s <= x]
    else:
        options = [E(r-1, x)] + [E(r, x-s) if s <= x else E(r-1, C+x-s) for s in S]
    assert E(r, x) == mex(options), (r, x)

assert front[0][2][0] == 0 and front[0][2][2] == 2
assert max(CUTS) <= 616
print('PASS: 10,280 front, 70 wrap, 18,252 startup equalities; middle symbols 0,2.')
