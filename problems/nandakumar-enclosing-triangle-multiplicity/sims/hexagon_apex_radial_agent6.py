#!/usr/bin/env python3
"""Exact scalar identities for the opposite-excircle radial obstruction.
The inequalities and geometry are proved in the associated manuscript.
No floating point computations or sampling enter this checker.
"""
import sympy as s
A,z,T,y,t,d,m,p,r,a=s.symbols('A z T y t d m p r a')
x=y*(1-A)/(A+y*y)
Z=(1-x*y)/(x+y)
assert s.cancel(y*Z-A)==0
assert s.cancel(x*Z-A*(1-A)/(A+y*y))==0
B0=(1-A)/(1+t*t*A)
KL=(x+t)*(1-x*t)/(x*(1+t*t))
KR=(t-y)*(1+t*y)/(y*(1+t*t))
L0=s.cancel((B0*KL-x*Z)*(1+t*t*A)*(A+y*y)*y*(1+t*t))
R0=s.cancel((B0*KR-A)*y*(1+t*t)*(1+t*t*A))
L=T*T*(z**4+z**3*(A-1)+z*(A**3-A**2))+T*(z**3*(1-A)+z*z*(-A*A+4*A-1)+z*(A**3+A*A-2*A))+A*A
R=(1-A)*(1-z)*(1+T*z)-A*z*(1+T)*(1+T*A)
for v,expr in ((L0,L),(R0,R)):
    assert s.cancel(v.subs(y,t*z)/t-expr.subs(T,t*t))==0
C=(1-z)*(1+T*z);B=2-(1-T)*z
assert s.expand(L-(1-A)*R-(1+T*z*z)*(A*B-C))==0
Q=T*(T*T+2*T-1)*z*z+(1+T)**2*z-2
assert s.cancel(R.subs(A,C/B)*B*B/C-(z-1)*Q)==0
assert s.factor(Q.subs(z,1))==(T+1)*(T*T+2*T-1)
cs=[A*(1+T)*(T*A*A-T*A+T+A),T*(1+T)*(A**3-A*A+3*A+1),T*(3*T*(A+1)-A*A+A+2),T*(T*(A+3)+1-A),T*T]
assert s.expand(L.subs(z,1+d)-sum(c*d**i for i,c in enumerate(cs)))==0
assert s.expand(s.Poly(s.expand(L),A).coeff_monomial(A**3)-T*z*(T+1))==0
assert s.expand(s.Poly(s.expand(L),A).coeff_monomial(A*A)-(1+T*z*(1-T-z)))==0
assert s.expand(L.subs(A,0)+T*z*z*C)==0
S=(1-m)*(1-p);r0=(1-m)*p;X=1-2*p;Y2=4*m*p*(1-p)
assert s.expand((X+r0)**2+Y2-(1-r0)**2)==0
assert s.expand((X-S)**2+Y2-(1-S)**2)==0
assert s.expand(X*X+Y2-(1-4*r0*(1-p)))==0
assert s.expand(4*(1-p)-2*(1+X))==0
assert s.cancel(2*((1-T)/(1+T)-T)+2*(T*T+2*T-1)/(T+1))==0
print('PASS: extouch radial support polynomial identities and apex coordinates')
