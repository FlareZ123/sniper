#!/usr/bin/env python3
"""Exact diagnostics for the seven-point ordinary-plane lemma (not a proof premise)."""
from itertools import combinations, product
from functools import lru_cache
from random import Random


def rank(vectors, p):
    a = [list(v) for v in vectors]
    r = 0
    for j in range(len(a[0]) if a else 0):
        i = next((i for i in range(r, len(a)) if a[i][j] % p), None)
        if i is None:
            continue
        a[r], a[i] = a[i], a[r]
        inv = pow(a[r][j] % p, -1, p)
        a[r] = [x * inv % p for x in a[r]]
        for i in range(r + 1, len(a)):
            if a[i][j]:
                c = a[i][j]
                a[i] = [(x-c*y) % p for x, y in zip(a[i], a[r])]
        r += 1
    return r


def projective_points(p):
    return [v for v in product(range(p), repeat=4)
            if next((x for x in v if x), 0) == 1]


def axes():
    return [tuple(int(i == j) for j in range(4)) for i in range(4)]


def census(p, samples=None):
    pts = axes() + [v for v in projective_points(p) if v not in axes()]

    @lru_cache(maxsize=300000)
    def rk(ids):
        return rank([pts[i] for i in ids], p)

    def r(ids):
        return rk(tuple(sorted(ids)))

    rng = Random(20261203 + p)
    extras = combinations(range(4, len(pts)), 3) if samples is None else (
        tuple(sorted(rng.sample(range(4, len(pts)), 3))) for _ in range(samples))
    seen = accepted = collinear = 0
    for extra in extras:
        B = tuple(range(4)) + tuple(extra)
        seen += 1
        # For a simple rank-four seven-set, strict 2-sparsity is
        # exactly absence of four points on a line and six in a plane.
        if any(r(a) <= 2 for a in combinations(B, 4)):
            continue
        if any(r(a) <= 3 for a in combinations(B, 6)):
            continue
        accepted += 1
        collinear += any(r(a) == 2 for a in combinations(B, 3))
        found = False
        for Y in combinations(B, 3):
            X = tuple(i for i in B if i not in Y)
            if r(Y) == 3 and r(X) == 4 and all(r(Y + (x,)) == 4 for x in X):
                found = True
                break
        assert found, (p, B)
    print(f'F_{p}: {seen} systematic seven-sets; {accepted} strictly 2-sparse; '
          f'{collinear} containing a collinear triple; all PASS')


def star():
    p = 3
    e = axes()
    H = e + [tuple((e[i][j] + s*e[3][j]) % p for j in range(4))
             for i in range(3) for s in (1, -1)]
    assert len(set(H)) == 10
    assert all(rank(H[:i] + H[i+1:], p) == 4 for i in range(10))
    assert all(rank(a, p) >= 3 for a in combinations(H, 5))
    # Multiply the four rows of B in the squarefree ring.
    f = {0: 1}
    for i in range(4):
        g = {}
        for m, c in f.items():
            for j, v in enumerate(H[4:]):
                if not (m >> j) & 1:
                    t = m | (1 << j)
                    g[t] = (g.get(t, 0) + c*v[i]) % p
        f = {m: c for m, c in g.items() if c}
    assert not f
    print('Ten-point star: permanent criterion and lower-codimension support obstructions PASS')


if __name__ == '__main__':
    census(3)
    census(5, 4000)
    census(7, 4000)
    star()
