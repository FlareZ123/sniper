#!/usr/bin/env python3
"""Exact scalar certificate for binary/long-binomial two-coordinate blocks."""
from math import comb, factorial
from fractions import Fraction
for n in range(1,23):
    M=n+1
    p=[comb(n,k) for k in range(M)]
    for s in range(1,M+1):
        q=max((p[k]+(p[k+s] if k+s<M else 0))**2+
              max(p[k],p[k+s] if k+s<M else 0)**2 for k in range(M))
        assert (M+s)*q<=4*4**n,(n,s,q)
for M in range(24,1000):
    for s in range(1,M+1):
        N=(4*M**3+M**2*(28*s*s-116*s+28)
           +M*(10*s**4-76*s**3+132*s*s-76*s+10)
           -6*s**5+24*s**4-36*s**3+24*s*s-6*s)
        assert N>=0,(M,s,N)
x=Fraction(43,20)
assert sum(x**j/factorial(j) for j in range(5))>8
assert (Fraction(1000,15)-1)**2/Fraction(2000)>=x
assert 2*((1+Fraction(1,8))**2+1)<=Fraction(16,3)
print("PASS: exact small n, rational middle M, symbolic large-M gates")
