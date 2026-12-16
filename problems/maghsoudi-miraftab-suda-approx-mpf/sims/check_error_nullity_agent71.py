#!/usr/bin/env python3
"""Exact rational checks of clean cross-ranks, nullity and inertia.

Uses actual products of cyclic exact-factor punctures and deterministic edge
perturbations. No claim that these examples exhaust possible factor pairs.
"""
from fractions import Fraction
from itertools import product
import json
import random
import numpy as np
import sympy as sp


def inertia_exact(matrix):
    a = [[Fraction(int(x)) for x in row] for row in matrix]
    pos = neg = 0
    while a:
        n = len(a)
        diagonal = next((i for i in range(n) if a[i][i]), None)
        if diagonal is not None:
            i = diagonal
            rest = [j for j in range(n) if j != i]
            pivot = a[i][i]
            pos += pivot > 0
            neg += pivot < 0
            a = [[a[j][k] - a[j][i] * a[i][k] / pivot
                  for k in rest] for j in rest]
            continue
        pair = next(((i, j) for i in range(n) for j in range(i + 1, n)
                     if a[i][j]), None)
        if pair is None:
            return int(pos), int(neg), n
        i, j = pair
        rest = [k for k in range(n) if k not in (i, j)]
        off = a[i][j]
        # Congruence elimination of [[0,off],[off,0]], signature (1,1).
        a = [[a[k][l] - (a[k][i] * a[j][l] + a[k][j] * a[i][l]) / off
              for l in rest] for k in rest]
        pos += 1
        neg += 1
    return int(pos), int(neg), 0


def cyclic(r, s, removed):
    N = r * s + 1
    d = {x % N for x in range(-(r - 1), r, 2)}
    f = {(r * x) % N for x in range(-(s - 1), s, 2)}
    B = np.array([[(v - u) % N in d for v in range(N)] for u in range(N)], dtype=np.int64)
    C = np.array([[(v - u) % N in f for v in range(N)] for u in range(N)], dtype=np.int64)
    assert np.array_equal(B @ C, np.ones((N, N), dtype=np.int64) - np.eye(N, dtype=np.int64))
    keep = [u for u in range(N) if u not in removed]
    return B[np.ix_(keep, keep)], C[np.ix_(keep, keep)]


def check(B, C, label, check_inertia=True):
    n = len(B)
    assert n >= 2 and n % 4 != 1
    P = B @ C
    E = P - (np.ones((n, n), dtype=np.int64) - np.eye(n, dtype=np.int64))
    wrong = E != 0
    e = int(wrong.sum())
    dirty = wrong.any(axis=0) | wrong.any(axis=1)
    T = np.flatnonzero(dirty).tolist()
    U = np.flatnonzero(~dirty).tolist()
    t, m = len(T), len(U)
    assert t <= 2 * e
    if not m:
        return {"label": label, "n": n, "e": e, "m": 0, "status": "empty-clean PASS"}
    R, S = B[np.ix_(U, T)], C[np.ix_(U, T)]
    B0, C0 = B[np.ix_(U, U)], C[np.ix_(U, U)]
    BT, CT, F = B[np.ix_(T, T)], C[np.ix_(T, T)], E[np.ix_(T, T)]
    degB, degC = B.sum(axis=1), C.sum(axis=1)
    r, s = int(degB[U[0]]), int(degC[U[0]])
    assert all(degB[u] == r and degC[u] == s for u in U)
    assert r > 0 and s > 0 and r % 2 == s % 2 == 0
    delta = n - 1 - r * s
    assert delta != 0
    beta, gamma = degB[T] - r, degC[T] - s
    assert np.array_equal(R @ gamma, np.full(m, delta))
    assert np.array_equal(S @ beta, np.full(m, delta))
    assert np.array_equal(R @ F.T, np.tile(beta, (m, 1)))
    assert np.array_equal(S @ F, np.tile(gamma, (m, 1)))
    assert np.array_equal(B0 @ S + R @ CT, np.ones((m, t), dtype=np.int64))
    assert np.array_equal(C0 @ R + S @ BT, np.ones((m, t), dtype=np.int64))
    Rq, Sq, Fq = map(sp.Matrix, (R, S, F))
    kr, ks, rf = Rq.rank(), Sq.rank(), Fq.rank()
    nu = t - rf
    assert kr == ks and 1 <= kr <= nu + 1
    M = np.eye(m, dtype=np.int64) + B0 @ C0
    assert np.array_equal(M, np.ones((m, m), dtype=np.int64) - R @ S.T)
    assert set(M.ravel()) <= {0, 1} and np.all(np.diag(M) == 1)
    assert sp.Matrix(M).rank() <= kr
    b, c = int(B0.sum(axis=1).max()), int(C0.sum(axis=1).max())
    assert b * c <= e
    assert m <= kr * (1 + b * c) <= (nu + 1) * (e + 1)
    assert n <= 2 * e + (nu + 1) * (e + 1)
    # Verify the exact maps on a rational nullspace basis.
    Bq, Cq = sp.Matrix(B0), sp.Matrix(C0)
    for x in Rq.T.nullspace():
        assert Sq.T * Bq * x == sp.zeros(t, 1)
        assert Cq * Bq * x == -x
    for y in Sq.T.nullspace():
        assert Rq.T * Cq * y == sp.zeros(t, 1)
        assert Bq * Cq * y == -y
    report = {"label": label, "n": n, "e": e, "m": m, "t": t,
              "cross_rank": int(kr), "error_nullity": int(nu), "status": "PASS"}
    if check_inertia:
        ib, ic = inertia_exact(B0), inertia_exact(C0)
        assert sum(ib) == sum(ic) == m
        assert ib[0] + ic[0] >= m - kr
        assert ib[1] + ic[1] >= m - kr
        assert ib[2] + ic[2] <= 2 * kr
        report["inertias"] = [ib, ic]
    return report


if __name__ == "__main__":
    examples = []
    for r, s in [(2, 4), (2, 6), (4, 4), (4, 6), (4, 8), (6, 6), (6, 8)]:
        for deleted in [(0,), (0, 1), (0, 1, 2)]:
            B, C = cyclic(r, s, set(deleted))
            examples.append(check(B, C, f"cyclic-{r}-{s}-delete-{len(deleted)}"))
    rng = random.Random(7105338)
    for j in range(24):
        B, C = cyclic(4, 6, {0})
        for _ in range(1 + j % 3):
            mat = B if rng.randrange(2) == 0 else C
            u, v = rng.sample(range(len(B)), 2)
            mat[u, v] = mat[v, u] = 1 - mat[u, v]
        examples.append(check(B, C, f"seeded-perturbation-{j}"))
    print(json.dumps({"cases": examples, "total": len(examples),
                      "nonempty_clean": sum(x["m"] > 0 for x in examples)}, indent=2))
