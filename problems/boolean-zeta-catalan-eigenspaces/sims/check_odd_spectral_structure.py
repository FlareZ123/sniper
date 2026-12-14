#!/usr/bin/env python3
"""Exact small checks of the odd structural identities, not of all-degree Q3."""
from math import comb

import sympy as sp

x = sp.symbols("x")
for m in range(1, 18, 2):
    U = sp.Matrix([
        [comb(j, i) if i <= j else 0 for j in range(m+1)]
        for i in range(m+1)
    ])
    L = sp.Matrix([
        [comb(m-j, m-i) if i >= j else 0 for j in range(m+1)]
        for i in range(m+1)
    ])
    M = U+L
    K = sp.zeros(m+1)
    for j in range(m+1):
        K[m-j, j] = (-1)**j
    assert U-L == 2*K-M*K*M
    assert M*K*M*K*M == -3*M
    dim = (m+1)//2
    q = (m+3)//6
    for sign in (1, -1):
        basis = sp.zeros(m+1, dim)
        for i in range(dim):
            basis[i, i] = 1
            basis[m-i, i] = sign
        restricted = (M*basis)[:dim, :]
        assert M*basis == basis*restricted
        char = sp.Poly(restricted.charpoly(x).as_expr(), x)
        expected = sp.Poly(x**q*(x-1)**int(sign == -1), x)
        residual, remainder = sp.div(char, expected)
        assert remainder.is_zero
        assert residual.eval(0) != 0
        assert residual.eval(1) != 0
        assert residual.eval(-1) != 0
        assert residual.degree() == dim-q-(sign == -1)
    print(f"PASS m={m}: cubic and difference identities, zero/one multiplicities, "
          "minus-one exclusion, residual parity degrees")
print("This checker makes no assertion about eigenvalue 3.")
