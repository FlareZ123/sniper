#!/usr/bin/env python3
"""Exact necessary-angle census for seven congruent spherical triangles/quadrilaterals.
No external libraries. Rank-deficient systems are conservatively retained, not
removed by floating-point feasibility. See proof.md for why the census covers
all possible tilings. Run: python3 check_angles.py
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations


def comps(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in comps(n - a, k - 1):
            yield (a,) + b


def rref(rows, k):
    """Unique rational reduced row-echelon basis, or None if inconsistent."""
    M = [list(map(F, row)) for row in rows]
    i = 0
    for j in range(k):
        t = next((t for t in range(i, len(M)) if M[t][j]), None)
        if t is None:
            continue
        M[i], M[t] = M[t], M[i]
        q = M[i][j]
        M[i] = [x / q for x in M[i]]
        for t in range(len(M)):
            if t != i and M[t][j]:
                q = M[t][j]
                M[t] = [x - q * y for x, y in zip(M[t], M[i])]
        i += 1
    if any(row[-1] for row in M[i:]):
        return None
    return tuple(tuple(row) for row in M[:i])


def implied(basis, row, k):
    v = list(map(F, row))
    for b in basis:
        j = next(j for j in range(k) if b[j])
        q = v[j]
        v = [x - q * y for x, y in zip(v, b)]
    return not any(v)


def census(p, k):
    assert (p, k) in {(7, 3), (7, 4)}
    angle_sum = F(k - 2) + F(4, p)
    lower = F(2, p)
    # q=1: a straight angle and at least two genuine corners.
    # q=2: at least three genuine corners, no straight angle.
    # With k=4 and a non-edge-to-edge tiling, T=2 and every vertex
    # has degree three, so the numbers of genuine corners are 2,3.
    pats = tuple((v, q) for q in (1, 2)
                 for n in (range(q + 1, (q * p - 1) // 2 + 1)
                           if k == 3 else (q + 1,))
                 for v in comps(n, k))
    base = (1,) * k + (angle_sum,)
    target = p * (k - 2) + 4
    counts = (p,) * k

    @lru_cache(None)
    def dp(allowed, remaining, t, v, start):
        if not any(remaining):
            return () if t > 0 and 2 * v - t == target else None
        if v >= 2 * p - 4 or 2 * v - t >= target:
            return None
        for j in range(start, len(allowed)):
            a, q = allowed[j]
            if all(x <= y for x, y in zip(a, remaining)):
                rest = dp(allowed, tuple(y - x for x, y in zip(a, remaining)),
                          t + (q == 1), v + 1, j)
                if rest is not None:
                    return ((a, q),) + rest
        return None

    seen = set()
    surviving = []
    for a, q in pats:
        if q != 1:
            continue
        # Any consistent full equation system has a basis consisting of
        # the angle sum, one independent T equation, and 0..k-2 others.
        for n in range(k - 1):
            for extra in combinations(pats, n):
                equations = (base, a + (q,)) + tuple(b + (r,) for b, r in extra)
                B = rref(equations, k)
                if B is None or B in seen:
                    continue
                seen.add(B)
                if len(B) == k:
                    sol = tuple(row[-1] for row in B)
                    if tuple(sorted(sol)) != sol or not all(lower < x < 1 for x in sol):
                        continue
                # If rank deficient, deliberately do NOT filter by angle
                # feasibility. All actual vertex equations must be implied.
                allowed = tuple((b, r) for b, r in pats if implied(B, b + (r,), k))
                witness = dp(allowed, counts, 0, 0, 0)
                if witness is not None:
                    surviving.append((B, witness))
    print(f'p={p}, sides={k}, patterns={len(pats)}, bases={len(seen)}, surviving={len(surviving)}')
    for B, w in surviving:
        print('rank', len(B), 'angles', tuple(row[-1] for row in B), 'witness', w)
    return surviving


if __name__ == '__main__':
    assert census(7, 3) == []
    quad = census(7, 4)
    assert len(quad) == 1 and len(quad[0][0]) == 4
    assert tuple(row[-1] for row in quad[0][0]) == tuple(F(i, 7) for i in (3, 4, 5, 6))
    print('PASS: no triangular pattern; sole quadrilateral angle multiset (3,4,5,6)/7')
