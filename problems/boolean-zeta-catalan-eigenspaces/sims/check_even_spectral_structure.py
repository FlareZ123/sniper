#!/usr/bin/env python3
"""Small exact diagnostics for even_spectral_structure.md.

Requires SymPy. This checks the formulas on small examples; the manuscript
contains the all-degree proof. It does not test or claim irreducibility.
"""
from math import comb

import sympy as sp

x, t = sp.symbols("x t")


def block(m):
    return sp.Matrix([
        [
            (comb(j, i) if i <= j else 0)
            + (comb(m-j, m-i) if i >= j else 0)
            for j in range(m+1)
        ]
        for i in range(m+1)
    ])


def reciprocal_reduce(F, d):
    """Recover Q from F = x**d * Q(x + 2/x), exactly."""
    residual = F.as_expr()
    Q = sp.Integer(0)
    for j in range(d, -1, -1):
        coeff = sp.Poly(residual, x).coeff_monomial(x**(d+j))
        Q += coeff*t**j
        residual = sp.expand(
            residual - coeff*sp.expand(x**d*(x + 2/x)**j)
        )
    assert residual == 0
    result = sp.Poly(Q, t, domain=sp.ZZ)
    assert result.degree() == d and result.LC() == 1
    return result


block_multiplicities = {}
for m in range(2, 26, 2):
    H = block(m)
    r, q, kappa = m//2, m//6, (-1)**(m//2)
    s = (1, 0, -1)[r % 3]
    predicted_a = (m+1-4*s-3*kappa)//6
    predicted_b = (m+1-4*s+3*kappa)//6
    predicted_d = (m+1+2*s)//3
    parity_products = sp.Poly(1, x)
    found_a = found_b = found_d = 0
    reduced = {}
    for sign in (1, -1):
        dim = r + (sign == 1)
        d = q + (sign == 1)
        ktrace = (kappa+sign)//2
        a = (dim-2*d-ktrace)//2
        b = (dim-2*d+ktrace)//2
        basis = sp.zeros(m+1, dim)
        for i in range(r):
            basis[i, i] = 1
            basis[m-i, i] = sign
        if sign == 1:
            basis[r, r] = 1
        restricted = (H*basis)[:dim, :]
        assert H*basis == basis*restricted
        char = sp.Poly(restricted.charpoly(x).as_expr(), x)
        exceptional = sp.Poly((x-1)**a*(x+1)**b, x)
        residual, remainder = sp.div(char, exceptional)
        assert remainder.is_zero
        assert residual.eval(1) != 0 and residual.eval(-1) != 0
        reduced[sign] = reciprocal_reduce(residual, d).as_expr()
        parity_products *= char
        found_a += a
        found_b += b
        found_d += d
    assert parity_products == sp.Poly(H.charpoly(x).as_expr(), x)
    assert (found_a, found_b, found_d) == (
        predicted_a, predicted_b, predicted_d
    )
    block_multiplicities[m] = (found_a, found_b)
    if m == 2:
        assert reduced[1] == t-5 and reduced[-1] == 1
    if m == 4:
        assert reduced[1] == t-11 and reduced[-1] == 1
    if m == 6:
        assert reduced[1] == t**2-20*t-165 and reduced[-1] == t+7
    print(f"PASS m={m}: exponents ({found_a},{found_b}); "
          f"Q degrees ({q+1},{q})")


for n in range(2, 26, 2):
    observed_a = observed_b = 0
    for j in range(n//2):
        m = n-2*j
        mult = comb(n, j) - (comb(n, j-1) if j else 0)
        a, b = block_multiplicities[m]
        observed_a += mult*a
        observed_b += mult*b
    catalan = comb(n, n//2)//(n//2+1)
    assert observed_a == catalan + (2**n-4)//6
    assert observed_b == (2**n-4)//6
print("PASS: full-tensor multiplicity identities through n=24")
