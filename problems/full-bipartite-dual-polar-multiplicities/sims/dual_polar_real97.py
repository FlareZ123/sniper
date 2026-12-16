#!/usr/bin/env python3
"""Exact certificate for the continuous q in [3.9,4] theorem (Agent97).
No numerical eigenvalues or floating point tests are used.
"""
from fractions import Fraction as F
from math import comb
from sympy import symbols, Poly, Rational, expand, cancel, discriminant, factor

a,q,z,lam,x,y=symbols('a q z lam x y')
E=a+1
c=(25*q+22)/50
ell,r,u,v=c-1,q-c,c-1/q,c-1/q**2
yy=z/q**2
B=(q-yy)*(E+yy)
C=(1-yy)*(E/q+yy)
D=(1/q-yy)*(E/q**2+yy)
N=(a*a*ell*r-B)*(a*a*u*v+D)+r*C*a*a*v
W=a*a
U=W+4*a+8
V1,V2=25*U-28*W,25*U-22*W
V3=25*U**2+22*U*W-50*W**2
V4=25*U**3+22*U**2*W-50*W**3
S1=V1*V2*U**4-2500*(U**3-z*W**3)*(E*U**2+z*W**2)
S2=V3*V4*U+2500*(U-z*W)*(E+z)*W**4
S=Poly(S1*S2+2500*W**2*U**2*V2*(U**2-z*W**2)*(E*U+z*W)*V4,a,z)
# Independent denominator clearing before the rational substitution:
p=Poly(cancel(6250000*q**8*N),q,a,z)
m=p.degree(q)
assert m==12
subst=Poly(sum(coef*U**i*a**(2*(m-i)+j)*z**k for (i,j,k),coef in p.terms()),a,z)
assert expand(subst.as_expr()-W**2*S.as_expr())==0
assert (S.degree(a),S.degree(z))==(24,4)

def cb(n,k):
    return comb(n,k) if 0<=k<=n else 0
def hom(k,l):
    return sum(int(s)*10000**(24-i)*
      sum(cb(i,j)*24300**(i-j)*24881**j*cb(24-i,k-j)
          for j in range(min(i,k)+1))*cb(4-t,l-t)
      for (i,t),s in S.terms())
assert all(hom(k,l)>0 for k in range(25) for l in range(5))
a1,a2,a3=a,a*q,a*q*q
b2=(q-1)*(a+2)
b3=(q*q-1)*(1+E*q)
T3=(a3-lam)*((a2-lam)*(a1-lam)+b2)+b3*(a1-lam)
Delta=discriminant(T3,lam)
Dbar=Poly(cancel(Delta/(q-1)**3),a,q)
assert (Dbar.degree(a),Dbar.degree(q))==(6,7)
shift=Poly(5**6*10**7*Dbar.as_expr().subs({a:Rational(12,5)+x,q:Rational(39,10)+y}),x,y)
assert shift.coeff_monomial(1)<0
assert all(shift.coeff_monomial(x**i*y**j)>0
           for i in range(7) for j in range(8) if i+j>0)
H=13*a**8+96*a**7+192*a**6+32*a**5-1216*a**4-2816*a**3-3840*a**2-2048*a-1024
deltaP=Poly(Delta,a,q)
assert deltaP.degree(q)==10
bnd=expand(sum(coef*a**i*U**j*W**(10-j) for (i,j),coef in deltaP.terms()))
assert expand(bnd+512*a**2*(a+2)**8*(a*a+2*a+4)*H)==0
al,au=Rational(24631837,10**7),Rational(24631838,10**7)
assert H.subs(a,al)<0<H.subs(a,au)
def qfun(A): return 1+4*(A+2)/A**2
assert qfun(F(243,100))>4
assert qfun(F(24881,10000))<F(39,10)
assert F(39424637,10**7)<qfun(au)<qfun(al)<F(39424640,10**7)
# Simple interval budgets for j=2, fixed-E monotonicity:
assert F(87,25)*F(137,25)>F(46,3)
assert (F(15)-F(1,3))*F(17,5)*F(39,10)>180
assert 64*(F(7,2)*16+F(1,3))<3648
assert F(3648)/(F(12,5)*(59-3))<28
assert 2*F(12,5)*(F(29,20)**2-F(3,50)**2)>4
assert F(12,5)*F(29,10)**2/2>4
print("PASS: 125 homogeneous pivot coefficients, 55 shifted discriminant coefficients, exact identities and brackets")
