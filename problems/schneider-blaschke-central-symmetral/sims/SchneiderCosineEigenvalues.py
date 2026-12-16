#!/usr/bin/env python3
"""Exact-rational check of even cosine-transform eigenvalues on S^2.
The proof is in smooth-brightness-line-field-agent94.md; this script checks
its Legendre integral formula for degrees 0,2,...,100.
"""
from fractions import Fraction as F
from math import factorial, pi

# Coefficients are in ascending powers of x.
P0 = [F(1)]
P1 = [F(0), F(1)]
P = [P0, P1]
for n in range(1, 100):
    prev, cur = P[-2], P[-1]
    xcur = [F(0)] + cur
    size = max(len(xcur), len(prev))
    xcur += [F(0)] * (size - len(xcur))
    prev += [F(0)] * (size - len(prev))
    nxt = [((2*n+1)*xcur[i] - n*prev[i]) / (n+1) for i in range(size)]
    P.append(nxt)

def integral_xP(n):
    return sum(c / F(k+2) for k, c in enumerate(P[n]))

def closed_form(j):
    if j == 0:
        return F(1, 2)
    return F((-1)**(j+1) * factorial(2*j-2), 2**(2*j) * factorial(j-1) * factorial(j+1))

for j in range(51):
    actual = integral_xP(2*j)
    expected = closed_form(j)
    assert actual == expected, (j, actual, expected)
    eigenvalue = 4*pi*float(actual)
    assert eigenvalue != 0.0

print("PASS: exact Legendre integrals agree for even degrees 0 through 100")
print("I_0..I_5:", [str(integral_xP(2*j)) for j in range(6)])
