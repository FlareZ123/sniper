#!/usr/bin/env python3
"""Exact pair-of-color-classes census for the ten-vertex rainbow theorem.

Python 3, standard library only. Edge masks encode unordered pairs, and
matching masks encode subsets of the 945 perfect matchings of K_10.
"""
from itertools import combinations
from functools import lru_cache
from math import comb

V = tuple(range(10))
E = list(combinations(V, 2))
I = {e: i for i, e in enumerate(E)}


def edge(a, b):
    return 1 << I[tuple(sorted((a, b)))]


def indices(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


@lru_cache(None)
def perfect(v):
    if not v:
        return (0,)
    a, *rest = v
    return tuple(edge(a, b) | p for b in rest
                 for p in perfect(tuple(x for x in rest if x != b)))


P = perfect(V)
assert len(P) == len(set(P)) == 945
PAIR = {}
for i, j in combinations(range(len(E)), 2):
    if len(set(E[i] + E[j])) == 4:
        x = (1 << i) | (1 << j)
        PAIR[x] = sum(1 << k for k, p in enumerate(P) if p & x == x)


def bad(q, valid):
    out = 0
    for i, j in combinations(indices(q), 2):
        out |= PAIR.get((1 << i) | (1 << j), 0)
    return out & valid


def covers(m):
    missing = sum(edge(2*i, 2*i+1) for i in range(m))
    valid = sum(1 << i for i, p in enumerate(P) if not p & missing)
    free = tuple(range(2*m, 10))
    # Record: edge mask, mask of degree-two centers, bad-PM mask.
    A = [(p, 0, bad(p, valid)) for p in P if not p & missing]
    B = []
    for a, b in combinations(free, 2):
        rest = tuple(x for x in V if x not in (a, b))
        for x, y in combinations(rest, 2):
            r = tuple(z for z in rest if z not in (x, y))
            b1 = edge(a, x) | edge(a, y)
            if b1 & missing:
                continue
            for u, v in combinations(r, 2):
                b2 = edge(b, u) | edge(b, v)
                if b2 & missing:
                    continue
                for p in perfect(tuple(z for z in r if z not in (u, v))):
                    q = b1 | b2 | p
                    if not q & missing:
                        B.append((q, (1 << a) | (1 << b), bad(q, valid)))
    assert len({x[0] for x in B}) == len(B)
    return valid, A, B


def generators(m):
    def perm(swaps):
        p = list(V)
        for a, b in swaps:
            p[a], p[b] = p[b], p[a]
        return [edge(p[a], p[b]) for a, b in E]
    return ([perm([(2*i, 2*i+1)]) for i in range(m)]
            + [perm([(2*i, 2*i+2), (2*i+1, 2*i+3)]) for i in range(m-1)]
            + [perm([(i, i+1)]) for i in range(2*m, 9)])


def representatives(m, C):
    """One member per orbit under all relabelings preserving missing edges."""
    unseen = {x[0]: x for x in C}
    all_edges = set(unseen)
    gs = generators(m)
    out = []
    while unseen:
        q, x = unseen.popitem()
        out.append(x)
        todo = [q]
        for q in todo:
            ii = tuple(indices(q))
            for g in gs:
                q2 = sum(g[i] for i in ii)
                assert q2 in all_edges
                if q2 in unseen:
                    del unseen[q2]
                    todo.append(q2)
    return out


def pair_stats(C, D):
    minimum, positive, maxzero, checked = 10000, 10000, 0, 0
    for x, xc, xb in C:
        zeros = 0
        for y, yc, yb in D:
            if x & y or xc & yc:
                continue
            checked += 1
            n = (xb & yb).bit_count()
            minimum = min(minimum, n)
            if n:
                positive = min(positive, n)
            else:
                zeros += 1
        maxzero = max(maxzero, zeros)
    assert checked > 0
    return minimum, positive, maxzero, checked


EXPECTED = [
    (945, 945, 56700, 1, 1, 101, 135, 2, 4, 4, 73),
    (840, 840, 32760, 1, 4, 94, 124, 2, 3, 3, 46),
    (750, 750, 16290, 3, 12, 88, 115, 2, 2, 2, 21),
    (672, 672, 6048, 4, 14, 82, 106, 2, 2, 0, 22),
    (604, 604, 936, 5, 6, 77, 99, 1, 2, 0, 1),
    (544, 544, 0, 2, 0, 71, 0, 0, 0, 0, 24),
]


def main():
    print('m P A B orbitsA orbitsB maxA maxB minAA minAB minBB lower')
    for m in range(6):
        valid, A, B = covers(m)
        ra, rb = representatives(m, A), representatives(m, B)
        s, a = 5-m, 3+m
        U = max(x[2].bit_count() for x in A)
        W = max((x[2].bit_count() for x in B), default=0)
        aa, posaa, zeroaa, caa = pair_stats(ra, A)
        ab, _, _, cab = pair_stats(ra, B) if s else (0, 0, 0, 0)
        bb, _, _, cbb = pair_stats(rb, B) if s >= 2 else (0, 0, 0, 0)
        lower = (valid.bit_count() - a*U - s*W
                 + comb(a, 2)*aa + a*s*ab + comb(s, 2)*bb)
        if m == 5:
            assert posaa == 2 and zeroaa == 1
            lower = valid.bit_count() - 8*U + posaa*(comb(8, 2)-4*zeroaa)
        row = (valid.bit_count(), len(A), len(B), len(ra), len(rb),
               U, W, aa, ab, bb, lower)
        assert row == EXPECTED[m] and lower > 0
        print(m, *row)
        print('  checked ordered representative pairs:', caa, cab, cbb,
              '; AA minimum positive / max zero partners:', posaa, zeroaa)
    print('PASS: all six minimal-color-cover regimes have a rainbow matching.')


if __name__ == '__main__':
    main()
