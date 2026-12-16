#!/usr/bin/env python3
"""Independent exact regression for Agent89's dominated two-minimum example.

This is a finite witness check, not a proof of the asymptotic counting theorem.
"""
from itertools import combinations, permutations
from math import gcd

H = 1_000_000
S = 350_000
T = 750_000
ROWS = [
    (350_000, 1),
    (-1, -750_000),
    (-116_663, 249_998),
    (-116_669, 250_003),
    (-116_667, 249_998),
]
EXPECTED = {(0, 1), (1, 0), (1, 1), (2, 1)}


def weight(vector):
    return sum(max(0, x) for x in vector)


def column(rows, a, b):
    return tuple(a * x + b * y for x, y in rows)


def saturation_gcd(rows):
    g = 0
    for (a, b), (c, d) in combinations(rows, 2):
        g = gcd(g, a * d - b * c)
    return g


def active_sign_classes(rows):
    # Nearest-integer rounding gives |b| <= 2H/T and |a| <= 3H/S.
    # One representative is retained with b>0, or b=0,a>0.
    amax = (3 * H) // S
    bmax = (2 * H) // T
    found = {}
    for a in range(-amax, amax + 1):
        for b in range(0, bmax + 1):
            if (b == 0 and a <= 0) or gcd(abs(a), b) != 1:
                continue
            p = column(rows, a, b)
            if weight(p) <= H:
                found[(a, b)] = p
    return found


def corner_set(active, anchor):
    corners = {}
    for ray, values in active.items():
        oriented = tuple(max(0, -x if values[anchor] > 0 else x) for x in values)
        corners[ray] = oriented
    return {
        ray for ray, vector in corners.items()
        if not any(
            other != ray and all(x <= y for x, y in zip(other_vector, vector))
            for other, other_vector in corners.items()
        )
    }


def verify(rows):
    assert tuple(sum(r[i] for r in rows) for i in range(2)) == (0, 0)
    assert saturation_gcd(rows) == 1
    u, v = column(rows, 1, 0), column(rows, 0, 1)
    assert weight(u) == S and weight(v) == T
    assert S <= T <= H
    assert weight(column(rows, 1, 1)) == T + 1 <= H
    assert weight(column(rows, -1, 1)) == S + T - 2 > H

    active = active_sign_classes(rows)
    assert set(active) == EXPECTED, active
    assert weight(active[(2, 1)]) >= T

    # Every active ray has nonzero row evaluations and distinct absolute
    # evaluations on each row (the genericity condition).
    for row_index in range(5):
        vals = [p[row_index] for p in active.values()]
        assert all(x != 0 for x in vals), (row_index, vals)
        assert len({abs(x) for x in vals}) == len(vals), (row_index, vals)

    # The row types are ++, --, -+.  The sum mediant is active, the
    # difference mediant inactive, but only u,v are minimum corners.
    sign_types = {(x > 0, y > 0) for x, y in rows}
    assert sign_types == {(True, True), (False, False), (False, True)}
    assert weight(column(rows, 1, 1)) <= H < weight(column(rows, -1, 1))
    for anchor in range(5):
        assert corner_set(active, anchor) == {(1, 0), (0, 1)}


verify(ROWS)
for permuted in permutations(ROWS):
    verify(list(permuted))


def pair_factor(s, t, h):
    g, a, b = s + t - h, h - s, h - t
    if g <= 2 or b == 0:
        return 0
    return s * t * min(g, a) * min(g, b)


assert pair_factor(20, 30, 50) == 0
assert pair_factor(20, 50, 50) == 0
assert pair_factor(20, 29, 50) == 0
assert pair_factor(20, 33, 50) > 0

print("PASS: exact saturated/generic three-type witness; four active rays;")
print("two minima in all 120 row orders; fixed-pair boundary cases")
