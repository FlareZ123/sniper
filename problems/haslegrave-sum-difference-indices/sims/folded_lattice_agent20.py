#!/usr/bin/env python3
"""Exact-rational diagnostic for the folded-lattice difference-label construction.
Requires SymPy. The theorem itself does not rely on any finite test.
"""
from fractions import Fraction as Q
from math import gcd, isqrt
from random import Random
from sympy import Matrix, eye
from sympy.core.intfunc import igcdex


def floor_sqrt(x):
    x = Q(x)
    assert x >= 0
    return isqrt(x.numerator // x.denominator)


def signed_unit(x):
    return x - (x + Q(1, 2)).__floor__()


def encoder(palette):
    s = len(palette)
    d = s - 1
    assert s >= 2 and palette[0] == 0 and gcd(*palette) == 1
    row = Matrix(1, d, palette[1:])
    U = eye(d)
    for i in range(1, d):
        x, y = int(row[0]), int(row[i])
        a, b, g = map(int, igcdex(x, y))
        P = eye(d)
        P[0, 0], P[i, 0] = a, b
        P[0, i], P[i, i] = -y // g, x // g
        U = U * P
        row = row * P
    assert row == Matrix(1, d, [1] + [0] * (d-1))
    J = Matrix.vstack(-Matrix.ones(1, d), eye(d))
    v = J * U[:, 0]
    if d > 1:
        B = (J * U[:, 1:]).T.lll()
        gram = B * B.T
        dualgram = gram.inv()
        coeffs = list(map(Q, dualgram * B * v))
        lengths2 = [Q(gram[i, i]) for i in range(d-1)]
        products2 = [lengths2[i] * Q(dualgram[i, i]) for i in range(d-1)]
    else:
        coeffs, lengths2, products2 = [], [], []
    mean = Q(sum(palette), s)
    normal2 = sum((Q(a) - mean)**2 for a in palette)
    kappa2 = Q(d*d, 2)
    product2 = Q(1)
    for c2 in products2:
        product2 *= c2
    r = d - 1
    assert product2 <= 3**(r*(r-1))
    def code(y):
        t = [signed_unit(y*a) for a in coeffs]
        ans = [2*floor_sqrt(kappa2*l*x*x)+int(x<0) for l,x in zip(lengths2,t)]
        ans.append(2*floor_sqrt(kappa2*y*y/normal2)+int(y<0))
        return tuple(ans)
    return code, products2+[Q(1)]


def run():
    rng = Random(20261202)
    palettes = {(0,1)}
    for N in range(2, 13):
        for p in range(1,N):
            if gcd(p,N)==1: palettes.add((0,p,N))
    for s in range(4,9):
        for _ in range(35):
            a = sorted(rng.sample(range(1,100000), s-1))
            g = gcd(*a)
            palettes.add((0,*(x//g for x in a)))
        for _ in range(15):
            a = sorted(rng.sample(range(1,100), s-1))
            g = gcd(*a)
            palettes.add((0,*(x//g for x in a)))
    nv=ne=0
    for p in sorted(palettes):
        f,c2 = encoder(p)
        d=len(p)-1
        values=set(range(-30,31))
        values.update(rng.randrange(-10**12,10**12) for _ in range(20))
        targets={a-b for a in p for b in p}
        extended=values|{a-y for a in targets for y in values}
        codes={y:f(y) for y in extended}
        assert len(set(codes.values()))==len(codes)
        nv+=len(codes)
        for a in targets:
            for y in values:
                z=a-y
                if y==z: continue
                diff=[abs(x-w) for x,w in zip(codes[y],codes[z])]
                for t,C2 in zip(diff,c2):
                    assert max(0,t-3)**2 <= 4*d*d*C2
                ne+=1
    print(f'PASS {len(palettes)} palettes; {nv} exact distinct labels; {ne} reflection edge checks')


if __name__=='__main__': run()
