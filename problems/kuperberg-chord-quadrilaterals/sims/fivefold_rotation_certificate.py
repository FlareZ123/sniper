"""Exact scalar certificate for fivefold cyclic / two-farthest-orbits theorem.
Only Python standard library. Geometric and monotonicity arguments are analytic.
"""
from fractions import Fraction as F
from math import factorial

def atan_bracket(x, n):
    p = sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
    q = p + (-1)**n*x**(2*n+1)/F(2*n+1)
    return min(p,q), max(p,q)

def trig_bracket(x, n, sine):
    e = 1 if sine else 0
    p = sum(((-1)**j*x**(2*j+e)/factorial(2*j+e) for j in range(n)), F(0))
    q = p + (-1)**n*x**(2*n+e)/factorial(2*n+e)
    return min(p,q), max(p,q)

# Machin identity; all trig arguments are below sqrt(2) and pi/2.
a,b = atan_bracket(F(1,5), 14)
c,d = atan_bracket(F(1,239), 5)
plo,phi = 16*a-4*d,16*b-4*c
assert F(314159265358979,10**14) < plo < phi < F(314159265358980,10**14)
plo,phi = F(314159265358979,10**14),F(314159265358980,10**14)
def lower_sin(deg): return trig_bracket(plo*deg/180, 10, True)[0]
def upper_cos(deg): return trig_bracket(plo*deg/180, 10, False)[1]
def lower_cos(deg): return trig_bracket(phi*deg/180, 10, False)[0]
s9 = F(15643446,10**8)
s27 = F(45399049,10**8)
c9 = F(98768834,10**8)
s72 = F(95105651,10**8)
r = F(30901700,10**8)
assert lower_sin(9)>s9
assert lower_sin(27)>s27
assert lower_cos(9)>c9
assert lower_sin(72)>s72
assert upper_cos(72)<r
B=F(239,250)
D=5*(s9+B*s27)
q=(2*B+2*B*B+r*(1-B*B))/(s72*D)
p=2*(1+B)/(c9*D)
assert 5*q*q<9 and 5*p*p<9
assert q<F(1341452209,10**9) and p<F(1341609895,10**9)
# F(pi/10)>0: (25/8-3c/2)^2-2(1+c)=(533-656c)/64.
assert F(224,100)**2>5
assert (1+F(224,100))/4==F(81,100)
assert 533-656*F(81,100)>0
assert F(25,8)-F(3,2)*F(81,100)>0
# F''(u)<=-15c+2+4<0.
assert F(223,100)**2<5
assert (1+F(223,100))/4>F(4,5)
assert -15*F(4,5)+2+4<0
# cos(pi/10)^2=(1+c)/2< (1+81/100)/2 < B^2.
assert (1+F(81,100))/2<B*B
print('PASS: exact pi/trig, both ratio squares < 9/5, endpoint and concavity')
print('Q bound:',float(q),'strip bound:',float(p))
