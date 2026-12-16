#!/usr/bin/env python3
"""Rigorous interval certificate for the local S_6 cyclic-witness Hessian.

The floating-point Cholesky step only proposes rational preconditioners.  The
acceptance test uses outward-rounded mpmath interval arithmetic and a strict
Gershgorin bound, so the Cholesky output is not part of the proof.
"""
from __future__ import annotations

import numpy as np
import mpmath as mp
from fractions import Fraction

mp.iv.dps = 80
I = mp.iv.mpf
T_LO = "0.7319367597313100135"
T_HI = "0.7319367597313100137"
t = I([T_LO, T_HI])


def r_derivatives(x):
    a = (x**6 + 2)**(I(1) / 6)
    b = (2 * (1 - x)**6 + 64)**(I(1) / 6)
    c = I(3)**(I(1) / 6)
    s = c * (2 - x)
    ap = x**5 / a**5
    app = 5 * x**4 / a**5 - 5 * x**10 / a**11
    bp = -2 * (1 - x)**5 / b**5
    bpp = 10 * (1 - x)**4 / b**5 - 20 * (1 - x)**10 / b**11
    n, d = 3 * a - s, 6 * a - 3 * b
    np_, dp = 3 * ap + c, 6 * ap - 3 * bp
    npp, dpp = 3 * app, 6 * app - 3 * bpp
    q = np_ * d - n * dp
    rp = q / d**2
    rpp = (npp * d - n * dpp) / d**2 - 2 * q * dp / d**3
    return rp, rpp


rp_lo = r_derivatives(I(T_LO))[0]
rp_hi = r_derivatives(I(T_HI))[0]
rpp_box = r_derivatives(t)[1]
assert mp.mpf(rp_lo._mpi_[0]) > 0
assert mp.mpf(rp_hi._mpi_[1]) < 0
assert mp.mpf(rpp_box._mpi_[1]) < 0

a = (t**6 + 2)**(I(1) / 6)
b = (2 * (1 - t)**6 + 64)**(I(1) / 6)
s = I(3)**(I(1) / 6) * (2 - t)
D = 6 * a - 3 * b
R = (3 * a - s) / D
assert mp.mpf(D._mpi_[0]) > 0


def q_single(d, v):
    x = [[v[(i * 3 + j) * 2] for j in range(3)] for i in range(3)]
    y = [[v[(i * 3 + j) * 2 + 1] for j in range(3)] for i in range(3)]
    F = sum((d[i]**6 for i in range(3)), I(0))
    Q = I(0)
    for i in range(3):
        for j in range(3):
            Q += 3 * d[j]**4 * (x[i][j]**2 + y[i][j]**2)
            Q += 3 * d[i]**2 * (
                (d[i] * x[i][j] + d[j] * x[j][i])**2
                + (d[i] * y[i][j] - d[j] * y[j][i])**2
            )
    L = sum((d[i]**5 * x[i][i] for i in range(3)), I(0))
    return (I(1) / 3) * F**(-I(5) / 6) * Q - 5 * F**(-I(11) / 6) * L**2


def single_norm_hessian(d):
    n = 18
    zero, one = I(0), I(1)
    H = [[zero for _ in range(n)] for _ in range(n)]
    qdiag = []
    for i in range(n):
        e = [zero] * n
        e[i] = one
        qdiag.append(q_single(d, e))
        H[i][i] = qdiag[-1]
    for i in range(n):
        for j in range(i + 1, n):
            e = [zero] * n
            e[i] = e[j] = one
            hij = (q_single(d, e) - qdiag[i] - qdiag[j]) / 2
            H[i][j] = H[j][i] = hij
    return H


def transpose(A):
    return [list(row) for row in zip(*A)]


def matmul(A, B):
    return [
        [sum((A[i][k] * B[k][j] for k in range(len(B))), I(0))
         for j in range(len(B[0]))]
        for i in range(len(A))
    ]


def add(A, B):
    return [[A[i][j] + B[i][j] for j in range(len(A[0]))]
            for i in range(len(A))]


def scale(A, c):
    return [[c * x for x in row] for row in A]


def submatrix(A, idx):
    return [[A[i][j] for j in idx] for i in idx]


def subcolumns(cols, idx):
    return [[col[i] for col in cols] for i in idx]


# For a real diagonal D, F=tr(D^6).  The norm Hessian is
# (1/3) F^(-5/6) Q_D(E) - 5 F^(-11/6) (sum d_i^5 Re E_ii)^2.
dlist = [
    [-t, I(1), I(1)],
    [I(1), -t, I(1)],
    [I(1), I(1), -t],
    [2 - t, 2 - t, 2 - t],
    [1 - t, 1 - t, I(2)],
    [I(2), 1 - t, 1 - t],
    [1 - t, I(2), 1 - t],
]
coeffs = [
    (1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 1),
    (1, 1, 0), (0, 1, 1), (1, 0, 1),
]
weights = [1 - 2 * R, 1 - 2 * R, 1 - 2 * R, -I(1), R, R, R]
Hs = [single_norm_hessian(d) for d in dlist]

# H = N'' - R D'' in the 54 real coordinates of three complex 3x3 matrices.
H = [[I(0) for _ in range(54)] for _ in range(54)]
for c, w, Hd in zip(coeffs, weights, Hs):
    for i in range(3):
        for j in range(3):
            if c[i] * c[j] == 0:
                continue
            for r in range(18):
                for q in range(18):
                    H[i * 18 + r][j * 18 + q] += w * c[i] * c[j] * Hd[r][q]


def empty_vector():
    return [I(0) for _ in range(54)]


def put(v, mat, row, col, part, value):
    v[mat * 18 + (row * 3 + col) * 2 + part] = value


# K spans the 16 symmetry directions: common scaling and the 15-dimensional
# U(3)xU(3) orbit.  The diagonal block has scale + three left phase directions.
dmat = [
    [-t, I(1), I(1)],
    [I(1), -t, I(1)],
    [I(1), I(1), -t],
]
Kdiag = []
v = empty_vector()
for i in range(3):
    for k in range(3):
        put(v, i, k, k, 0, dmat[i][k])
Kdiag.append(v)
for k in range(3):
    v = empty_vector()
    for i in range(3):
        put(v, i, k, k, 1, dmat[i][k])
    Kdiag.append(v)

diag_idx = []
for i in range(3):
    for k in range(3):
        for part in range(2):
            diag_idx.append(i * 18 + (k * 3 + k) * 2 + part)

Mdiag = add(
    scale(submatrix(H, diag_idx), -1),
    matmul(subcolumns(Kdiag, diag_idx), transpose(subcolumns(Kdiag, diag_idx))),
)


def off_indices(r, q):
    k = 3 - r - q
    out = []
    for mat in (r, q, k):
        for row, col in ((r, q), (q, r)):
            for part in range(2):
                out.append(mat * 18 + (row * 3 + col) * 2 + part)
    return out


def off_kernel(r, q):
    cols = []
    for kind in ("Lreal", "Limag", "Rreal", "Rimag"):
        v = empty_vector()
        for mat in range(3):
            dr, dq = dmat[mat][r], dmat[mat][q]
            if kind == "Lreal":
                put(v, mat, r, q, 0, dq)
                put(v, mat, q, r, 0, -dr)
            elif kind == "Limag":
                put(v, mat, r, q, 1, dq)
                put(v, mat, q, r, 1, dr)
            elif kind == "Rreal":
                put(v, mat, r, q, 0, dr)
                put(v, mat, q, r, 0, -dq)
            else:
                put(v, mat, r, q, 1, dr)
                put(v, mat, q, r, 1, dq)
        cols.append(v)
    return cols


off_blocks = []
for r, q in ((0, 1), (0, 2), (1, 2)):
    idx = off_indices(r, q)
    Koff = subcolumns(off_kernel(r, q), idx)
    off_blocks.append(add(
        scale(submatrix(H, idx), -1),
        matmul(Koff, transpose(Koff)),
    ))


def lo(x):
    return mp.mpf(x._mpi_[0])


def hi(x):
    return mp.mpf(x._mpi_[1])


def midpoint(x):
    return float((lo(x) + hi(x)) / 2)


def rational_preconditioner(M):
    Mmid = np.array([[midpoint(x) for x in row] for row in M], dtype=float)
    L = np.linalg.cholesky(Mmid)
    # P is rounded to a rational decimal matrix.  The interval test below,
    # not this floating-point construction, certifies positive definiteness.
    P = np.round(np.linalg.inv(L.T), 12)
    return [[I(f"{x:.12f}") for x in row] for row in P]


def exact_endpoint(endpoint):
    """Convert an mp.iv dyadic endpoint to an exact rational."""
    sign, man, exp, _ = endpoint
    numerator = -man if sign else man
    if exp >= 0:
        return Fraction(numerator << exp, 1)
    return Fraction(numerator, 1 << (-exp))


def gershgorin_lower(B):
    # Do not round interval endpoints through mp.mpf here: mp.mp.dps is
    # independent of mp.iv.dps and defaults to 15.  Exact dyadic fractions
    # make the final Gershgorin acceptance test fully rigorous.
    bounds = []
    for i in range(len(B)):
        off = Fraction(0)
        for j in range(len(B)):
            if i == j:
                continue
            off += max(
                abs(exact_endpoint(B[i][j]._mpi_[0])),
                abs(exact_endpoint(B[i][j]._mpi_[1])),
            )
        bounds.append(exact_endpoint(B[i][i]._mpi_[0]) - off)
    return min(bounds)


def certify(M):
    P = rational_preconditioner(M)
    B = matmul(matmul(transpose(P), M), P)
    return gershgorin_lower(B)


g_diag = certify(Mdiag)
g_off = [certify(block) for block in off_blocks]
assert g_diag > Fraction(99, 100)
assert all(g > Fraction(99, 100) for g in g_off)

print("t* in", T_LO, T_HI)
print("R(t*) in", R)
print("R'(left) lower >", lo(rp_lo))
print("R'(right) upper <", hi(rp_hi))
print("R'' interval <", hi(rpp_box))
print("preconditioned Gershgorin lower bounds:", g_diag, g_off)
print("PASS: N'' - R D'' is negative definite off the 16 symmetry directions.")
