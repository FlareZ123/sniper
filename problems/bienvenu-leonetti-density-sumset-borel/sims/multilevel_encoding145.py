#!/usr/bin/env python3
from fractions import Fraction as Q
from math import comb, lcm

cases = [
    (4, Q(77,1000), Q(1,111), Q(1,10), Q(1)),
    (5, Q(43,500), Q(1,100), Q(1,19), Q(7,10)),
    (6, Q(1,10), Q(1,66), Q(1,35), Q(2,5)),
    (7, Q(1,10), Q(1,83), Q(1,70), Q(2,7)),
]
for r, delta, z, t0, t1 in cases:
    t = [t0,t1]+[Q(1)]*(r-2)+[Q(0)]
    M = sum(comb(r,j)*z**j*(1+t[j])**r for j in range(r+1))
    q = lcm(delta.denominator,2,2**r,r)
    assert (q*delta).denominator == 1
    assert (q*(Q(1,2)+delta)).denominator == 1
    P = (1/z)**int(q*delta)*(1+z)**int(q*(Q(1,2)+delta))*M**(q//r)
    for j in range(r):
        exponent = Q(q*comb(r,j),2**r)
        assert exponent.denominator == 1
        P *= t[j]**(-int(exponent))
    assert P < 2**q, (r,delta)
    print(f"PASS r={r} delta={delta} integer exponent {q}; bits={P.numerator.bit_length()}/{P.denominator.bit_length()}")
