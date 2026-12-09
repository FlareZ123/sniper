from fractions import Fraction as F
from math import sqrt

a,L=F(17,16),F(1561,4)
b6=a**3
b5=3*a*a*(1+a)
b4=3*a+9*a*a+3*a**3
b3=(b4-b5/L)*b5/b6
y3=b3-1-9*a-9*a*a
Y=F(427009,100000)
assert 1<a**3<y3<Y**3 and Y<5
edge=b3/L+b6*L/b5-3-9*a
assert edge-3*Y**2>0 and edge<55
assert b5/L**5>F(8784,10**10)**2
s,z=F(3789,10),F(413896,100000)
assert z**3<71-36/s
assert s/6+(90-36/s)/s-12-3*z**2<0
assert b5/L**5>6/s**5
print("PASS: strict rational residual, budget and saturated-slice separation")
print("lower constant (display only):",sqrt(float(b5/L**5)))
