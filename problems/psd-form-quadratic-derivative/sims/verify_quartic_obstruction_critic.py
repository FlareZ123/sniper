#!/usr/bin/env python3
"""Independent exact sparse coefficient check for the sextic obstruction.
No external dependencies. The universal proof is the accompanying manuscript.
"""
from collections import defaultdict
from itertools import combinations
from math import prod


def clean(p):
    return {a: c for a, c in p.items() if c}


def sextic(m):
    p = {}
    for i in range(m):
        p[((i, 6),)] = 31
        for j in range(m):
            if i != j:
                p[tuple(sorted(((i, 4), (j, 2))))] = -30
    for i, j, k in combinations(range(m), 3):
        p[((i, 2), (j, 2), (k, 2))] = 90
    return p


def derivative(p, i, k):
    out = defaultdict(int)
    for a, c in p.items():
        e = dict(a).get(i, 0)
        if e < k:
            continue
        b = tuple((j, f-k if j == i else f) for j, f in a
                  if j != i or f > k)
        out[b] += c * prod(range(e-k+1, e+1))
    return clean(out)


def linear_combination(*terms):
    out = defaultdict(int)
    for c, p in terms:
        for a, d in p.items():
            out[a] += c*d
    return clean(out)


def pure_sum(p, m, k):
    return linear_combination(*((1, derivative(p, i, k)) for i in range(m)))


def verify(m):
    p = sextic(m)
    f = pure_sum(p, m, 4)
    lap = pure_sum(p, m, 2)
    expected_lap = {((i, 4),): 30*31 - 60*(m-1) for i in range(m)}
    expected_lap.update({((i, 2), (j, 2)): -720 + 180*(m-2)
                         for i, j in combinations(range(m), 2)})
    assert lap == clean(expected_lap)
    lap2 = pure_sum(lap, m, 2)
    a, b = m*m-9*m+39, 2*m-33
    assert a > 0 and b > 0
    assert f == {((i, 2),): -360*b for i in range(m)}
    assert lap2 == {((i, 2),): 360*a for i in range(m)}
    assert linear_combination((a, f), (b, lap2)) == {}
    for i in range(m):
        d = derivative(p, i, 2)
        for j in range(m):
            assert d.get(((j, 4),), 0) == (930 if i == j else -60)
    for i, j in combinations(range(m), 2):
        d = derivative(derivative(p, i, 1), j, 1)
        assert d and d[tuple(sorted(((i, 3), (j, 1))))] == -240
        assert all({k for k, e in exps if e % 2} == {i, j} for exps in d)
    print(f'm={m}: {len(p)} terms; Q annihilates P, Delta^2 P = {360*a} ||x||^2; rank certificate PASS')


if __name__ == '__main__':
    for m in range(17, 25):
        verify(m)
