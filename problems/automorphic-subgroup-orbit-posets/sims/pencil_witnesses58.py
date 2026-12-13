"""Finite exact regressions for alternating-pencil witnesses, not a proof of classification.
Requires numpy; all arithmetic below is integer arithmetic reduced modulo p.
"""
from itertools import product
import numpy as np


def inverse(A, p):
    n = len(A)
    W = np.concatenate((A % p, np.eye(n, dtype=np.int64)), axis=1)
    for i in range(n):
        j = next(j for j in range(i, n) if W[j, i] % p)
        W[[i, j]] = W[[j, i]]
        W[i] = W[i] * pow(int(W[i, i]), -1, p) % p
        for j in range(n):
            if i != j:
                W[j] = (W[j] - W[j, i] * W[i]) % p
    return W[:, n:]


def sing(e):
    n = 2*e+1
    S = np.zeros((n, n), dtype=np.int64)
    T = S.copy()
    for j in range(e):
        S[j, e+1+j] = 1
        S[e+1+j, j] = -1
        T[j+1, e+1+j] = 1
        T[e+1+j, j+1] = -1
    return S, T


def sympow(U, e, p):
    """Columns: images of s^(e-i)*t^i in homogeneous polynomials."""
    M = np.zeros((e+1, e+1), dtype=np.int64)
    for i in range(e+1):
        c = np.array([1], dtype=np.int64)
        for k in range(e-i):
            c = np.convolve(c, U[:, 0]) % p
        for k in range(i):
            c = np.convolve(c, U[:, 1]) % p
        M[:, i] = c
    return M


def covariance(p, e):
    S, T = sing(e)
    checks = 0
    for a,b,c,d in product(range(p), repeat=4):
        if (a*d-b*c) % p == 0:
            continue
        U = np.array([[a,b],[c,d]], dtype=np.int64)
        G = np.zeros(S.shape, dtype=np.int64)
        G[:e+1,:e+1] = inverse(sympow(U, e, p), p).T
        G[e+1:,e+1:] = sympow(U, e-1, p)
        W = inverse(U, p)
        for j, B in enumerate((S,T)):
            assert np.array_equal((G.T @ B @ G) % p, (W[0,j]*S + W[1,j]*T) % p)
        checks += 1
    return checks


def mixed(p, e, C):
    m = len(C)
    I = np.eye(m, dtype=np.int64)
    O = np.zeros((m,m), dtype=np.int64)
    J = np.block([[O,I],[-I,O]])
    T = np.block([[C.T,O],[O,C]])
    R = J @ T % p
    assert np.array_equal((J @ T).T % p, -J @ T % p)
    S1, S2 = sing(e)
    n = len(S1)
    B1 = np.zeros((n+2*m,n+2*m),dtype=np.int64)
    B2 = B1.copy()
    B1[:n,:n], B1[n:,n:] = S1,J
    B2[:n,:n], B2[n:,n:] = S2,R
    checks = 0
    for w0 in product(range(p), repeat=2*m):
        w = np.array(w0, dtype=np.int64)
        if not w.any():
            continue
        G = np.eye(n+2*m,dtype=np.int64)
        z = w
        for j in range(e):
            G[n:,e+1+j] = z
            G[j,n:] = -(J @ z)
            G[j+1,n:] = -(R @ z)
            z = T @ z % p
        assert np.array_equal(G.T @ B1 @ G % p, B1 % p)
        assert np.array_equal(G.T @ B2 @ G % p, B2 % p)
        assert np.array_equal(inverse(G,p) @ G % p, np.eye(len(G),dtype=np.int64))
        # Distinct projective line types have isotropic and nonisotropic plane witnesses.
        v = np.eye(2*m,dtype=np.int64)[next(i for i in range(2*m) if (J@w)[i] % p)]
        y = np.eye(n+2*m,dtype=np.int64)[e+1]
        v = np.concatenate((np.zeros(n,dtype=np.int64),v))
        y2 = G @ y % p
        assert int(v @ B1 @ y) % p == 0
        assert int(v @ B1 @ y2) % p != 0
        checks += 1
    return checks


if __name__ == '__main__':
    a = sum(covariance(p,e) for p in (3,5) for e in range(1,5))
    b = 0
    for p in (3,5):
        for e in (1,2,3):
            # Repeated linear factor and genuinely quadratic matrices; no semisimplicity needed.
            for C in (np.array([[1,1],[0,1]]), np.array([[0,-1],[1,0]])):
                b += mixed(p,e,C)
    print(f'PASS: {a} exact singular GL2 covariance checks, {b} mixed shear / plane witness checks')
