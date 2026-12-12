"""Exact scalar enclosure for the early-jump cancellation lower bound."""
from fractions import Fraction as F

def logbounds(x,n=16):
    u=(x-1)/(x+1)
    lo=2*sum(u**(2*j+1)/F(2*j+1) for j in range(n))
    return lo,lo+2*u**(2*n+1)/((2*n+1)*(1-u*u))

lo,hi=logbounds(F(3))
_,H=logbounds(F(2))
sqrtlo=F(433,250)
assert sqrtlo**2<3
D=F(1,5)+F(6,5)*hi
r1=(1+F(6,5)*lo-1/(30*sqrtlo))/D
r2=(F(7,5)+F(6,5)*lo-F(3,5)*H)/D
assert min(r1,r2)>F(7571,5000)
print("PASS: exact lower bounds",float(r1),float(r2),"> 1.5142")
