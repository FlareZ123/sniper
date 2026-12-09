#!/usr/bin/env python3
"""Exact symbolic check of the smooth radial stress nonflat example.
Requires SymPy. The spherical-moment identities are symbolic in n.
The analytic geometry is not verified by this script.
"""
import sympy as s
n, t = s.symbols("n t", positive=True)
f2 = t**2 - 1/n
f3 = t**3 - 3*t/(n+2)
f = f2 + f3

def E(P):
    return s.factor(sum(
        c * (s.factorial2(k-1) / s.prod(n+2*j for j in range(k//2))
             if k % 2 == 0 and k else int(k == 0))
        for (k,), c in s.Poly(s.expand(P), t).terms()
    ))

assert E(t*f) == 0
assert s.factor(E(t*f2*f3) - E(f3*f3)) == 0
assert s.factor(E(f3*f3) - 6*(n-1)/(n*(n+2)**2*(n+4))) == 0
coefficient = E(t*((1-t*t)*s.diff(f,t)**2-n*f*f))/2
assert s.factor(coefficient - 6*(n-1)/(n*(n+2)*(n+4))) == 0
print("PASS: four exact symbolic spherical-moment identities", s.factor(coefficient))
