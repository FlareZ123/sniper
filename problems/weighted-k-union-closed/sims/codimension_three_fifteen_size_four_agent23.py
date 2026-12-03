"""Exact rational inequalities for the order-15 size-four theorem."""
from fractions import Fraction as F
y,q=F(4,11),F(4,15)
a=y**3*(1+y)**11
assert y**4*(1+y)**10<1
assert a/(1+y)**2<1
assert a/(1+y)*(1-q*(1-q))<1
assert a/(1+y)<1+10*y**4
assert a*(1-(1-q)*(2*q-q*q))<1
assert a*(1-q*(1-q))<1+10*y**4
assert a<1+11*y**3
assert y**3*(1+y)**10*(2*y*(1-2*q)+y*y*(2-2*q))<2*q*(1+10*y**4)
print("PASS: eight exact rational size-four inequalities")
