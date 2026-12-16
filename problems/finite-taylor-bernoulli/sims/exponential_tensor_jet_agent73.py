#!/usr/bin/env python3
"""Exact polynomial checks of the tensor-Hermite proof's delicate identities."""
from fractions import Fraction as Q
from math import comb, factorial
import json


def add(a, b, scale=Q(1)):
    out = a.copy()
    for k, v in b.items():
        out[k] = out.get(k, Q(0)) + scale * v
        if not out[k]:
            del out[k]
    return out


def mul(a, b):
    out = {}
    for x, v in a.items():
        for y, w in b.items():
            z = tuple(a + b for a, b in zip(x, y))
            out[z] = out.get(z, Q(0)) + v * w
    return {k: v for k, v in out.items() if v}


def derivative(poly, variable, count):
    out = {}
    for powers, coeff in poly.items():
        k = powers[variable]
        if k >= count:
            shifted = list(powers)
            shifted[variable] -= count
            out[tuple(shifted)] = coeff * factorial(k) / factorial(k - count)
    return out


def rectangle(i, j):
    # Variables are a,b,u,v.
    m = max(i, j)
    aa = {(0, k, k, 0): Q(1, factorial(k)) for k in range(i + 1)}
    bb = {(k, 0, 0, k): Q(1, factorial(k)) for k in range(j + 1)}
    cc = {(0, 0, k, k): Q(1, factorial(k)) for k in range(m + 1)}
    ei = {(0, k - ell, k, ell): Q(comb(k, ell), factorial(k))
          for k in range(i + 1) for ell in range(k + 1)}
    ej = {(k - ell, 0, ell, k): Q(comb(k, ell), factorial(k))
          for k in range(j + 1) for ell in range(k + 1)}
    left = add(mul(bb, cc), ej, Q(-1))
    right = add(mul(aa, cc), ei, Q(-1))
    assert all(power[3] >= j + 1 for power in left)
    assert all(power[2] >= i + 1 for power in right)
    product = mul(mul(aa, bb), cc)
    projected = {k: v for k, v in product.items() if k[2] <= i and k[3] <= j}
    residual = add(add(add(product, mul(bb, ei), Q(-1)),
                       mul(aa, ej), Q(-1)), projected)
    assert all(k[2] >= i + 1 and k[3] >= j + 1 for k in residual)


def core_jet(m, a, b):
    poly = {(k, k): Q(1, factorial(k)) for k in range(m + 1)}
    lhs = derivative(derivative(poly, 0, a), 1, b)
    rhs = {}
    for k in range(min(a, b) + 1):
        coeff = Q(factorial(a) * factorial(b),
                  factorial(k) * factorial(a - k) * factorial(b - k))
        degree = m - a - b + k
        for ell in range(degree + 1):
            exponent = (b - k + ell, a - k + ell)
            rhs[exponent] = rhs.get(exponent, Q(0)) + coeff / factorial(ell)
    assert lhs == rhs, (m, a, b, lhs, rhs)


def endpoint_basis(k, j):
    # H_j(t)=t^(k+1) sum_m (-1)^m binom(k+m,m)(t-1)^(j+m)/j!.
    poly = {}
    for m in range(k - j + 1):
        c = Q((-1)**m * comb(k + m, m), factorial(j))
        for ell in range(j + m + 1):
            exponent = k + 1 + ell
            poly[exponent] = poly.get(exponent, Q(0)) + c * comb(j + m, ell) * (-1)**(j + m - ell)
    for derivative_order in range(k + 1):
        at_zero = poly.get(derivative_order, Q(0)) * factorial(derivative_order)
        at_one = sum((c * factorial(exponent) / factorial(exponent - derivative_order)
                      for exponent, c in poly.items() if exponent >= derivative_order), Q(0))
        assert at_zero == 0
        assert at_one == (1 if derivative_order == j else 0)


if __name__ == "__main__":
    for i in range(1, 7):
        for j in range(1, 7):
            rectangle(i, j)
    core_count = 0
    for m in range(1, 7):
        for a in range(m + 1):
            for b in range(m + 1):
                core_jet(m, a, b)
                core_count += 1
    basis_count = 0
    for k in range(1, 9):
        for j in range(k + 1):
            endpoint_basis(k, j)
            basis_count += 1
    print(json.dumps({"rectangle_factorizations": 36,
                      "mixed_core_jet_identities": core_count,
                      "endpoint_Hermite_bases": basis_count,
                      "arithmetic": "exact Fraction polynomials", "status": "PASS"}, indent=2))
