#!/usr/bin/env python3
"""Symbolic Taylor checks for the simple-pole location theorem (SymPy)."""
import sympy as s
z,w,X=s.symbols('z w X'); n=8
lc=s.series(s.log(s.cosh(X)),X,0,n+2).removeO()
ls=s.series(s.log(s.sinh(X)/X),X,0,n+2).removeO()
def even_sub(p, arg2):
    p=s.Poly(p,X)
    assert all(j[0]%2==0 for j,c in p.terms())
    return sum(c*arg2**(j[0]//2) for j,c in p.terms())
F=s.series((2*(even_sub(lc,z**3*w)-even_sub(lc,z*w))+s.log((1+z)/(1-z))+even_sub(ls,z*w*(1+z)**2)-even_sub(ls,z*w*(1-z)**2))/z,z,0,4).removeO().expand()
print('log(F_k)/z:',s.collect(F,z))
W=2
for j in range(1,4):
    c=s.symbols('c'); coeff=s.series(F.subs(w,W+c*z**j),z,0,j+1).removeO().expand().coeff(z,j)
    W+=s.solve(coeff,c)[0]*z**j
assert s.expand(W-(2+2*z+s.Rational(24,5)*z*z+s.Rational(1492,189)*z**3))==0
print('W expansion:',W)
print('t expansion:',s.series(-1/(4*z**3*W)+s.Rational(1,12),z,0,1))
assert s.series(-1/(4*z**3*W)+s.Rational(1,12),z,0,1).removeO()==-1/(8*z**3)+1/(8*z*z)+s.Rational(7,40)/z+s.Rational(769,7560)
print('PASS: location coefficients')
