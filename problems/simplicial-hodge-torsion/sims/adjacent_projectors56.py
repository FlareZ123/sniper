#!/usr/bin/env python3
"""Finite diagnostics for the actual group-ring idempotent and link lifting lemma.

This checks GL(3,2), not the Swan theorem or topological realization.
"""
from itertools import product
from math import gcd


def act(g, x):
    z = 0
    for i in range(3):
        if x >> i & 1:
            z ^= g[i]
    return z


GROUP = [g for g in product(range(1, 8), repeat=3)
         if len({act(g, x) for x in range(8)}) == 8]
INDEX = {g: i for i, g in enumerate(GROUP)}
ONE = INDEX[(1, 2, 4)]
MUL = [[INDEX[tuple(act(g, v) for v in h)] for h in GROUP] for g in GROUP]
INV = [row.index(ONE) for row in MUL]


def dot(x, y):
    return (x & y).bit_count() & 1


def dual(g, y):
    return sum(dot(y, GROUP[INV[g]][i]) << i for i in range(3))


def raw(terms):
    a = [0] * len(GROUP)
    for coeff, g in terms:
        a[INDEX[g]] += coeff
    return tuple(a)


E0 = raw([(1,(1,5,3)),(-1,(4,5,3)),(1,(2,5,1)),(-1,(7,5,1)),
          (1,(3,5,2)),(-1,(6,5,2))])
E1 = raw([(1,(1,4,2)),(-1,(5,4,2)),(1,(2,4,5)),(-1,(6,4,5))])
F = raw([(1,(1,4,3)),(-1,(5,4,3)),(1,(2,4,3)),(-1,(6,4,3))])


def mul(a, b, mod):
    c = [0] * len(GROUP)
    bb = [(j, x) for j, x in enumerate(b) if x]
    for i, x in enumerate(a):
        if x:
            for j, y in bb:
                c[MUL[i][j]] += x*y
    return tuple(x % mod for x in c)


def power(a, k, mod):
    b = tuple(int(i == ONE) for i in range(len(GROUP)))
    while k:
        if k & 1:
            b = mul(b, a, mod)
        a = mul(a, a, mod)
        k >>= 1
    return b


def idem(a, mod):
    # Sequential factorial powers eventually give the unique idempotent power.
    b = tuple(x % mod for x in a)
    for k in range(2, 201):
        if mul(b, b, mod) == b:
            return b, k - 1
        b = power(b, k, mod)
    raise AssertionError('diagnostic factorial limit reached')


def evaluate(a, isdual, mod=None):
    z = [[0] * 7 for _ in range(7)]
    for i, c in enumerate(a):
        if c:
            for x in range(1, 8):
                y = dual(i, x) if isdual else act(GROUP[i], x)
                z[y-1][x-1] += c
    return tuple(tuple(v if mod is None else v % mod for v in row) for row in z)


def outer(u, v, s=1, mod=None):
    return tuple(tuple(s*x*y if mod is None else s*x*y % mod for y in v) for x in u)


POINT = ((-1,-1,-1,1,0,1,1),(-1,0,1,0,-1,0,1),
         (-1,-1,0,0,1,1,0),(-1,0,1,0,0,0,0))
DUAL = ((1,0,1,-3,0,1,0),(0,-1,1,0,0,0,0),
        (0,0,0,-1,0,0,1),(0,-1,1,0,0,-1,1))


def main():
    for flag, (u0,v0,u1,v1) in enumerate((POINT, DUAL)):
        assert sum(x*y for x,y in zip(u0,v0)) == 1
        assert sum(x*y for x,y in zip(u1,v1)) == 1
        assert evaluate(E0, flag) == outer(u0,v0)
        assert evaluate(E1, flag) == outer(u1,v1)
        assert evaluate(F, flag) == outer(u1,v0,1+flag)
    first = None
    for r in range(1, 9):
        m = 2**r
        e0, k0 = idem(E0,m)
        e1, k1 = idem(E1,m)
        f = mul(mul(e1,F,m),e0,m)
        assert mul(e0,e0,m) == e0 and mul(e1,e1,m) == e1
        assert mul(e1,f,m) == f == mul(f,e0,m)
        current = tuple(tuple(x%2 for x in e) for e in (e0,e1))
        if first is None:
            first = current
        assert current == first
        for flag,(u0,v0,u1,v1) in enumerate((POINT,DUAL)):
            assert evaluate(e0,flag,m) == outer(u0,v0,mod=m)
            assert evaluate(e1,flag,m) == outer(u1,v1,mod=m)
            assert evaluate(f,flag,m) == outer(u1,v0,1+flag,mod=m)
        print(f'mod 2^{r}: genuine idempotents, link identities, stable mod-2 reductions PASS; factorial indices {k0},{k1}')
    cases = 0
    for p in (2,3,5,7):
        for r in range(1,8):
            m = p**r
            if m > 10000:
                continue
            for a in range(r+1):
                image = {p**a*x % m for x in range(m)}
                kernel = [x for x in range(m) if p**a*x % m == 0]
                d = gcd(p**a,m)
                assert len(kernel) == m//len(image) == d
                assert kernel == list(range(0,m,m//d))
                assert image == set(range(0,m,d))
                cases += 1
    print(f'PASS {cases} cyclic kernel/cokernel cases; all finite group-ring tests passed')


if __name__ == '__main__':
    main()
