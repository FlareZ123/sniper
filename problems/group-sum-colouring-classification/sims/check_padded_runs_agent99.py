#!/usr/bin/env python3
"""Exact rational diagnostics for affine simplex avoidance and padded rank-one runs."""
from fractions import Fraction as F
from random import Random
from math import comb
from check_simplex_avoidance_agent99 import simplex, rank, dot


def matmul(a, b):
    return [[sum((x * y for x, y in zip(row, col)), F(0)) for col in zip(*b)] for row in a]


def scale(a, k):
    return [[k * x for x in row] for row in a]


def add(a, b):
    return [[x + y for x, y in zip(r, s)] for r, s in zip(a, b)]


def outer(u, v):
    return [[x * y for y in v] for x in u]


def trace(a):
    return sum(a[i][i] for i in range(len(a)))


def check_affine(forms):
    m, d = len(forms), len(forms[0]) - 1
    tau = min(max(map(abs, a[1:])) for a in forms)
    assert tau > 0
    eta = tau / (2 * (d + 1) * (m + 1) ** d)
    points = [(1,) + x for x in simplex(d, m)]
    assert len(points) == comb(m + d, d)
    bad = [set(x for x in points if abs(dot(a, x)) < eta) for a in forms]
    assert all(rank(s, d + 1) < d + 1 for s in bad)
    assert len(set.union(*bad)) < len(points)
    e = next(x for x in points if all(abs(dot(a, x)) >= eta for a in forms))
    assert sum(e[1:]) <= m
    return len(points)


def block(rng, d):
    # Construct exact positive PF eigenpairs with zero rows allowed. R=P-complement.
    u = [F(rng.randrange(0, 7)) for _ in range(d)]
    if not any(u):
        u[rng.randrange(d)] = F(1)
    v = [F(rng.randrange(1, 8), rng.randrange(1, 5)) for _ in range(d)]
    u = [x / dot(u, v) for x in u]
    p = [x * y for x, y in zip(u, v)]
    P = outer(u, v)
    C = [[F(rng.randrange(-7, 8), 7) for _ in range(d)] for _ in range(d)]
    row = [dot(x, p) for x in C]
    col = [dot(x, p) for x in zip(*C)]
    grand = dot(row, p)
    R = [[P[i][j] * (C[i][j] - row[i] - col[j] + grand) / 4000
          for j in range(d)] for i in range(d)]
    assert matmul(P, P) == P
    assert all(not x for row in matmul(P, R) for x in row)
    assert all(not x for row in matmul(R, P) for x in row)
    mu = F(rng.randrange(1, 9), rng.randrange(1, 6))
    A = scale(add(P, R), mu)
    # A different reference rank-one matrix, generally with a different eigenvalue.
    uu = [x * F(10000 + rng.randrange(-8, 9), 10000) for x in u]
    vv = [x * F(10000 + rng.randrange(-8, 9), 10000) for x in v]
    a0 = F(10000 + rng.randrange(-8, 9), 10000) * mu
    uu = [x / dot(uu, vv) for x in uu]
    P0 = outer(uu, vv)
    A0 = scale(P0, a0)
    eps = max(abs(x / y - 1) for r, s in zip(A, A0) for x, y in zip(r, s) if y)
    assert eps <= F(1, 100)
    assert (1 - eps) * a0 <= mu <= (1 + eps) * a0
    q = (1 + eps) / (1 - eps)
    for r, s, t in zip(A, P, P0):
        for x, y, z in zip(r, s, t):
            assert q ** -3 * z <= y <= q ** 3 * z
            assert abs(x / mu - y) <= 20 * eps * y
    k = rng.randrange(1, 9)
    power = scale(A, 1 / mu)
    for _ in range(k - 1):
        power = matmul(power, scale(A, 1 / mu))
    error = (20 * eps) ** k
    for r, s in zip(power, P):
        for x, y in zip(r, s):
            assert (1 - error) * y <= x <= (1 + error) * y
    return P, power, error


def main():
    rng = Random(99120261)
    tables = candidates = strips = 0
    for d in range(1, 6):
        for m in range(1, 9):
            for _ in range(3):
                forms = [[F(rng.randrange(-12, 13), 7 ** rng.randrange(0, 7)) for _ in range(d + 1)] for _ in range(m)]
                for a in forms:
                    if not any(a[1:]):
                        a[1] = F(1, 7 ** 6)
                candidates += check_affine(forms)
                tables += 1
                strips += m
    blocks = rings = zero_rows = 0
    for d in range(1, 7):
        for _ in range(18):
            pairs = [block(rng, d) for _ in range(rng.randrange(1, 5))]
            P, A, E = pairs[0]
            lo, hi = 1 - E, 1 + E
            for Q, B, E in pairs[1:]:
                P, A = matmul(P, Q), matmul(A, B)
                lo *= 1 - E
                hi *= 1 + E
            assert trace(P) > 0
            assert lo * trace(P) <= trace(A) <= hi * trace(P)
            blocks += len(pairs)
            zero_rows += sum(sum(not any(row) for row in P) for P, _, _ in pairs)
            rings += 1
    # Disjoint right supports, positive left supports: cross-projector trace is positive.
    P = outer([F(1), F(0)], [F(1), F(2)])
    Q = outer([F(0), F(1)], [F(3), F(1)])
    assert trace(matmul(P, Q)) == 6
    print(f"PASS {tables} affine tables, {candidates} lattice candidates, {strips} strips, {blocks} exact PF blocks, {rings} padded-run products, {zero_rows} zero rows")


if __name__ == '__main__':
    main()
