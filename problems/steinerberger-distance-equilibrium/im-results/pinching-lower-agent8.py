#!/usr/bin/env python3
"""Exact arithmetic for the Agent8 normalized pinching lower theorem."""
from fractions import Fraction as F
e=F(427,1250)
r=1/(1+e); R=1/(1-e)
assert F(1,2)<r<1<R and 2*r<=R<4*r
c=(1-r)*(2*r-1); ell=r*(R-1)/(R-r)
d=2*r+F(22,7)*(1-r)
A=F(157,50)*(2*r*c+c*c/ell)/(2*R*d)
b=R-2*r
margin=A/(4*(1-A/r))-b
density=margin/(2*R**2)
assert (r,R,d,c,ell)==(F(1250,1677),F(1250,823),F(3842,1677),F(351421,2812329),F(1,2))
assert A==F(111142520164332601,1132495710386625000)
assert 0<A<r and margin==F(361774325779983216875,2023318557725026756990458)>0
assert density>F(1,30000) and density/R>F(1,50000)
print("PASS: E >= 427/1250; normalized angular density >= 1/30000, arclength density >= 1/50000")
