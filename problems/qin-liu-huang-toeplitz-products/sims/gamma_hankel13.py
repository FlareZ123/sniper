#!/usr/bin/env python3
"""Exact symbolic special-case checks for Gamma-Hankel moments.
Not a substitute for the analytic nonvanishing proof for general profiles.
"""
from sympy import symbols, prod, factorial, rf, Matrix, Poly, expand
from math import prod as iprod

z = symbols('z')
for n in range(1, 11):
    # Normalized Gamma moments (z)_(i+j).  After factoring (z)_i
    # from each row, each column is a monic polynomial in i.
    reduced = Matrix(n,n,lambda i,j: expand(rf(z+i,j)))
    det = expand(reduced.det(method='domain-ge'))
    expected = iprod(factorial(i) for i in range(n))
    assert det == expected, (n, det, expected)
    # Explicit row factor identity for all entries, independent of det code.
    for i in range(n):
        for j in range(n):
            assert Poly(expand(rf(z,i+j)-rf(z,i)*reduced[i,j]),z).is_zero
    print(f'n={n}: exact symbolic reduced determinant = {expected}')
print('PASS: 10 symbolic determinants and 385 entry factorizations')
