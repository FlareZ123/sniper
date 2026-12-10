#!/usr/bin/env python3
"""Exact independent enumeration of the four witnesses; Python 3 standard library."""
from fractions import Fraction
from itertools import combinations

def check(name, factors, mul, identity, expected):
    def product(fs):
        out = {identity}
        for f in fs:
            out = {mul(x, y) for x in out for y in f}
        return out
    s = len(product(factors))
    n = [max(len(product(factors[:i] + [{x}] + factors[i+1:]))
             for x in f) for i, f in enumerate(factors)]
    assert (s, n) == expected, (name, s, n)
    den = 1
    for v in n:
        den *= v
    num = s ** (len(factors) - 1)
    assert num > den
    print(name, "S=", s, "N=", n, "numerator=", num, "denominator=", den,
          "ratio=", Fraction(num, den))

def free_mul(x, y):
    out = list(x)
    for c in y:
        if out and out[-1] == -c:
            out.pop()
        else:
            out.append(c)
    return tuple(out)

def pow_word(g, i):
    return (g if i >= 0 else -g,) * abs(i)

A = {pow_word(1, i) for i in range(-6, 7)}
X = (0, 1, 4, 6)
assert sorted(y - x for x, y in combinations(X, 2)) == list(range(1, 7))
B = {pow_word(2, x) for x in X}
C = {pow_word(2, -x) for x in X}
check("F2", [A, B, C, A], free_mul, (), (2053, [169, 532, 532, 169]))

K = {1, 13, 47}
assert {k*l % 61 for k in K for l in K} == K
X = (0, 1, 3, 21, 55)
orbits = [frozenset(k*(y-x) % 61 for k in K)
          for x in X for y in X if x != y]
assert len(set(orbits)) == 20 and all(len(o) == 3 for o in orbits)
assert len(set().union(*orbits)) == 60
def frob(x, y):
    u, k = x
    v, l = y
    return ((u+k*v) % 61, k*l % 61)
A = {(0, k) for k in K}
B = {(x, 1) for x in X}
C = {(-x % 61, 1) for x in X}
check("order183", [A, B, C, A], frob, (0, 1), (183, [63, 39, 39, 63]))

p = 7
def modular(x, y):
    u, v = x
    a, b = y
    return ((u+pow(1+p,v,p*p)*a) % (p*p), (v+b) % p)
A = {(0, v) for v in range(p)}
B = {(x, 0) for x in (0, 1, 3)}
C = {(-x % (p*p), 0) for x in (0, 1, 3)}
check("modular343", [A, B, C, A], modular, (0, 0), (301, [49, 105, 105, 49]))

h, m = 5, 3
def swap(x, y, u, v, z, e):
    return y, x, u, v, z, e
def index2(x, y):
    if x[-1]:
        y = swap(*y)
    return tuple((a+b) % r for a,b,r in zip(x,y,(h,h,m,m,3,2)))
A = {(x,0,0,0,0,0) for x in range(h)}
B = {(0,0,i,0,0,0) for i in range(m)} | {(0,0,0,j,1,1) for j in range(m)}
C = {(0,0,-i % m,0,0,0) for i in range(m)} | {(0,0,0,-j % m,2,1) for j in range(m)}
assert all(any(index2(b,c) == (0,0,0,0,0,0) for c in C) for b in B)
check("index2-1350", [A, B, C, A], index2, (0,0,0,0,0,0),
      (475, [115, 90, 90, 115]))
