#!/usr/bin/env python3
"""Exact replay of the finite certificate and literal tiny rank sums.
No external dependencies. The finite large witness is by expectation, not a matrix.
"""
from fractions import Fraction as F
from itertools import product
from math import comb

A, B = F(42, 29), F(58, 21)
V = F(25, 16)
DA = (1 + V) * (A + 1 + V) / (9 * V)
DB = B**3 / (9 * (B - 1))
RHO = DA * DB
assert A * B == 4
assert (A * B)**3 > 81 * (A - 1) * (B - 1)
assert 0 < (A - 1) * V <= 1
assert (DA, DB, RHO) == (F(76301, 104400), F(195112, 146853), F(64169141, 66083850))
assert RHO < 1

m = 360
I = sum(comb(m, j)**2 * 4**j for j in range(m + 1))
base = 2**(4*m)
assert 9**m < base
assert I == ((2 + 5*base + 2*base**2)**m // base**m) % base
assert F(1, 2**m) + F(m, 2**(m//2)-m) < F(1, 3000)
assert F(4, 21) - F(1, 3000) > F(19, 100)
ratio = (81*RHO)**m / (F(19, 100)*I)**2
assert ratio < F(71, 100)
print('finite certificate:', 'n =', 4*m, 'ratio <', float(ratio))


def rank(cols, q):
    pivots = {}
    for col in cols:
        v = list(col)
        for i, p in sorted(pivots.items()):
            c = v[i]
            v = [(x-c*y) % q for x, y in zip(v, p)]
        if any(v):
            i = next(i for i, x in enumerate(v) if x)
            inv = pow(v[i], -1, q)
            pivots[i] = [(x*inv) % q for x in v]
    return len(pivots)


def columns(S):
    m = len(S)
    e = [tuple(int(i == j) for i in range(m)) for j in range(m)]
    z = (0,)*m
    return ([e[i]+z for i in range(m) for _ in range(2)]
            + [col for j in range(m) for col in
               (tuple(S[i][j] for i in range(m))+e[j], z+e[j])])


def literal(S, q):
    m = len(S)
    cols = columns(S)
    n = len(cols)
    r = 2*m
    vals = [F(0), F(0), F(0), F(0)]
    bases = 0
    for mask in range(1 << n):
        ss = [cols[i] for i in range(n) if (mask >> i)&1]
        rr = rank(ss, q)
        # Right-block occupancy cap used in the theorem.
        empty = sum(((mask >> (2*m+2*j))&3) == 0 for j in range(m))
        assert rr <= r-empty
        if len(ss) == r == rr:
            bases += 1
        for i, x in enumerate((A, B)):
            vals[i] += (x-1)**(r-rr) * (-1)**(len(ss)-rr)
            vals[i+2] += (-1)**(r-rr) * (x-1)**(len(ss)-rr)
    assert vals[0] == vals[2] and vals[1] == vals[3]
    assert vals[0] <= (9*DA)**m and vals[1] <= (9*DB)**m
    expected = 0
    for kmask in range(1 << m):
        K = [i for i in range(m) if kmask >> i & 1]
        for jmask in range(1 << m):
            J = [j for j in range(m) if jmask >> j & 1]
            if len(K)==len(J) and rank([tuple(S[i][j] for i in K) for j in J],q)==len(J):
                expected += 4**(m-len(J))
    assert bases == expected


checked = 0
for q in (2, 3):
    for m in (1, 2):
        inds = [(i,j) for i in range(m) for j in range(i,m)]
        for vals in product(range(q), repeat=len(inds)):
            S = [[0]*m for _ in range(m)]
            for (i,j), v in zip(inds, vals):
                S[i][j] = S[j][i] = v
            literal(S,q)
            checked += 1
print('literal tiny symmetric matrices:', checked, 'PASS')
