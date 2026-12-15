#!/usr/bin/env python3
"""Exact certificates and a pointwise decoder for Agent42's bounded-gap proof.

No dependency beyond Python 3. The full period is not enumerated.
"""
from functools import lru_cache
from random import Random
from math import gcd

P = (0, 2, 3, 4, 7, 11, 12, 14)
Q57 = ((34, 13), (51, 12), (32, 13), (10, 44), (7, 51), (35, 6), (8, 44))
U = {0, 3, 4, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 26, 30, 31, 32}
V = set(range(34)) - U
DEPTH = 57
M = 57**DEPTH
B = 16*M
POW = [57**i for i in range(DEPTH+1)]


def pts(a, d, mod):
    return tuple(sorted((a+d*p) % mod for p in P))


def sd(w):
    return {x+y for x in w for y in w}, {x-y for x in w for y in w}


def runs(w):
    return {x for x in w if x-1 not in w}


def excess(w):
    s, d = sd(w)
    return len(s)-len(d)


BASE = {r: (a, d) for a, d in Q57 for r in pts(a, d, 57)}
assert sorted(BASE) == list(range(1, 57))


def quotient(miss, q):
    """Affine tile in the punctured quotient containing coset q != miss."""
    a, d = BASE[(q-miss) % 57]
    return (a+miss) % 57, d


def lift(a, d, mod, anchor=None):
    """If this quotient tile meets zero, anchor its zero-coset point."""
    if anchor is not None:
        p0 = next((p for p in P if (a+d*p) % 57 == 0), None)
        if p0 is not None:
            a = (anchor-d*p0) % mod
    return a, d


def selected(a, d, q, mod):
    return next((a+d*p) % mod for p in P if (a+d*p) % 57 == q)


def punctured(level, hole, x):
    """Return the tile through x in Z/(57**level) minus {hole}."""
    mod = POW[level]
    x = (x-hole) % mod
    assert x != 0
    if level == 1:
        a, d = BASE[x]
    else:
        q = x % 57
        if q == 0:
            a, d = punctured(level-1, 0, x//57)
            a, d = 57*a, 57*d
        else:
            a, d = BASE[q]
            z = selected(a, d, q, mod)
            if x != z:
                a, d = punctured(level-1, z//57, x//57)
                a, d = q+57*a, 57*d
    return (a+hole) % mod, d % mod


@lru_cache(None)
def make_plan(levels):
    """All chosen corner levels. Move one original hole at each chosen level."""
    assert tuple(sorted(set(levels))) == levels
    m = len(levels)
    assert 1 <= m <= 57 and m % 8 == 1
    assert all(2 <= j <= DEPTH for j in levels)
    original = [0] + [r for a, d in Q57[:(m-1)//8] for r in pts(a, d, 57)]
    assert len(set(original)) == m
    old = set(original)
    moves = {}
    for j in range(2, DEPTH+1):
        original = [57*x for x in original]
        if j in levels:
            moves[j] = original.pop(0)
        else:
            moves[j] = None
    assert not original
    return old, moves


def corners_complement(levels, x, level=DEPTH):
    """Decode the complement of the chosen corners, using the hole plan."""
    old, moves = make_plan(levels)
    mod = POW[level]
    x %= mod
    if level == 1:
        assert x not in old
        return BASE[x]
    anchor = moves[level]
    miss = 0 if anchor is None else 1
    q = x % 57
    if q == miss:
        if q == 0:
            a, d = corners_complement(levels, x//57, level-1)
            return 57*a, 57*d
        a, d = punctured(level-1, 0, x//57)
        return q+57*a, 57*d
    a, d = lift(*quotient(miss, q), mod, anchor)
    z = selected(a, d, q, mod)
    if x == z:
        return a, d
    if q == 0:
        a, d = corners_complement(levels, x//57, level-1)
        return 57*a, 57*d
    a, d = punctured(level-1, z//57, x//57)
    return q+57*a, 57*d


COPIES = [(t, j) for j, t in enumerate((t for t in range(16) for _ in range((3*t) % 8)), 2)]
assert len(COPIES) == 56
CORNER_TO_SHIFT = {POW[DEPTH-j]: t for t, j in COPIES}
OUTER = {x: tuple(j for t, j in COPIES if (x-t) % 16 in P) for x in range(16)}


def crt(x, y):
    return y + M * (((x-y)*pow(M, -1, 16)) % 16)


def tile_of(r):
    """Decode one tile in Z/BZ, without constructing its huge partition."""
    r %= B
    x, y = r % 16, r % M
    t = CORNER_TO_SHIFT.get(y)
    if t is not None and (x-t) % 16 in P:
        return crt(t, y), crt(1, 0)
    a, d = corners_complement(OUTER[x], y)
    return crt(x, a), crt(0, d)


def check_tile(decoder, mod, x):
    a, d = decoder(x)
    tile = pts(a, d, mod)
    assert len(set(tile)) == 8 and x in tile and d % mod != 0
    for y in tile:
        assert pts(*decoder(y), mod) == tile, (mod, x, y)


def finite_checks():
    s, d = sd(P)
    assert (len(s), len(d), sum(P)) == (26, 25, 53)
    residues = [r for a, d in Q57 for r in pts(a, d, 57)]
    assert sorted(residues) == list(range(1, 57))
    for w, expected in [(U, (60, 61, 5, 3)), (V, (56, 57, 7, 5))]:
        s, d = sd(w)
        assert (len(s), len(d), len(runs(s)), len(runs(d))) == expected
    s, _ = sd(U)
    assert runs(s) == {0, 3, 6, 56, 60}
    positive, _ = sd(U-{0})
    assert runs(s)-positive == {0, 3}
    assert gcd(16, 57) == 1 and sum((3*t) % 8 for t in range(16)) == 56
    assert len(set(CORNER_TO_SHIFT)) == 56
    for x, levels in OUTER.items():
        assert len(levels) == sum((3*(x-p)) % 8 for p in P)
        assert len(levels) % 8 == 1
        make_plan(levels)
    print('finite witnesses PASS; outer occupancies:', [len(OUTER[x]) for x in range(16)])


def decoder_checks():
    # Exhaustive validation of the actual subgroup lift at two levels.
    for hole in (0, 1, 1234):
        mod = POW[2]
        for x in range(mod):
            if x != hole:
                check_tile(lambda y: punctured(2, hole, y), mod, x)
    # Universal-hole plans with 1 selected corner: exhaustive in a small prefix.
    for levels in ((2,), (3,)):
        level = max(levels)
        mod = POW[level]
        holes = {POW[level-j] for j in levels}
        # Full level 2, deterministic samples at level 3.
        xs = range(mod) if level == 2 else range(0, mod, 97)
        for x in xs:
            if x not in holes:
                check_tile(lambda y: corners_complement(levels, y, level), mod, x)
    # Exercise every horizontal tile and every corner (including vertical fibres).
    for y in CORNER_TO_SHIFT:
        for x in range(16):
            check_tile(tile_of, B, crt(x, y))
    rng = Random(4257)
    for _ in range(1000):
        check_tile(tile_of, B, rng.randrange(B))
    print('pointwise decoder PASS; period has', len(str(B)), 'decimal digits')


def arithmetic_checks():
    t = B//8
    for m in (0, 1, 14*B):
        q = 34*(3*m+3)
        assert q+20 <= 1430*B+m
        assert 1430*B+q+10*(t+1) <= 3000*B
    for k in (14*t+8, 14*t+9, 15*t+7, 15*t+8, 100*t+17):
        L, r = divmod(k-8, t)
        u = r+2
        assert L >= 14 and 2 <= u <= t+1 and k == t*L+6+u
        assert 8*k+3000*B >= B*(1430+L)+34*(42*B+3)+10*(t+1)
    print('threshold arithmetic PASS')


if __name__ == '__main__':
    finite_checks()
    decoder_checks()
    arithmetic_checks()
