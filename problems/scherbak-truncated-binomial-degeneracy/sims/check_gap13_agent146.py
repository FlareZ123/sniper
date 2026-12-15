#!/usr/bin/env python3
"""Exact small-index polynomial certificates and rational tail bounds for gap (1,3)."""
from fractions import Fraction as F
import sympy as sp

b,q,t=sp.symbols('b q t')
A=(b+2)*(b+3); B=2*(b+3)*(q-1); C=3*(q-1)*(q-2)
# Check the affine-recurrence elimination independently, normalized by B_(b-1).
coeff=[sp.Integer(1)]
for j in range(1,5):
    coeff.append(sp.cancel(coeff[-1]*(q+1-j)/(b-1+j)))
E=coeff[4]-coeff[1]*t**3-(coeff[1]-t)*(coeff[1]*t**2+coeff[2]*t+coeff[3])
scalar=-q*(b+q)/(b**2*(b+1)*(b+2)*(b+3))
assert sp.cancel(E-scalar*(A*t**2+B*t+C))==0
print('PASS: exact recurrence elimination')

def tail(b): return F(7,4)**(b-1)*F(3,8)**(b+2)/2
def lower(b): return F(b-1,128*(b+2)**3*(b+3))
assert F(7,4)**2>3
assert sum(F(1,sp.factorial(j)) for j in range(4))==F(8,3)
assert tail(29)<lower(29)
assert F(31,32)**2*F(31,33)>F(21,32)
print('PASS: analytic tail base and monotonic ratio')

# W(t)=sum_(j=0)^(b-1) (b-j) binom(b+q,j) t^(b-1-j).
# Remainders after j Horner steps scaled by A^j*j!, and q=3+X.
x=sp.symbols('X'); total=0
for n in range(2,29):
    a=int(A.subs(b,n)); bb=sp.Poly(B.subs({b:n,q:3+x}),x)
    cc=sp.Poly(C.subs(q,3+x),x)
    r=sp.Poly(n,x); s=sp.Poly(0,x); f=sp.Poly(1,x); ap=1
    for j in range(1,n):
        f*=sp.Poly(n+4+x-j,x); ap*=a
        r,s=(n-j)*ap*f-j*cc*s,j*(a*r-bb*s)
    assert r.degree()==n-1 and s.degree()==n-2
    for p in (r,s):
        assert len(p.coeffs())==p.degree()+1 and min(p.coeffs())>0
        total+=len(p.coeffs())
assert total==783
print('PASS: 27 small indices, 783 strictly positive integer coefficients')
