#!/usr/bin/env python3
"""Exact finite checks for geometric-first-moment-block-agent5.md."""
from fractions import Fraction
from math import comb

maximum = (Fraction(-10), None)
count = 0
for m in range(1, 32):
    p0 = Fraction(comb(2*m,m), 2**(2*m+1))
    for t in range(1, min(8,m+1)+1):
        a = Fraction(sum(comb(2*m+t-1,j) for j in range(m)), 2**(2*m+t-1))
        b = Fraction(sum(comb(2*m-t,j) for j in range(m-t+1)), 2**(2*m-t))
        ratio = (a-b)/p0
        assert ratio <= 1, (m,t,ratio)
        if ratio > maximum[0]:
            maximum = (ratio,(m,t))
        count += 1
assert maximum == (Fraction(7,12),(2,3)), maximum
print("exact finite tail checks:",count,"maximum:",maximum)
# Independent arithmetic regression of the robust score identity (not needed
# by the proof except for the preceding finite tail checks).
for m in range(1,101):
    p = lambda j: Fraction(comb(2*m+j-1,m-1),2**(2*m+j)) if j>=-m else Fraction(0)
    p0=p(0)
    d=Fraction(0)
    for h in range(1,3*m+1):
        pp,pm=p(h),p(-h)
        rp=Fraction(1,2)-p0/2+d/2-pp/2+min(pp,pm)/3
        rm=Fraction(1,2)+p0/2-d/2-pm/2+min(pp,pm)/3
        assert min(rp,rm)>=Fraction(1,2)-2*p0/3,(m,h)
        d+=pm-pp
        assert d<=2*p0,(m,h)
print("robust score regression passed m=1..100")
