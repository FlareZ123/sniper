#!/usr/bin/env python3
"""Exact scalar checks for Q1 (3,5) companion: squared-pole, short cycles,
projected 3-adic lift. The graph and valuation arguments are in the manuscript."""
from fractions import Fraction as Q
import sympy as s

u,d,a=s.symbols('u d a')
x,y=s.Rational(1,4),s.Rational(1,6)
t,h=1/(6*u),1/(17*u)
cL,cH,c=12*u/(9*u-2),6*u/(5*u-1),s.Rational(12,7)
bL,bH=cL+s.Rational(40,7),cH+s.Rational(111,14)
D=lambda z:(1-t-z)*(z+t-h)
U=lambda z,w:(1-2*t)*(t-h/2)+(z-t)*(w-t)
C=lambda z,w:1/(1-z-w)
T=s.cancel((bL*U(x,x)-2*D(x)-c*(bL*U(x,y)-c*D(y))/4)/2)
V=s.cancel((bL*U(x,y)-c*D(y))/4)
G=lambda v,w:s.cancel((U(v,w)-C(v,w)*(D(v)*D(w)-U(v,w)**2))/D(v))
tri=s.factor(C(y,y)*(U(y,y)-U(y,y)**2/D(y))-G(y,y))
assert s.cancel(tri-(289*u**3-3111*u**2+147*u+99)/(102*u*(5*u-1)*(17*u+11)))==0
pp=s.factor((1-bL*(D(x)-T))/2+U(x,x))
assert s.cancel(pp+(240975*u**4-1712448*u**3+955800*u**2-166848*u+8624)/(119952*u**2*(9*u-2)**2))==0

def positive_shift(poly, minimum):
    p=s.Poly(s.expand(poly.subs(u,a+minimum)),a)
    assert all(v>=0 for v in p.all_coeffs()) and p.TC()>0
    return p.all_coeffs()

print('triangle gap numerator at u=a+11:',positive_shift(s.numer(tri),11))
print('private pair forbidden entry numerator at u=a+7:',positive_shift(-s.numer(pp),7))
# Conditional alternate path from low neighbour to its parent's high neighbour.
Qac=s.factor(V-U(x,x)*U(x,y)/D(x))
path2=s.factor(c*s.Rational(3,2)/(bL*bH**2-bL*s.Rational(9,4)-bH*c**2))
gap=s.factor(path2-Qac)
threshold=next(i for i in range(7,300) if all(v>=0 for v in s.Poly(s.expand(s.numer(gap).subs(u,a+i)),a).all_coeffs()))
print('mixed square exclusion u>=',threshold, 'positive shifted numerator:',positive_shift(s.numer(gap),threshold))
# Lifted high-quotient scalar and exact first Schur coefficient identities.
lam=s.factor(s.Rational(2,3)*(cH+s.Rational(111,14)-2*c*c/cL))
assert s.cancel(lam-(6*u/(5*u-1)+s.Rational(111,14)-s.Rational(24,49)*(9*u-2)/u)*s.Rational(2,3))==0
print('lambda=',lam)
print('u=11, lambda mod 97^2:',int(lam.subs(u,11).p)*pow(int(lam.subs(u,11).q),-1,97**2)%97**2)
assert s.cancel(cL+12-24*(5*u-1)/(9*u-2))==0
assert s.cancel((cL+12).subs(u,(d+1)/5)/d-120/(9*d-1))==0
# Exact rational recurrence check for divided 3-adic bilinear coefficient.
def val(z,p):
    z=Q(z)
    if not z:return 10**9
    n,b=z.as_integer_ratio();e=0
    while n%p==0:n//=p;e+=1
    while b%p==0:b//=p;e-=1
    return e

def mod(z,p):
    z=Q(z);return z.numerator*pow(z.denominator,-1,p)%p
w=[Q(1),Q(-11,7)]
for i in range(1,243): w.append(Q(-22,7)*w[-1]-w[-2])
for ell in range(3,244,3):
    k=val(ell,3);m=k+2
    f0=-2*(w[ell-1]-w[1]);fend=2*(w[ell]-1)
    assert val(f0,3)>=m and val(fend,3)>=m
    assert mod((f0+w[ell-1]*fend)/3**m,3)==(ell//3**k)%3
print('81 exact divided bilinear recurrence checks PASS')
