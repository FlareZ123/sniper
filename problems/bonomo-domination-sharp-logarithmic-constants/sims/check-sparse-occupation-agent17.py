"""Exact rational enclosure for Agent 17's occupation lower bound."""
from fractions import Fraction as F

def logbounds(x,n=12):
    u=(x-1)/(x+1)
    lo=2*sum(u**(2*j+1)/F(2*j+1) for j in range(n))
    hi=lo+2*u**(2*n+1)/((2*n+1)*(1-u*u))
    return lo,hi

Llo,Lhi=logbounds(F(3))
Mlo,Mhi=logbounds(F(3,2))
lower=(F(6,5)+F(6,5)*Llo-F(3,5)*Mhi)/(F(1,5)+F(6,5)*Lhi)
assert lower>F(149838,100000)
print("PASS: exact lower bound exceeds 1.49838;",float(lower))
