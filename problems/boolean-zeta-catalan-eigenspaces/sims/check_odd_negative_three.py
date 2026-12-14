#!/usr/bin/env python3
"""Exact diagnostics for the all-degree negative-block exclusion proof."""
from math import comb, prod

import sympy as sp


def v2(n):
    n = abs(int(n))
    assert n != 0
    return (n & -n).bit_length() - 1


def rank_mod_two(matrix):
    rows = [
        sum((int(matrix[i, j]) & 1) << j for j in range(matrix.cols))
        for i in range(matrix.rows)
    ]
    rank = 0
    for column in range(matrix.cols):
        pivot = next(
            (i for i in range(rank, len(rows)) if rows[i] & (1 << column)),
            None,
        )
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        for i in range(rank+1, len(rows)):
            if rows[i] & (1 << column):
                rows[i] ^= rows[rank]
        rank += 1
    return rank


for m in range(1, 24, 2):
    d, q = (m+1)//2, (m+3)//6
    r = d-q
    U = sp.Matrix([
        [comb(j, i) if i <= j else 0 for j in range(m+1)]
        for i in range(m+1)
    ])
    L = sp.Matrix([
        [comb(m-j, m-i) if i >= j else 0 for j in range(m+1)]
        for i in range(m+1)
    ])
    M = U+L
    V, W = sp.zeros(m+1, d), sp.zeros(m+1, d)
    for i in range(d):
        V[i, i] = V[m-i, i] = 1
        W[i, i] = -(-1)**i
        W[m-i, i] = (-1)**i
    D = sp.diag(*[-(-1)**i for i in range(d)])
    A = (M*V)[:d, :]
    B = D*(M*W)[:d, :]
    I = sp.eye(d)
    assert M*V == V*A and M*W == W*B
    assert A*B*A == 3*A and B*A*B == 3*B
    X = (A-I)*(4*I+B-B*A)/2
    assert (U-U.inv())*(V+W) == (V-W)*X
    assert abs(X.det()) == 2**d*prod(range(1, m+1, 2))
    left = (A-I).det()
    right = (B+I).det()
    assert abs(left*right) == 2**(2*r)*prod(range(1, m+1, 2))
    Q = (4*I-A*B).row_join(A).col_join(
        (-B).row_join(4*I-B*A)
    )
    S = I.row_join(I).col_join((-I).row_join(I))
    coord = V.row_join(W)
    u_coord = coord.inv()*U*coord
    diag = sp.diag(A+I, B+I)
    assert 2*(u_coord+sp.eye(2*d))*S == Q*diag
    assert Q.det() == 4**(d+q)
    assert (A+I).det()*right == 2**(3*d-2*q)
    assert abs(right) == 2**r
    assert abs((A+I).det()) == 2**(2*r+q)
    assert abs(left) == 2**r*prod(range(1, m+1, 2))
    assert all(int(z) % 2 == 0 for z in A*A-A)
    assert all(int(z) % 2 == 0 for z in B*B-B)
    assert rank_mod_two(A) == rank_mod_two(B) == r
    assert v2(left) == v2(right) == v2((B-3*I).det()) == r
    print(f"PASS m={m}: integral basis scaling, exact determinant identities, "
          f"F2 ranks, exact v2={r}")
