#!/usr/bin/env python3
"""Exact certificates for the fence profile (1,1,0,1,1).
Only Python's standard library is used. Coefficients are exact integers/Fractions.
"""
from fractions import Fraction
from math import comb, factorial, prod

PROFILE = (1, 1, 0, 1, 1)
P = sum(PROFILE)
Q = len(PROFILE) - 1
N = P + Q
CAP = max(P, Q)

UNIVARIATE_CERTIFICATE = (
    (11, (0,0,0,0,0,0,0,1)), (1, (0,0,0,0,0,0,0,3)),
    (5, (0,0,0,0,0,0,0,4)), (183, (0,0,0,0,0,0,1,4)),
    (3, (0,0,0,0,0,0,2,2)), (2, (0,0,0,0,0,0,3,3)),
    (2, (0,0,0,0,0,0,4,4)), (3390, (0,0,0,0,0,1,1,2)),
    (1, (0,0,0,0,0,1,2,3)), (982, (0,0,0,0,0,1,3,4)),
    (1, (0,0,0,0,0,2,2,2)), (281, (0,0,0,0,0,4,4,4)),
    (7, (0,0,0,0,1,1,1,3)), (36, (0,0,0,0,1,1,2,2)),
    (1, (0,0,0,0,2,3,4,4)), (138, (0,0,0,0,4,4,4,4)),
    (1, (0,0,0,1,1,1,3,4)), (1, (0,0,0,1,1,2,2,2)),
    (1, (0,0,0,1,1,3,3,3)), (1, (0,0,0,1,3,3,3,3)),
    (1, (0,0,0,3,3,3,4,4)), (26, (0,0,0,3,4,4,4,4)),
    (1, (0,0,1,1,1,2,2,3)), (1, (0,0,2,2,3,3,3,3)),
    (10, (0,0,2,3,3,3,4,4)), (1, (0,1,1,1,1,1,2,3)),
    (1, (0,1,1,1,2,2,2,3)), (1, (0,1,1,2,2,2,2,4)),
    (1, (0,2,2,2,2,3,3,3)), (1, (0,2,3,3,3,3,3,3)),
    (1, (1,1,2,2,2,2,2,2)), (2, (1,1,2,2,2,2,4,4)),
)

def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def shift_product(shifts):
    p = [1]
    for s in shifts:
        p = poly_mul(p, [s, 1])
    return p

def groups(mask):
    out, m, k = [], 0, 0
    for i, x in enumerate(PROFILE):
        m += x
        k += 1
        if i == Q or (mask >> i) & 1:
            out.append((m, k))
            m = k = 0
    return out

def rising_product(m):
    p = [1]
    for s in range(1, m+1):
        p = poly_mul(p, [s, 1])
    return p

def q_matrix():
    n = P + Q + 1
    out = [[0] * (Q+1) for _ in range(P+1)]
    for C in range(1 << Q):
        gs = groups(C)
        M = factorial(n) // prod(factorial(m+k) for m,k in gs)
        U, V = [1], [1]
        for m,k in gs:
            U = poly_mul(U, rising_product(m))
            for j in range(1, k):
                V = poly_mul(V, [j, -1])
        V = [0] * C.bit_count() + V
        for i, x in enumerate(U):
            for j, y in enumerate(V):
                out[i][j] += M*x*y
    return out

def separated_coefficients(Qmat):
    # Unique expansion Q(x,y)=sum_r G_r(x) y^r (y+1)^(Q-r).
    G = [[0] * (Q+1) for _ in range(P+1)]
    for k in range(Q+1):
        for i in range(P+1):
            v = Qmat[i][k]
            for r in range(k):
                v -= comb(Q-r, k-r) * G[i][r]
            G[i][k] = v
    return G

def diagonal(Qmat):
    out = [0] * (P+Q+1)
    for i in range(P+1):
        for j in range(Q+1):
            out[i+j] += Qmat[i][j]
    return out

def parity_load_all_cuts():
    D = (1 << Q) - 1
    fine = groups(D)
    n = P + Q + 1
    MD = factorial(n) // prod(factorial(m+k) for m,k in fine)
    hD = prod(factorial(k-1) for m,k in fine)
    terms = []
    for C in range(1 << Q):
        if (D ^ C).bit_count() % 2 == 0:
            continue
        gs = groups(C)
        MC = factorial(n) // prod(factorial(m+k) for m,k in gs)
        B = prod(factorial(m) for m,k in gs) // prod(factorial(m) for m,k in fine)
        d, off = 1, 0
        for i in range(Q):
            off += 1
            if (C >> i) & 1:
                off = 0
            else:
                d *= off + ((D >> i) & 1)
        terms.append((C, Fraction(MC*B*d, MD*hD)))
    return terms

def main():
    qm = q_matrix()
    G = separated_coefficients(qm)
    gq = [G[i][Q] for i in range(P+1)]
    assert gq == [72, 312, 24, -1320, -1104]
    target = diagonal(qm)
    cert = [0] * (N+1)
    for mult, shifts in UNIVARIATE_CERTIFICATE:
        assert len(shifts) == N and all(0 <= s <= CAP for s in shifts)
        for i, c in enumerate(shift_product(shifts)):
            cert[i] += mult*c
    assert cert == target == [576, 4608, 19412, 50400, 86079,
                              97272, 70278, 29160, 5095]
    assert sum(mult for mult, _ in UNIVARIATE_CERTIFICATE) == target[-1]
    loads = parity_load_all_cuts()
    assert sum(v for _,v in loads) == Fraction(128,35)
    print("profile", PROFILE, "p=q=4, N=8")
    print("separated G_4 coefficients:", gq)
    print("univariate Q(t,t) coefficients:", target)
    print("integer certificate terms:", len(UNIVARIATE_CERTIFICATE))
    print("sum of multiplicities:", sum(mult for mult,_ in UNIVARIATE_CERTIFICATE))
    print("odd all-cut loads:", loads)
    print("L(D_all)=", sum(v for _,v in loads))
    print("PASS: separated bivariate obstruction; univariate integer certificate")

if __name__ == "__main__":
    main()
