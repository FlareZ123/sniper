"""Exact rational constants for rank-swap-early-window-agent58.md."""
from fractions import Fraction as F
from math import factorial, prod

c = F(1, 8)
B = 100
target = F(1, 300)

def A(d):
    a = d+1
    s = F(d-2, a)
    return F(d*d, 2*a*a)*sum((s**(2*j)/F(2*j+3) for j in range(40)), F(0))

def M(d, p):
    a = d+1
    return F(factorial(p)*a**p, prod(range(a, a+p)))/(1-c*F(a, a+p))**(p+1)

def K(d):
    a = d+1
    m1, m2 = M(d, 1), M(d, 2)
    return max(
        F(2*d*a, (d+2)*(d+r+2))/(1-c*F(a,d+r+3))/(1-c*F(a,d+3))**3
        + min(F(d,2*a)*m1*m2, F(r*d,4*a*a)*m2*m2)
        for r in range(1,d))

for d in range(2,30):
    bracket = 1-c*F(d,d+1)*M(d,2)
    assert bracket > 0
    margin = A(d)*(1-F(2,B))*bracket/(1+c)-3*c*c*K(d)
    assert margin > target, (d, margin)

Ku = max(2/(1-c)**4, 2/(2-c)/(1-c)**4+1/(1-c)**5)
bracket = 1-2*c/(1-c)**3
assert bracket > 0
tail = A(30)*(1-F(2,B))*bracket/(1+c)-3*c*c*Ku
assert tail > target, tail
print("PASS: 28 exact degree margins and analytic d>=30 tail exceed 1/300")
