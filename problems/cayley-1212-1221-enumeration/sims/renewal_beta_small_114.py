"""Exact scalar guards for the beta-weighted renewal proof (no floats)."""
from fractions import Fraction as F
from math import factorial
# e < 271829/100000 by the positive exponential Taylor series, with
# tail from 13! bounded by twice that term.
e_hi=F(271829,100000)
assert sum(F(1,factorial(k)) for k in range(13))+F(2,factorial(13)) < e_hi
c={i:F(i**(i-1),factorial(i))/e_hi**i for i in range(1,21)}
curv=sum(4*c[i]*c[j]*F((i-j)**2,(i+j)**3) for i in c for j in c)
assert curv>F(2,25)
Q=F(9,64); d0=(1+Q)/2
h=F(1,4)+Q/(6*(1-Q)); c0=1/(6*d0)-h; a0=(1-Q)/(6*d0*d0)
assert c0>0
assert (Q*Q*a0)**2<4*F(2,25)*Q*Q*c0
M=128; scale=F(M+1,M)
reserve=min(((1+F(j+1,M+1))/6+F(1,50))/scale-F(M+j+1,6*M) for j in range(M))
assert reserve>F(3,200)
assert F(1,80)+F(1,1000)+F(4,5000)<F(3,200)
assert F(1,3)+F(1,80)<F(7,20)
assert F(1000*200*129,2)*F(7,20)**2<2000000
assert 2000000*F(80,83)**651<F(1,10000)
print('PASS: Borel curvature, small-q discriminant, 128 radius reserves, truncation and tail constants')
