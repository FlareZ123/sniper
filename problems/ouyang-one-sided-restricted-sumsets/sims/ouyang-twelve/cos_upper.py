#!/usr/bin/env python3
"""Integer upper bounds, scaled by M, for cos(2*pi*j/p).
Use 333/106 < pi, monotonicity on [0,pi], and the even Taylor
truncation through degree 20 (alternating tail terms decreasing).
"""
from fractions import Fraction as F
from math import factorial,isqrt
M=10**6
for p in range(37,361):
 if any(p%i==0 for i in range(2,isqrt(p)+1)):continue
 C=[]
 for j in range(p):
  x=F(666*min(j,p-j),106*p)
  s=sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(11))
  C.append(min(M,-(-s.numerator*M//s.denominator)))
 assert C[0]==M and all(C[i]==C[-i%p] for i in range(p))
 print(p,*C)
