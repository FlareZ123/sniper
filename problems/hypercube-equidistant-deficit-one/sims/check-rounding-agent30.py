#!/usr/bin/env python3
"""Exact binomial convex-tail bound and the n=32 prime kernel."""
from fractions import Fraction
from math import comb, factorial

maximum = (Fraction(0), 0, 0)
for f in range(1,16):
    for mu in range(f+1):
        numerator = sum(comb(f,k)*mu**k*(f-mu)**(f-k)*max(0,abs(k-mu)-4)
                        for k in range(f+1))
        denominator = f**f
        assert 50*numerator < denominator, (f,mu)
        maximum = max(maximum, (Fraction(numerator,denominator), f,mu))
print('Maximum convex-tail expectation and (f,mu):',maximum)
m=15
for d in (13,15,17,19):
    r=(d-1)//2
    numerator=factorial(2*r)*factorial(2*m-2*r)
    denominator=factorial(r)*factorial(m-r)*factorial(m)
    k,rem=divmod(numerator,denominator)
    assert rem==0
    assert k%11==0 and (32-2*d)%11!=0
    print('d, K(d):', d, (-1)**r*k)
print('All exact checks passed.')
