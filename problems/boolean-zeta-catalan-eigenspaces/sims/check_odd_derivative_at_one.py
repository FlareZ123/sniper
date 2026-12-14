#!/usr/bin/env python3
"""Exact diagnostics for the derivative-at-one addendum."""
from math import comb, factorial

import sympy as sp


for m in range(1, 24, 2):
    d, q = (m+1)//2, (m+3)//6
    U = sp.Matrix(m+1, m+1, lambda i, j: comb(j, i) if i <= j else 0)
    L = sp.Matrix(
        m+1, m+1, lambda i, j: comb(m-j, m-i) if i >= j else 0
    )
    M = U+L
    V, W = sp.zeros(m+1, d), sp.zeros(m+1, d)
    for i in range(d):
        V[i, i] = V[m-i, i] = 1
        W[i, i] = -(-1)**i
        W[m-i, i] = (-1)**i
    A = (M*V)[:d, :]
    B = sp.diag(*[-(-1)**i for i in range(d)])*(M*W)[:d, :]
    I = sp.eye(d)
    FA, FB = 4*I+A-A*B, 4*I+B-B*A
    X, Y = (A-I)*FB/2, -(B-I)*FA/2
    assert (U-U.inv())*(V-W) == (V+W)*Y
    assert (U-U.inv())*(V+W) == (V-W)*X
    assert Y[0, :] == sp.zeros(1, d)
    assert Y[:, 0] == sp.zeros(d, 1)
    Y0 = Y[1:, 1:]
    assert abs(Y0.det()) == 4**(d-1)*factorial(d-1)
    assert sp.sign(X.det()*Y0.det()) == (-1)**(d-1)
    assert FA[:, 0] == 4*I[:, 0]
    hprime = (I-A).det()*(sp.eye(d-1)-B[1:, 1:]).det()
    assert hprime == -2**(d-2*q)*factorial(m)
    print(f"PASS m={m}: opposite block, signed minors, h'(1)={hprime}")
