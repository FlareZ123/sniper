#!/usr/bin/env python3
"""Diagnostics for the low-real-rank residual and exterior second-moment lemmas.

The exterior and leverage/sensitivity tests are exact. The large-instance LP
rounding checks are numerical diagnostics, not premises of either proof.
Requires Python 3, NumPy, SymPy, and SciPy.
"""
from itertools import combinations, product
from math import ceil, log, sqrt
from random import Random
import numpy as np
import sympy as sp
from scipy.optimize import linprog


def rank2(cols):
    piv = {}
    for x in cols:
        while x:
            h = x.bit_length() - 1
            if h in piv:
                x ^= piv[h]
            else:
                piv[h] = x
                break
    return len(piv)


def exterior_degree(B, r):
    # Coefficient mask represented as a set of monomial masks.
    P = {0}
    for b in B:
        Q = set(P)
        for s in P:
            t = b & ~s
            while t:
                j = t & -t
                Q.symmetric_difference_update([s | j])
                t ^= j
        P = Q
    return max(s.bit_count() for s in P)


def exterior_prediction(B, r):
    u = 0
    for b in B:
        u ^= b
    cols = []
    for j in range(r):
        c = u if (u >> j) & 1 else 0
        for b in B:
            if (b >> j) & 1:
                c ^= b
        assert not ((c >> j) & 1)
        cols.append(c)
    R = rank2(cols)
    assert R % 2 == 0
    return R + int(rank2(cols + [u]) > R), tuple(cols)


def sensitivity_exact(A):
    rows = A.T.rref()[1]
    R = A[list(rows), :]
    r, n = R.shape
    vals = [sp.Rational(0) for _ in range(n)]
    for I in combinations(range(n), r - 1):
        Q = R[:, list(I)].T
        # Empty matrix needs explicitly r columns.
        if r == 1:
            v = sp.Matrix([1])
        else:
            ns = Q.nullspace()
            if len(ns) != 1:
                continue
            v = ns[0]
        w = (v.T * R)
        norm = sum(abs(a) for a in w)
        assert norm > 0
        vals = [max(a, abs(x) / norm) for a, x in zip(vals, w)]
    assert sum(vals) <= r
    return vals


def exact_checks():
    rng = Random(20261202)
    ext = 0
    for r in range(1, 9):
        for _ in range(250):
            m = rng.randrange(1, min(2**r, 35) + 1, 2)
            B = rng.sample(range(2**r), m)
            pred, M = exterior_prediction(B, r)
            assert exterior_degree(B, r) == pred
            c = rng.choice(B)
            B2 = [b ^ c for b in B]
            pred2, M2 = exterior_prediction(B2, r)
            assert M2 == M
            assert exterior_degree(B2, r) == pred2
            ext += 2
    leverage = sens = 0
    for _ in range(80):
        b = rng.randint(1, 4)
        n = rng.randint(b + 1, 9)
        A = sp.Matrix([[rng.choice([-1, 1]) for _ in range(n)] for _ in range(b)])
        G = A * A.T
        W = sp.eye(b) + G
        H = W.inv()
        for j in range(n):
            a = A[:, j]
            ell = (a.T * H * a)[0]
            assert 0 < ell < 1
            assert (W - a * a.T).det() == W.det() * (1 - ell)
            leverage += 1
        sensitivity_exact(A)
        sens += 1
    print(dict(exterior_cases=ext, exact_leverage_checks=leverage, exact_sensitivity_cases=sens))


def numerical_rounding_checks():
    rng = np.random.default_rng(20261202)
    # Three independent column groups, all four antipodal row types.
    # n is large enough that the finite certificate is nontrivial.
    N = 2048
    A = np.repeat(np.array(list(product([1., -1.], repeat=2)))[:, :], 1, axis=0)
    A = np.column_stack([np.ones(4), A])
    A = np.repeat(A, [N//4, N//4, N//2], axis=1)
    b, n = A.shape
    assert n == N and np.all(np.sum(A == -1, axis=1) % 2 == 0)
    r = np.linalg.matrix_rank(A)
    G = A @ A.T
    H = np.linalg.inv(np.eye(b) + G)
    ell = np.einsum('ij,ji->i', A.T, H @ A)
    tau = max(ell) * 1.01
    eta = sqrt(2 * tau * log(8*N))
    beta = sqrt(log(8*b)/2)
    t0 = sqrt(2*r*log(4*b))
    t = t0 + beta + 4
    zeta = t*r/N
    assert zeta < 1
    j = int(np.argmin(ell))
    # Find exact target with box bound; numerical LP is used solely as a test.
    zres = linprog(np.zeros(n), A_eq=A, b_eq=t*A[:, j], bounds=[(-zeta, zeta)]*n, method='highs')
    assert zres.success
    z = zres.x
    assert np.max(np.abs(A@z-t*A[:, j])) < 1e-6
    a = (1-zeta)/(1+eta)
    h = int(N*(eta+zeta)/(1+eta)+r+1)
    good = 0
    for _ in range(20):
        y = rng.choice([-1., 1.], n)
        py = A.T @ (H @ (A @ y))
        err = H @ (A @ y)
        if np.max(np.abs(py)) > eta or np.max(np.abs(err)) > beta:
            continue
        x = a*(y-py)+z
        assert np.max(np.abs(x)) <= 1+1e-8
        target = A @ x
        assert min(abs(target)) >= t0 + 4 - 1e-6
        vres = linprog(-y, A_eq=A, b_eq=target, bounds=[(-1.,1.)]*n, method='highs')
        assert vres.success
        v = vres.x
        F = np.flatnonzero(abs(v) < 1-1e-7)
        assert len(F) <= r
        u = np.where(v >= 0, 1., -1.)
        found = False
        for w in product([-1.,1.], repeat=len(F)):
            u[F] = w
            if np.max(abs(A @ u-target)) <= t0+1e-6:
                if np.sum(u == -1) % 2:
                    u[0] *= -1
                assert np.all(A @ u != 0)
                assert np.sum(u != y) <= h
                found = True
                break
        assert found
        good += 1
    assert good >= 10
    print(dict(n=n, rank=int(r), good_rounding_trials=good, h=h))


if __name__ == '__main__':
    exact_checks()
    numerical_rounding_checks()
