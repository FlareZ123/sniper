#!/usr/bin/env python3
"""Exact arithmetic checks for the A13 (3,5) 7-adic quotient proof.
No graph census or numerical approximation is used."""
import sympy as S
from fractions import Fraction
u = S.symbols("u")
t, h = 1/(6*u), 1/(17*u)
x, y = S.Rational(1,4), S.Rational(1,6)
D = lambda z: (1-t-z)*(z+t-h)
U = lambda z,w: (1-2*t)*(t-h/2)+(z-t)*(w-t)
cL, cH = 12*u/(9*u-2), 6*u/(5*u-1)
bL = cL+S.Rational(40,7)
Pac = (bL*U(x,y)-S.Rational(12,7)*D(y))/4
Pab = (bL*U(x,x)-2*D(x)-S.Rational(12,7)*Pac)/2
N = 3213*u**3+11286*u**2-5700*u+616
assert S.cancel(Pab-N/(17136*u**2*(9*u-2))) == 0
assert S.Poly(N-2*u*(u-1), u, modulus=7).is_zero
assert 17136 == 7*2448 and 2448 % 7 != 0
assert int(N.subs(u,43)) % 49 == (9*43-2) % 49 == 42
assert S.cancel(U(x,x)-(153*u**2+132*u-44)/(2448*u**2)) == 0
assert S.cancel(U(y,y)-(17*u**2+50*u-11)/(612*u**2)) == 0
def mod7(v):
    a,b = map(int,S.cancel(v).as_numer_denom())
    return a*pow(b,-1,7)%7
assert mod7(U(x,x).subs(u,1)) == mod7(U(y,y).subs(u,3)) == 2
for i in range(1,7):
    for z in [D(x),D(y),U(x,x),U(x,y),U(y,y)]:
        mod7(z.subs(u,i))
a,b = S.symbols("a b")
M = S.Matrix([[12+a,0,-12],[0,12+a,-12],[-12,-12,24]])
assert S.expand(M.det()-24*a*(a+12)) == 0
M = S.Matrix([[12,0,-12],[0,12,-12],[-12,-12,24+b]])
assert S.expand(M.det()-144*b) == 0
assert [i for i in range(49) if i%7==1 and (9*i-2)%49==42] == [43]
assert S.cancel(cL+S.Rational(40,7)-(444*u-80)/(7*(9*u-2))) == 0
assert (444*43-80)%49 == 0
print("PASS: exact Green formula, residue classes, star determinants, exceptional diagonal")
