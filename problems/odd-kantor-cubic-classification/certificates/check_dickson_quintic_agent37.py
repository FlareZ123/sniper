#!/usr/bin/env python3
"""Exact finite and symbolic checks for dickson-quintic-ceiling-agent37.md."""
from itertools import product
import sympy as s
t,H,a,b=s.symbols('t H a b')
f=s.Poly(H*((t+b)**5+a*(t+b)**3+a*a*(t+b)/5),t)
B,C,D,E=[f.nth(j) for j in (4,3,2,1)]
assert s.expand(25*H**2*D-15*H*B*C+4*B**3)==0
assert s.expand(125*H**3*E-25*H**2*C**2+5*H*B**2*C+B**4)==0
X,Y,Z=s.symbols('X Y Z')
assert s.expand((9*X+2*Y-Z)**2-5*X*(9*X+2*Y-Z)-25*X**2-5*(6*X*Y+2*X**2-3*X*Z)-(X-2*Y+Z)**2)==0
Q,U,g,G,z,sa,aa,tt=s.symbols('Q U g G z sa aa tt')
F=2*(Q+2*sa*z+U*z*z)**2*(g+tt*z)-(g+2*tt*z+G*z*z)*(Q+2*sa*z+U*z*z)*(Q+(sa-5*aa)*z)
C5=6*g*sa**2+3*g*Q*U+2*tt*Q*sa+10*g*sa*aa+10*tt*Q*aa-G*Q**2
assert s.expand(F).coeff(z,2)==s.expand(C5)
# Direct differentiation of the same P5 at u along d, dotted with d.
Frev=2*(U+2*sa*z+Q*z*z)**2*(tt+g*z)-(G+2*tt*z+g*z*z)*(U+2*sa*z+Q*z*z)*((sa-5*aa)+Q*z)
E5=6*tt*U*sa+10*tt*U*aa-2*G*sa**2+10*G*sa*aa+2*g*U**2-G*U*Q
assert s.expand(Frev).coeff(z,1)==s.expand(E5)
r=s.symbols('r')
f=(6+10*r)**2-5*(6+10*r)*(1+r)**2-25*(1+r)**4
assert s.expand(f)==-25*r**4-150*r**3-180*r**2-90*r-19
assert s.expand(f-f.subs(r,-r)+60*r*(5*r*r+3))==0
assert s.rem(s.expand((f+f.subs(r,-r))/2),r*r+s.Rational(3,5),r)==80
for p in (17,23,37,43):
    vals=[(x,x*x%p,x**3%p,x**5%p) for x in range(p)]
    found={(a,b,c) for a,b,c in product(range(p),repeat=3)
           if len({(w+a*z+b*y+c*x)%p for x,y,z,w in vals})==p}
    want={(a,0,a*a*pow(5,-1,p)%p) for a in range(p)}
    assert found==want,(p,found^want)
    print(p,len(found))
print("PASS: norm identities, both leading expansions, exact depressed quintic checks")
