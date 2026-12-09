#!/usr/bin/env python3
"""Exact pointwise checker for a two-saturated rank-five completion at the prescribed denominator."""
from pathlib import Path
from collections import Counter

Q, L, POLY = 8, 4, 0xB
T = [0, 2, 4, 6]
SHEARS = [(0, 0), (1, 5), (4, 2), (5, 7)]


def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & Q:
            a ^= POLY
    return z


def linear(columns, n):
    out = [0]
    for c in columns:
        out += [v ^ c for v in out]
    assert len(out) == n
    return out


def point(x, b, c, d):
    return (x << 8) | (b << 5) | (c << 2) | d


def space(code):
    assert len(code) == 10
    F, C, G, E = (linear(code[:3], 8), linear(code[3:5], 4),
                  linear(code[5:8], 8), linear(code[8:], 4))
    assert all(0 <= v < 8 for v in F+C)
    assert all(0 <= v < 4 for v in G+E)
    assert len(set(F)) == 8 and len(set(E)) == 4
    return frozenset(point(i, b, F[b]^C[i], G[b]^E[i])
                     for i in range(4) for b in range(8))


def shear(H, s, t):
    out = set()
    for v in H:
        i, b, c, d = v >> 8, (v >> 5) & 7, (v >> 2) & 7, v & 3
        x = T[i]
        out.add(point(i, b^mul(t,x), c^mul(s,x),
                      d^((mul(s,b)^mul(t,c)^mul(mul(s,t),x)) >> 1)))
    return frozenset(out)


def main():
    lines = Path(__file__).with_suffix('.txt').read_text().splitlines()
    den = int(lines[0]); assert den == 64
    weights = Counter()
    boundary = []
    for s in range(8):
        boundary.append(frozenset(point(i,b,mul(s,x),mul(s,b)>>1)
                                  for i,x in enumerate(T) for b in range(8)))
        boundary.append(frozenset(point(i,mul(s,x),c,mul(s,c)>>1)
                                  for i,x in enumerate(T) for c in range(8)))
    for H in boundary:
        weights[H] += den//2
    support = set().union(*boundary)-{0}
    assert len(support) == 248
    C = frozenset(point(0,b,b,d) for b in range(8) for d in range(4))
    B = space(tuple(map(int,'2432600112')))
    assert not (C-{0}) & (B-{0})
    for H in (C,B):
        assert not H & support
        weights[H] += den
    count = 0
    for line in lines[1:]:
        code,w = line.split(); w = int(w)
        assert 0 < w < den
        H = space(tuple(map(int, code)))
        orb = {shear(H,s,t) for s,t in SHEARS}
        assert len(orb) in (1, 2, 4)
        for K in orb:
            assert not K & (support | (C-{0}) | (B-{0}))
            assert K not in weights
            weights[K] += w
        count += 1
    coverage = [0]*1024
    for H,w in weights.items():
        assert len(H) == 32 and 0 in H and 0 < w <= den
        assert all((u^v) in H for u in H for v in H)
        for v in H-{0}:coverage[v] += w
    assert coverage[0] == 0 and coverage[1:] == [den]*1023
    assert sum(weights.values()) == 33*den
    assert sum(w == den for w in weights.values()) == 2
    print(f'PASS: {len(weights)} spaces, {count} shear-orbit rows, '
          f'1023 point weights, exactly 2 saturated; denominator {den}')


if __name__ == '__main__':
    main()
