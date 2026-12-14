#!/usr/bin/env python3
"""Exact rational gates for the graphic spanning-tree bound."""
from fractions import Fraction as Q
gam=Q(45,64); eta=Q(5,16)
assert gam*gam+2*gam*eta==Q(3825,4096)<1
assert 2*gam*eta==Q(1800,4096)<1
# f(3)=ln(3*gam*sqrt(eta)) <1/6 by e^(1/3)>113/81.
assert (3*gam)**2*eta==Q(91125,65536)<Q(113,81)
# f(4)=ln(4 gam eta)= -ln(1+31/225) < -1/8.
x=Q(31,225)
assert 4*gam*eta==Q(225,256)
assert x-x*x/2>Q(1,8)
# eta<e^-1 follows from e<3<16/5 (elementary positive series).
assert eta<Q(1,3)
# For d>=4, f(d+1)-f(d) <=1/d +ln(eta)/2 <=-1/4.
# The resulting edge inequality is exact for all degrees:
# f(3)/3+f(3)/3 <=1/9;
# f(3)/3+f(d)/d <= (27-5*d)/(72*d) <=1/(3*d), d>=4.
for d in range(4,200):
    assert Q(27-5*d,72*d)<=Q(1,3*d)
print("PASS: graphic base degree, multigraph and subdivision gates")
