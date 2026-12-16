#!/usr/bin/env python3
"""Exact symbolic replay for Toeplitz-five analytic frontier; requires SymPy.
The analytic IFT, tail, and Ax arguments are in the manuscript, not inferred
from this finite algebraic replay.
"""
import sympy as S
x,d,e,s,t,y,z=S.symbols('x d e s t y z')
q=1-x*d
N=12
def exp_trunc(v):
    return S.series(sum(v**i/S.factorial(i) for i in range(N)),x,0,N).removeO().expand()
def a(v):
    return 1-exp_trunc(-v)
def trunc(v,n):
    return S.series(v,x,0,n).removeO().expand()
a1,ax,ay,az=[a(v) for v in (x*s,x*x*s,q*x**3*s,(1-e*x*x)*q*q*x**4*s)]
b0=trunc(a1*a1-exp_trunc(-2*x*s)*ax*ax,4)
b1=trunc(ax*ax-exp_trunc(-2*x*x*s)*a1*ay,7)
b2=trunc(ay*ay-exp_trunc(-2*q*x**3*s)*ax*az,10)
assert S.expand(b0-(x**2*s**2-x**3*s**3))==0
assert S.expand(b1-(x**5*(d*s**2+s**3/2)+x**6*(-d*s**3/2-s**4/6+s**3)))==0
assert S.expand(b2-(x**8*(e*s**2+s**3/2)+x**9*(-2*d*e*s**2-d*s**3+s**3)))==0
f=trunc(b1*b1-exp_trunc(-3*x*x*s)*b0*b2,12)
assert all(f.coeff(x,i)==0 for i in range(10))
G0=S.factor(f.coeff(x,10)/s**4)
G1=S.factor(f.coeff(x,11)/s**4)
assert S.expand(G0-((d+s/2)**2-e-s/2))==0
assert S.expand(G1+(6*d*d*s-12*d*e+5*d*s*s-18*d*s-6*e*s+s**3-9*s*s+6*s)/6)==0
fr={e:d-S.Rational(1,4),s:1-2*d}
assert S.expand(G1.subs(fr)-(4*d*d+2*d+1)/12)==0
assert S.expand(-2*S.diff(G1,s).subs(fr)+(4*d*d-20*d+15)/6)==0
D=S.Matrix([[x,y,z],[1,x,y],[x,1,x]])
assert S.expand(D.det()-(x**3-2*x*y+x*y*y+(1-x*x)*z))==0
assert S.expand(D.det().subs({y:q*x*x,z:(1-e*x*x)*q*q*x**3})-x**5*(d*d-(1-x*x)*q*q*e))==0

A,B,C,V=S.symbols('A B C V')
r1,r2,r3,r4=S.symbols('r1 r2 r3 r4')
D3=1-2*A*A+2*A*A*B-B*B
P=A**4-3*A*A*B+2*A*A*B*B+B*B-B**4+2*A*C*(1-B+B*B-A*A)+(A*A-B)*C*C
M=S.Matrix([[A,B,C,V],[1,A,B,C],[A,1,A,B],[B,A,1,A]])
assert S.expand(M.det()-(P-V*D3))==0
def L(p):
    return r1*A*S.diff(p,A)+r2*B*S.diff(p,B)+r3*C*S.diff(p,C)
Q=S.expand(D3*L(P)-P*L(D3)-r4*P*D3)
assert S.expand(Q.coeff(C,2).subs(A,0)+B*((r2+2*r3-r4)*(1-B*B)+2*r2*B*B))==0
print("PASS: exact b0,b1,b2, G0,G1, frontier derivatives, strict-core coefficient, determinant and Ax elimination")
