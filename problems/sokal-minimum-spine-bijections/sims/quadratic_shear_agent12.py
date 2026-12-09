#!/usr/bin/env python3
"""Exact diagnostics for the quadratic coordinate shear (not a minor scan)."""
from fractions import Fraction as F

ALPHA = F(1, 8)
ZERO = (F(0),) * 3
ONE = (F(1), F(0), F(0))


def poly(d, v):
    p = list(ZERO)
    p[d] = F(v)
    return tuple(p)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def neg(a):
    return tuple(-x for x in a)


def mul(a, b):
    return tuple(sum(a[k] * b[d-k] for k in range(d+1)) for d in range(3))


def put(A, i, j, p):
    v = add(A.get((i, j), ZERO), p)
    if v == ZERO:
        A.pop((i, j), None)
    else:
        A[i, j] = v


def product(A, B):
    rows = {}
    for (i, j), p in B.items():
        rows.setdefault(i, []).append((j, p))
    C = {}
    for (i, k), p in A.items():
        for j, q in rows.get(k, []):
            put(C, i, j, mul(p, q))
    return C


def plus(A, B):
    C = A.copy()
    for (i, j), p in B.items():
        put(C, i, j, p)
    return C


def checkerboard(A):
    return {ij: neg(p) if (ij[0] - ij[1]) % 2 else p for ij, p in A.items()}


def shifted(A, n):
    C = {(0, 0): ONE}
    C.update({(i+1, j+1): p for (i, j), p in A.items() if i+1 < n and j+1 < n})
    return C


def data(M, n):
    r = [min(F(M), ALPHA * max(0, i-1)) for i in range(n+2)]
    ell = [F(0)] * (n+2)
    for i in range(1, n+1):
        ell[i+1] = ell[i] + r[i] * (r[i]-r[i-1])
    s = [F(0)] + [F(i, i+1) * (1+r[i-1]) for i in range(1, n+2)]
    p = [F(0)] * (n+2)
    for i in range(2, n+2):
        p[i] = F(i-1, i+1)*(ell[i-1]+r[i-2]+F(1, 2))
    V = [F(0)] * (n+2)
    for i in range(2, n+2):
        V[i] = s[i-1]-r[i]
    E = [F(0)] * (n+2)
    for i in range(2, n+1):
        E[i] = p[i]-r[i+1]*V[i]-ell[i+1]
    return r, ell, s, p, V, E


def run():
    scalar = factor = predecessor = 0
    for M in range(65):
        n = 8*M+20
        r, ell, s, p, V, E = data(M, n)
        N = 8*M+1
        for i in range(2, n+1):
            assert V[i] >= 0 and E[i] >= 0 and E[i] <= V[i]*V[i+1], (M, i)
            if M == 0:
                assert E[i] == F(i-1, 2*(i+1))
            elif i == 2:
                assert E[i] == F(11, 192) and V[i]*V[i+1]-E[i] == F(19, 192)
            elif 3 <= i < N:
                assert E[i] == (1-2*ALPHA)*(1-6*ALPHA)*F(i-1, 2*(i+1))
                assert V[i]*V[i+1]-E[i] == (6*ALPHA**2-4*ALPHA+1)*F(i-1, 2*(i+1))
            elif i >= N+2:
                assert E[i] == F(1, 2)-F(1, i+1)*(M+1+M*ALPHA)+F(M*(M+1), i*(i+1))
                assert V[i]*V[i+1]-E[i] == F(1, 2)-F(1, i+1)*(M+1-M*ALPHA)
            scalar += 1
        if M > 10:
            continue
        I = {(i, i): ONE for i in range(n)}
        G = {(i, i-1): poly(0, i+1) for i in range(1, n)}
        B, T, Tinv, U0, P = [I.copy() for _ in range(5)]
        for i in range(1, n):
            g = i+1
            B[i, i-1] = poly(1, i)
            h = g*r[i]
            put(T, i, i-1, poly(1, h))
            put(Tinv, i, i-1, poly(1, -h))
            put(U0, i, i-1, poly(1, g*(r[i+1]-r[i])))
            put(P, i, i-1, poly(1, g*V[i+1]))
            if i >= 2:
                B[i, i-2] = poly(2, F(i*(i-1), 2))
                put(T, i, i-2, poly(2, g*i*ell[i]))
                put(Tinv, i, i-2, poly(2, g*i*(r[i]*r[i-1]-ell[i])))
                put(P, i, i-2, poly(2, g*i*E[i]))
        assert product(T, Tinv) == I == product(Tinv, T)
        Tminus = shifted(T, n)
        for a in (0, 1, 7):
            Ga = {ij: poly(0, a*p0[0]) for ij, p0 in G.items() if a}
            K = product(product(product(Tinv, plus(I, Ga)), B), Tminus)
            assert K == product(plus(U0, Ga), P), (M, a)
            factor += 1
        S, Sinv = checkerboard(T), checkerboard(Tinv)
        J = product(product(shifted(Sinv, n), B), S)
        for q in range(N+1, n-2):
            assert J[q, q-1] == poly(1, q-M)
            assert J[q+1, q-1] == poly(2, (q+1)*(F(q, 2)-M+M*ALPHA))
            for i in (q+1, q+2):
                assert product(S, G).get((i, q-1), ZERO) == product(G, S).get((i, q-1), ZERO)
            predecessor += 1
    print(f'PASS {scalar} scalar bands, {factor} exact full factorization identities, {predecessor} saturated predecessor identities')


if __name__ == '__main__':
    run()
