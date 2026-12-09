#!/usr/bin/env python3
"""Rational bounds for homogeneous-eleven-asymptotic-agent48.md."""
from fractions import Fraction as F
from math import factorial
# Standard rational bounds for pi.
pl,pu=F(314159,100000),F(314160,100000)
sl,su=F(177245,100000),F(177246,100000)
assert sl**2<pl<pu<su**2
el=sum(F(1,factorial(i)) for i in range(13))
eu=el+F(1,factorial(13))*F(14,13)
Al,Au=1/(eu*su),1/(el*sl)
Il=sum(F((-1)**i,factorial(i)*(2*i+1)) for i in range(12))
Iu=Il+F(1,factorial(12)*25)
Ql,Qu=F(1,2)-Iu/sl,F(1,2)-Il/su
assert Al-Qu>F(128,1000)
assert 4*(Al+Ql)>F(114,100)
assert 4*(Au+Qu)<F(115,100)
# Polynomial inequalities proving the linear normal ratio bound.
assert -F(916,1000)+2*F(172,100)*F(1,4)<0
assert F(1239,10000)-F(916,1000)*F(1,4)+F(172,100)*F(1,4)**2==F(24,10000)
assert F(914,1000)**2-4*F(17,10)*F(12465,100000)<0
assert 2/(pl*el)<F(484,1000)**2
assert sum(F(12,5)**i/factorial(i) for i in range(13))>11
assert F(1,11)-F(12,5)/50>0
assert F(484,1000)*F(17,20)*F(12,5)<F(99,100)
print("All exact rational constant inequalities passed.")
