#!/usr/bin/env python3
"""Exact rank-five fractional completion, independent of optimizer.
Field GF(8)=F2[u]/(u^3+u+1), T basis u,u^2, D=K/F2.
Run: python3 binary_odd_two_saturated_agent40.py [seed-file]
"""
from collections import Counter
from pathlib import Path
import sys

DEN = 1593483576937444976
T = (0, 2, 4, 6)
SHEARS = ((0, 0), (2, 1), (5, 7), (7, 6))


def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= 11
    return z


def lin(v, cols):
    z = 0
    for j, c in enumerate(cols):
        if v >> j & 1:
            z ^= c
    return z


def space(seed):
    f = tuple(map(int, seed[:3])); c = tuple(map(int, seed[3:5]))
    g = tuple(map(int, seed[5:8])); d = tuple(map(int, seed[8:]))
    assert len(seed) == 10 and all(0 <= z < 8 for z in f+c)
    assert all(0 <= z < 4 for z in g+d)
    return frozenset((T[x], b, lin(b, f)^lin(x, c), lin(b, g)^lin(x, d))
                     for x in range(4) for b in range(8))


def shear(v, s, t):
    x, b, c, d = v
    return x, b^mul(t,x), c^mul(s,x), d^((mul(s,b)^mul(t,c)^mul(mul(s,t),x))>>1)


def verify(rows):
    zero = (0,0,0,0)
    weights = {}
    def add(W,w):
        W = frozenset(W)
        assert len(W) == 32 and zero in W and W not in weights and 0 < w <= DEN
        assert all(tuple(x^y for x,y in zip(p,q)) in W for p in W for q in W)
        weights[W] = w
    for s in range(8):
        add(((x,b,mul(s,x),mul(s,b)>>1) for x in T for b in range(8)), DEN//2)
        add(((x,mul(s,x),c,mul(s,c)>>1) for x in T for c in range(8)), DEN//2)
    component = tuple(weights)
    add(((0,b,b,d) for b in range(8) for d in range(4)),DEN)
    add(space('2430022112'),DEN)
    for w, seed in rows:
        W = space(seed)
        for s,t in SHEARS:
            add((shear(p,s,t) for p in W),w)
    cover = Counter()
    for W,w in weights.items():
        for p in W-{zero}:
            cover[p] += w
    assert len(cover) == 1023 and set(cover.values()) == {DEN}
    assert sum(weights.values()) == 33*DEN
    assert sum(w == DEN for w in weights.values()) == 2
    assert len(weights) == 506
    # Explicitly verify that the twofold component is an isolated component.
    supp = set().union(*(W-{zero} for W in component))
    assert len(supp) == 248
    assert all(not (W-{zero}) & supp for W in weights if W not in component)
    print(f'PASS: {len(weights)} spaces, {len(supp)} component points, 2 saturated; denominator {DEN}')

if __name__ == '__main__':
    path = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('binary_odd_two_saturated_agent40.txt')
    rows = [(int(w),s) for w,s in (line.split() for line in path.read_text().splitlines() if line.strip())]
    assert len(rows)==122
    verify(rows)
