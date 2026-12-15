#!/usr/bin/env python3
from fractions import Fraction as Q
import math
lo=Q(4406,10000);hi=Q(4407,10000)
cubic=lambda c:2*c**3+2*c*c+c-1
assert cubic(lo)<0<cubic(hi)
upper=(1+hi)*(1-2*lo*lo)/(1-hi*hi)**2
assert upper<Q(27,25)**4
assert Q(27,25)**8<2
print("Exact quartic overlap bracket:",lo,hi)
print("Exact K2 upper:",upper,"<",(Q(27,25)**4))
print("tau4 < 27/25 < 2^(1/8): PASS")
# Numeric illustrations only, not certificates for real powers.
for r in (1.01,1.1,1.5,2.,3.,4.,8.,16.,50.):
    L,H=0.,1.
    while math.cosh((4*r-1)*H/2)/math.cosh(H/2)<2*r-1:H*=2
    for _ in range(80):
        a=(L+H)/2
        if math.cosh((4*r-1)*a/2)/math.cosh(a/2)<2*r-1:L=a
        else:H=a
    a=(L+H)/2
    D0=math.sinh(2*r*a)/math.sinh((2*r-1)*a)
    c=(math.sinh((2*r-1)*a)-math.sinh(a))/math.sinh(2*r*a)
    K=(1+c)*D0**r/(2*math.cosh(r*a))
    print("diagnostic",r,c,K**(1/(2*r)))
