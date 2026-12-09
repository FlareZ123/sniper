#!/usr/bin/env python3
"""Exact local orbit certificate; standard library only. --dump prints integer triples."""
from base64 import b64decode
from zlib import decompress
from struct import iter_unpack
from functools import lru_cache
import sys
DENOMINATOR = 10_000_000
EXPECTED_MIN = 3_149_994
DATA = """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"""
PHASE = {(0, 0): 0, (0, 1): 1, (1, 1): 2, (1, 0): 3}
def rotate(u, k):
    x, y = u
    for _ in range(k % 4):
        x, y = -y, x
    return x, y
@lru_cache(None)
def neighbors(v):
    x, y = v
    dx, dy = rotate((1, 1), PHASE[x % 2, y % 2])
    return frozenset(((x-1, y), (x+1, y), (x, y-1), (x, y+1), (x+dx, y+dy)))
@lru_cache(None)
def closed(v):
    return neighbors(v) | {v}
def ball(v, r):
    result = {v}
    for _ in range(r):
        result |= set().union(*(neighbors(w) for w in result))
    return result
def g(v, u):
    x, y = v
    a, b = rotate(u, PHASE[x % 2, y % 2])
    return x+a, y+b
def canonical(points):
    return min(tuple(sorted(rotate((u[0]-v[0], u[1]-v[1]),
                                  -PHASE[v[0] % 2, v[1] % 2])
                            for u in points)) for v in points)
def support(mask, vs):
    return tuple(v for i, v in enumerate(vs) if (mask >> i) & 1)
def verify():
    # Finite phase check of the simply transitive automorphism group.
    for v in PHASE:
        for w in PHASE:
            u = g(v, w)
            assert PHASE[u[0] % 2, u[1] % 2] == (PHASE[v]+PHASE[w]) % 4
            assert {g(v, z) for z in neighbors(w)} == neighbors(u)
    vs = sorted(ball((0, 0), 2))
    assert len(vs) == 17
    idx = {v: i for i, v in enumerate(vs)}
    S = set(vs)
    clauses = set()
    for v in ball((0, 0), 4):
        a = closed(v)
        if a <= S:
            clauses.add(a)
        for w in ball(v, 2) - {v}:
            b = a ^ closed(w)
            if b <= S:
                assert b
                clauses.add(b)
    minimal = [b for b in clauses if not any(a < b for a in clauses)]
    masks = sorted(sum(1 << idx[v] for v in a) for a in minimal)
    assert len(masks) == 19
    rows = tuple(iter_unpack('<IIi', decompress(b64decode(DATA))))
    assert len(rows) == 510
    coeff = [0] * (1 << len(vs))
    for s, t, z in rows:
        assert 0 < s < len(coeff) and 0 < t < len(coeff)
        assert 1 <= s.bit_count() <= 3 and s.bit_count() == t.bit_count()
        assert canonical(support(s, vs)) == canonical(support(t, vs))
        coeff[s] += z
        coeff[t] -= z
    # Subset zeta transform evaluates the polynomial at every assignment.
    for i in range(len(vs)):
        b = 1 << i
        for base in range(0, len(coeff), b*2):
            for k in range(base, base+b):
                coeff[k+b] += coeff[k]
    root = 1 << idx[(0, 0)]
    total, lo, tight = 0, None, 0
    for a, val in enumerate(coeff):
        if not all(a & m for m in masks):
            continue
        total += 1
        value = (DENOMINATOR if a & root else 0) - val
        if lo is None or value < lo:
            lo, tight = value, 1
        elif value == lo:
            tight += 1
    assert (total, lo, tight) == (101217, EXPECTED_MIN, 3)
    print('Exact certificate:', total, 'patterns; minimum', lo, '/', DENOMINATOR,
          '; tight patterns', tight)
    code = {(0,0),(2,0),(1,2),(3,2),(2,3),(0,4),(0,5),(2,5),(3,5),
            (0,7),(2,7),(1,9),(3,9),(0,10),(2,11),(0,12),(2,12),(3,12)}
    def meets(points):
        return any((x % 4, y % 14) in code for x, y in points)
    for x in range(4):
        for y in range(14):
            v = (x, y)
            assert meets(closed(v))
            for w in ball(v, 2) - {v}:
                assert meets(closed(v) ^ closed(w))
    print('Periodic witness:', len(code), '/ 56 = 9/28; all local clauses pass')
    if '--dump' in sys.argv:
        print('vertices', vs)
        print('clause masks', masks)
        for row in rows:
            print(*row)
if __name__ == '__main__':
    verify()
