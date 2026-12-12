#!/usr/bin/env python3
"""Exact mod-p certificate for weighted height obstruction, degrees 6..200.
Each polynomial is a coefficient list, low powers first, in u=a_1.
The recurrence uniquely determines a_2,...,a_m in Q[u]. The script
reduces modulo p; all recurrence denominators are p-units. The last
residual has maximal possible degree 2m-1 even mod p, and the residuals
have gcd 1. By Gauss's lemma in Z_(p) no nonconstant common factor over
Q is possible. No floating-point arithmetic or external dependencies.
"""
from math import isqrt

P = 1_000_000_007
MAX_M = 100

def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] = (out[i+j] + x*y) % P
    return out

def add_product(out, a, b, factor):
    if factor:
        for i, x in enumerate(mul(a, b)):
            out[i] = (out[i] + factor*x) % P

def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a

def residual(a, d, k):
    """Coefficient of s^(2d-6-2k)t^k in
    H*G_tt - G_st**2 - H*H_ss - H_s**2,
    G=sum a_i s^(d-2i)t^i, H=G_ss. Omitted a_i are zero.
    Degree in u <= k+2. Derivatives with too-small exponents
    automatically have zero falling factorial.
    """
    out = [0] * (k+3)
    for i in range(len(a)):
        x = d-2*i
        j = k-i
        if 0 <= j < len(a):
            y = d-2*j
            factor = (x*(x-1)*y*(y-1)*(y-2)*(y-3)
                      + x*(x-1)*(x-2)*y*(y-1)*(y-2))
            add_product(out, a[i], a[j], -factor)
        j = k+2-i
        if 0 <= j < len(a):
            y = d-2*j
            factor = x*(x-1)*j*(j-1) - x*y*i*j
            add_product(out, a[i], a[j], factor)
    return out

def gcd(a, b):
    a, b = trim(a[:]), trim(b[:])
    while b:
        inv = pow(b[-1], -1, P)
        while len(a) >= len(b):
            z = a[-1]*inv % P
            shift = len(a)-len(b)
            for i, x in enumerate(b):
                a[shift+i] = (a[shift+i] - z*x) % P
            trim(a)
        a, b = b, a
    return a

def verify(m):
    d = 2*m
    a = [[1], [0, 1]]
    for k in range(m-1):
        # Only omitted a_(k+2) occurs, with this positive coefficient.
        divisor = d*(d-1)*(k+2)*(k+1)
        assert divisor % P
        r = residual(a, d, k)
        a.append([(-x*pow(divisor, -1, P)) % P for x in r])
    # The last residual has degree at most 2m-1. Retaining that exact
    # degree mod p ensures any common characteristic-zero factor
    # retains positive degree after reduction.
    anchor = residual(a, d, 2*m-3)
    assert len(anchor) == 2*m and anchor[-1] != 0, (m, 'degree')
    g = anchor
    for k in range(m-1, 2*m-3):
        g = gcd(g, residual(a, d, k))
        if len(g) == 1:
            break
    assert len(g) == 1, (m, 'gcd', len(g)-1)
    return k

if __name__ == '__main__':
    assert all(P % k for k in range(2, isqrt(P)+1))
    for m in range(3, MAX_M+1):
        k = verify(m)
        assert k <= m, (m, 'unexpected extra residual')
    print(f'PASS: all {MAX_M-2} even degrees {6}..{2*MAX_M}; '
          f'prime {P}; exact anchor degree and residual gcd 1')
