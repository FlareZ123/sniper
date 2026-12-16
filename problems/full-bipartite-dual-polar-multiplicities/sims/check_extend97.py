#!/usr/bin/env python3
"""Independent exact continuous strip certificate, no floating point."""
from math import comb
from sympy import symbols, Poly, Rational as R, cancel, discriminant
a,q,z,x,y,lam=symbols('a q z x y lam')
E=a+1; c=(25*q+22)/50
ell,r,u,v=c-1,q-c,c-1/q,c-1/q**2
yy=z/q**2
B=(q-yy)*(E+yy); C=(1-yy)*(E/q+yy); D0=(1/q-yy)*(E/q**2+yy)
N=(a*a*ell*r-B)*(a*a*u*v+D0)+r*C*a*a*v
P=Poly(cancel(6250000*q**8*N),a,q,z)
M1=a*a*(25*q-28)*(25*q-22)*q**4-2500*(q**3-z)*(E*q*q+z)
M2=a*a*(25*q*q+22*q-50)*(25*q**3+22*q*q-50)*q+2500*(q-z)*(E+z)
M3=2500*q*q*a*a*(25*q-22)*(q*q-z)*(E*q+z)*(25*q**3+22*q*q-50)
assert P==Poly(M1*M2+M3,a,q,z)
b2=(q-1)*(a+2); b3=(q*q-1)*(1+E*q)
T3=(a*q*q-lam)*((a*q-lam)*(a-lam)+b2)+b3*(a-lam)
D=Poly(cancel(discriminant(T3,lam)/(q-1)**3),a,q)
shift=Poly(5**6*4**7*D.as_expr().subs({a:R(12,5)+x,q:R(15,4)+y}),x,y)
assert all(shift.coeff_monomial(x**i*y**j)>0
           for i in range(7) for j in range(8) if i+j>0)
# Exact cleared substitution, independently from polynomial expansion.
A=Poly(261265-83122*x+30257*x*x-10034*x**3,x,z)
Q=Poly(15+4*x,x,z)
ap=[A**i for i in range(7)]; qp=[Q**i for i in range(13)]
zp=[Poly(z**i,x,z) for i in range(5)]
def sub(poly,da,dq):
    return sum((c*100000**(da-i)*4**(dq-j)*ap[i]*qp[j]*zp[k]
      for (i,j,k),c in poly.terms()),Poly(0,x,z))
DS=sub(Poly(-D.as_expr(),a,q,z),6,7)
NS=sub(P,4,12)
assert (DS.degree(x),DS.degree(z),NS.degree(x),NS.degree(z))==(25,0,24,4)
def cb(n,k):return comb(n,k) if 0<=k<=n else 0
def check(poly):
    m,n=poly.degree(x),poly.degree(z)
    for k in range(m+1):
        for l in range(n+1):
            h=sum(int(c)*3**i*20**(m-i)*cb(m-i,k-i)*cb(n-j,l-j)
                  for (i,j),c in poly.terms() if i<=k and j<=l)
            assert h>0
check(DS);check(NS)
assert R(261265,100000)-R(83122,100000)*R(3,20)-R(10034,100000)*R(3,20)**3>R(12,5)
assert R(261265,100000)+R(30257,100000)*R(3,20)**2<R(27,10)
assert 2*R(12,5)*(R(11,8)**2-R(3,50)**2)>4
print("PASS: 55 shifted discriminant signs, 26 lower-curve signs, 125 pivot signs, exact identities")
