#!/usr/bin/env python3
"""Exact SymPy finite algebra checks for the two Toeplitz-five endpoint layers."""
import sympy as S
h,E,a,t,x,y,z,d,s=S.symbols('h E a t x y z d s')
X=1-h**3
rho=1-E*h**3
q=1-(1+E/2)*h**3+a*h**4
Y=q*X*X
Z=rho*q*q*X**3
A0=1-X*X
A1=X*X-Y
A2=Y*Y-X*Z
B0=-1+X*X*(2+X)
B1=-X**3+Y*(2*X+(1+Y)/2)
B2=-Y**3+X*Z*(2*Y+(X+Z)/2)
H0=A1*A1-A0*A2
H1=2*A1*B1-A0*B2-A2*B0+3*X*A0*A2
Dp=(1+Z)*(1+X)-(X+Y)**2
Dm=(1-Z)*(1-X)-(X-Y)**2
def check(poly, n, expected):
    pp=S.Poly(poly,h)
    got=sum(pp.nth(i)*h**i for i in range(n))
    assert S.expand(got-expected)==0,(got,expected)
check(H0,8,(1-E/2)**2*h**6-a*(E+2)*h**7)
check(H1,6,-4*a*h**4)
check(Dp,6,(4-2*E)*h**3)
check(Dm,7,(1-E*E/4)*h**6)
G=(1-S.exp(-t))**4*(1-S.exp(-2*t))**2*(1-S.exp(-3*t))
assert S.series(G,t,0,8).removeO().expand()==12*t**7
Hgeneral=(x*x-y)**2-(1-x*x)*(y*y-x*z)
assert S.expand(Hgeneral-x*(x**3-2*x*y+x*y*y+(1-x*x)*z))==0
G1=-(6*d*d*s-12*d*E+5*d*s*s-18*d*s-6*E*s+s**3-9*s*s+6*s)/6
assert S.diff(G1,s).subs({d:S.Rational(1,2),E:S.Rational(1,4),s:0})==S.Rational(1,2)
assert S.expand(G1.subs({E:d-S.Rational(1,4),s:1-2*d})-(4*d*d+2*d+1)/12)==0
print("PASS: H0/H1 cubic-layer coefficients, PSD blocks, Gaussian leading term, log-core identity, small-x switch")
