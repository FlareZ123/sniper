#!/usr/bin/env python3
"""Replay the exact AGL(1,8) x C2 five-factor certificate."""
from itertools import product
from functools import reduce

def field_mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= 11  # X^3+X+1
    return z

alpha = [1]
for _ in range(6):
    alpha.append(field_mul(alpha[-1], 2))
assert len(set(alpha)) == 7

def mul(g, h):
    i,z,x = g
    j,w,y = h
    return ((i+j)%7, z^w, x^field_mul(alpha[i], y))

e = (0,0,0)
factors = [
    [e,(0,0,1)],
    [e,(0,0,2)],
    [(4,1,7),(5,1,3),(0,1,3),(6,1,7),(1,0,7),(2,0,3),(3,0,7)],
    [e,(1,0,0)],
    [e,(0,1,1)]
]
products = [reduce(mul, p, e) for p in product(*factors)]
assert len(products) == 112
assert set(products) == set(product(range(7), range(2), range(8)))
print("PASS: all 112 products are distinct and cover the group")
