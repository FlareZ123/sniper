#!/usr/bin/env python3
"""Exact scalar checks and quadratic-histogram sharpness examples (no dependencies)."""
from fractions import Fraction as Q
from itertools import combinations, product

D, t, delta = Q(8001, 2000), Q(309, 625), Q(1, 125)
a = Q(1, 12) - delta
assert a == Q(113, 1500)
gaps = (1-D*t*(1-t), 2+360*delta**2-D*(1-t),
        6*a-Q(1,4)+(64*a-4)/D**2-(1-2/D)**2)
assert gaps == (Q(89,195312500), Q(121,312500), Q(312846803,96024001500))
assert min(gaps)>0 and 64*a-4>0
print('Exact cap, moment, and final gap:', *gaps)


def mul(x, y, q, modulus):
    z = 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
        if x & q:
            x ^= modulus
    return z


def check_field(q, modulus):
    n, m = q**3//2, q*q
    assert n % q == 0
    assert all(len({mul(x,y,q,modulus) for y in range(q)}) == q
               for x in range(1,q))
    rows = [tuple(mul(a,mul(x,x,q,modulus),q,modulus) ^ mul(b,x,q,modulus) ^ c
                  for x in range(q))
            for a,b,c in product(range(q//2),range(q),range(q))]
    assert len(rows)==len(set(rows))==n
    assert len({(x,y) for row in rows for x,y in enumerate(row)})==m
    hist = [0]*(q+1)
    for u,v in combinations(rows,2):
        hist[sum(x==y for x,y in zip(u,v))] += 1
    assert hist[2]>0 and not any(hist[3:])
    R = 2*n//q
    assert m==R and Q(m*R*R,n*n)==4
    # These row families cannot be commutative: two parallel constant
    # polynomial rows have disjoint support, so no shared table cell.
    assert all(x!=y for x,y in zip(rows[0],rows[1]))
    print(f'q={q}, n={n}, m=R={R}, root counts={hist[:3]}, D=4')


for q,mod in ((4,0b111),(8,0b1011),(16,0b10011)):
    check_field(q,mod)
