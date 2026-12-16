#!/usr/bin/env python3
"""Exact finite determinant identities from gamma-mixing-obstruction-agent45.md."""
import sympy as s
from math import comb, factorial
X,Y,d,t=s.symbols('X Y d t')
def bell(c,N,Y):
    B={(0,0):s.Integer(1)}
    for n in range(1,N+1):
        for k in range(1,n+1):
            B[n,k]=s.expand(sum(comb(n-1,j-1)*c(j)*B.get((n-j,k-1),0) for j in range(1,n-k+2)))
    return [s.expand(sum(B.get((n,k),0)*s.rf(Y,k)*X**k for k in range(n+1))) for n in range(N+1)]
def det(a,m,shift=0):
    return s.expand(s.Matrix(m,m,lambda i,j:a[i+j+shift]).det())
T=sum(s.Rational((n+1)**n,factorial(n+1))*t**(n+1) for n in range(5))
q=[s.expand(sum(X**(k-1)*s.expand(T**k).coeff(t,n+1)/k for k in range(1,n+2))) for n in range(5)]
assert det(q,3)==17*s.Rational(1,144)+13*X**2/288-X**3/72+X**4/60+X**6/2160
a=bell(lambda j:d+1 if j==1 else 1,5,Y)
c=s.expand(a[3]*a[5]-a[4]**2).coeff(X,5).coeff(Y,2)
assert s.expand(c+2*(d+1)**2*(d*d-20*d-30))==0
assert c.subs(d,22)==-14812
b=bell(lambda j:d+1 if j==1 else 1,5,1)
E=8*d*X**4+2*d*(d+1)*(d*d+26)*X**5-4*(d+1)**3*(d*d-20*d-6)*X**6+36*(d+1)**5*(d+2)*X**7+72*(d+1)**7*X**8+24*(d+1)**9*X**9
assert s.expand(det(b,3,1)-E)==0
assert s.expand(E).coeff(X,6).subs(d,22)==-1849384
c=bell(lambda j:1+22*s.Rational(1,1000)**(j-1),5,1)
assert det(c,3,1).coeff(X,6)==-s.Rational(169538472690909,125000000)
h1,h2,h3=s.symbols('h1 h2 h3')
q1=h1+X/2
q2=h2+h1*X+X**2/3
q3=h3+(h2+h1**2/2)*X+h1*X**2+X**3/4
c=s.expand(q1*q3-q2*q2).coeff(X,2)
assert s.expand(c-(3*h1*h1-2*h2)/12)==0
assert c.subs({h1:s.Rational(11,2),h2:s.Rational(101,2)})==-s.Rational(41,48)
print("All exact gamma-mixing and normalized connected identities verified.")
