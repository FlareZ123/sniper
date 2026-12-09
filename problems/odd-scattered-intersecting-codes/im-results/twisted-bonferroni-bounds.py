#!/usr/bin/env python3
"""Exact rational arithmetic for the uniform endpoint bounds."""
from fractions import Fraction as F
q=5; S=q**3; Q=q**15; c=F(53,50); k=6
terms=[
 c**3/6,
 5*c*c*F(S**4,Q),
 6*c*F(S**4,Q),
 25*c*F(S**5,Q**2),
 2*c*c*F((S+3)*q**10,Q)*(c+F(6,q**4)),
 2*c*c*F((S+3)**2*S**4,Q**2),
 2*c*c*F(S**2,Q),
 25*c**3*F(S**6,Q**2),
]
assert sum(terms)<F(393,1000)
assert c+F(4,Q)<F(1061,1000)
a=F(S,Q**2)
assert (1-F(1,Q))**3*(1-F(S,Q))>F(999,1000)
assert (1+5*Q*S)*a*a/F(999,1000)<F(1,1000)
assert 1-sum(F(S)**(i-k) for i in range(4))>F(999,1000)
assert F(999,1000)**4/2>F(49,100)
lower=1-F(1061,1000)+F(49,100)-F(393,1000)
assert lower==F(36,1000)>0
print("T3 upper",float(sum(terms)),"uniform probability lower",lower)
