#!/usr/bin/env python3
"""Exact symbolic certificate and arithmetic tests for two-degree cone lemmas."""
from math import gcd,isqrt
import sympy as z
p,u,r=z.symbols('p u r',positive=True)
x=1/(p+u); y=1/(r*(p+u)); a=p-1; b=r*u-1
k=p+u-1; l=r*(p+u)-1; rho=a/(a+b); sigma=1-rho
s=(r*p+1)*(a+b)/a
K=(k*b+l*a)/(a+b); t=1/s; h=2*t/(K+2)
cL=1/(1-t-x); cH=1/(1-t-y); c=1/(1-x-y)
M11=cL+a*c; M22=cH+b*c; det=M11*M22-a*b*c*c
QHH=(1-t-y)*(rho+sigma*y/(1-t))
assert z.factor(M11/det)==z.factor(QHH)
D=(1-t-y)*(y+t-h); U=(1-2*t)*(t-h/2)+(y-t)**2
res=z.factor(QHH-D-r*p*U)
F=p**4*r+3*p**3*r**2*u-5*p**3*r+2*p**2*r**3*u**2+p**2*r**2*u**2-7*p**2*r**2*u-p**2*r*u+6*p**2*r+p**2*u+p*r**3*u**3-p*r**2*u**2-2*p*r*u-2*p*u+2*p+r**2*u**3-2*r*u**2+2*u
Den=r*(p+u)**2*(p*r+1)*(p+r*u-2)*(p**2*r+p*r**2*u-2*p*r+r*u-1)*(p**2*r+2*p*r*u-p*r+r*u**2-u-2)
assert res==z.factor(-(r*u-1)*(p*r-p+2)*F/Den)
P,V,R=z.symbols('P V R',nonnegative=True)
shift=z.Poly(z.expand(F.subs({p:P+2,u:V+1,r:R+1})),P,V,R)
assert all(c>0 for c in shift.coeffs()) and shift.coeff_monomial(1)==5
print('PASS: quotient and high-clique factorization,',len(shift.terms()),'positive shifted monomials')

def divisors(n):
    ds=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            ds.append(i)
            if i*i!=n:ds.append(n//i)
    return ds

def two_defect_orders(dL,dH):
    """All size/profile candidates; no upper bound in s is assumed."""
    delta=dL-dH
    for g in divisors(delta):
        if g<2:continue
        h=delta//g
        for j in range(1,g):
            c=dH+j*h+2; A=j*(g-j)*h+g-2*j
            assert A>0
            for L in divisors(A*c):
                s=c+L
                k=s-dL-1;l=s-dH-1
                if k<2 or gcd(k+1,l+1)!=g:continue
                a=(k+1)//g*j-1;b=(l+1)//g*(g-j)-1
                if min(a,b)<1:continue
                if s*a%(a+b):continue
                NH=s*a//(a+b);NL=s-NH
                u=k-a;v=l-b
                if min(u,v)<1 or NL<u+1 or NH<v+1 or NL<b or NH<a:continue
                if NL*u%2 or NH*v%2:continue
                yield s,k,l,NL,NH,a,b

if __name__=='__main__':
    n=0
    for dL in range(2,31):
        for dH in range(1,dL):
            for s,k,l,NL,NH,a,b in two_defect_orders(dL,dH):
                assert NL+NH==s and NL*a==NH*b
                assert (a+1)*(l+1)+(b+1)*(k+1)==(k+1)*(l+1)
                n+=1
    print('PASS: divisor reduction emitted',n,'valid arithmetic profiles for D<=30')
