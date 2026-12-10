#!/usr/bin/env python3
"""Exact rational diagnostics for thin-strip simplex avoidance (not proof premises)."""
from fractions import Fraction as F
from random import Random
from math import comb


def simplex(d, m):
    if not d:
        yield ()
    else:
        for k in range(m + 1):
            for v in simplex(d - 1, m - k):
                yield (k,) + v


def dot(a, x):
    return sum((c * y for c, y in zip(a, x)), F(0))


def rank(rows, d):
    a = [list(map(F, x)) for x in rows]
    r = 0
    for j in range(d):
        k = next((k for k in range(r, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        v = a[r][j]
        a[r] = [t / v for t in a[r]]
        for k in range(r + 1, len(a)):
            if a[k][j]:
                v = a[k][j]
                a[k] = [t - v * u for t, u in zip(a[k], a[r])]
        r += 1
    return r


def check(forms):
    m, d = len(forms), len(forms[0])
    tau = min(max(map(abs, a)) for a in forms)
    assert tau > 0
    eta = tau / (2 * d * m ** (d - 1))
    points = list(simplex(d, m))
    assert len(points) == comb(m + d, d)
    bad = [set(x for x in points if abs(dot(a, x)) < eta) for a in forms]
    assert all(rank(s, d) < d for s in bad)
    assert len(set.union(*bad)) < len(points)
    e = next(x for x in points if all(abs(dot(a, x)) >= eta for a in forms))
    assert sum(e) <= m and sum(e) > 0
    return len(points), len(forms)


def main():
    rng = Random(9912026)
    tables = pts = strips = 0
    for d in range(1, 6):
        for m in range(1, 9):
            for _ in range(4):
                a = []
                for i in range(m):
                    row = [F(rng.randrange(-7, 8), 11 ** rng.randrange(0, 7)) for j in range(d)]
                    if not any(row):
                        row[0] = F(1, 11 ** 6)
                    a.append(row)
                p, s = check(a)
                tables += 1
                pts += p
                strips += s
    # Literal point-table differences, including zero and tiny incidental slopes.
    for t in range(2, 6):
        for _ in range(12):
            d = t - 1
            points = [[F(rng.randrange(-9, 10), 13 ** rng.randrange(0, 8)) for j in range(d)] for i in range(t)]
            points = [tuple(x) for x in points]
            if len(set(points)) != t:
                continue
            forms = [[x - y for x, y in zip(points[i], points[j])] for i in range(t) for j in range(i)]
            p, s = check(forms)
            tables += 1
            pts += p
            strips += s
    # Near-optimality of the rank-deficiency step, NOT a counterexample to robust avoidance.
    obstructions = 0
    for d in range(2, 12):
        for M in range(3, 17):
            a = tuple(F((-1) ** j * (M - 1) ** j, (M - 1) ** (d - 1)) for j in range(d))
            rows = [(1,) + (0,) * (d - 1)]
            for j in range(1, d):
                rows.append(tuple(M - 1 if k == j - 1 else 1 if k == j else 0 for k in range(d)))
            assert max(map(abs, a)) == 1
            assert rank(rows, d) == d
            assert all(sum(x) <= M for x in rows)
            assert abs(dot(a, rows[0])) == F(1, (M - 1) ** (d - 1))
            assert all(dot(a, row) == 0 for row in rows[1:])
            obstructions += 1
    print(f"PASS {tables} exact tables, {pts} lattice candidates, {strips} thin strips, {obstructions} full-rank near-null examples")


if __name__ == '__main__':
    main()
