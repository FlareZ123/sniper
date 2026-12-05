"""Exact central feature polynomials and rational parameter construction for all n>=5.
The theorem is analytic; this script checks finitely many n and supplies witnesses.
Requires Python 3 and SymPy. Usage: python script.py [max_n=12].
"""
import sympy as s
from math import factorial,prod
import sys
z,t=s.symbols('z t')
def minweight(r):
    n=r-1;d=1;out=0
    while n:
        k=min(n,d+1);out+=d*k;n-=k;d+=1
    return out
def poly_order(p):return min(i for (i,),_ in p.terms())
def features(k):
    f=sum(z**j/s.factorial(j) for j in range(2,k))
    ret=[]
    for i in range(k+1):
        for j in range((k-i)//2+1):
            if i+j==0:continue
            p=s.Poly((z**i*f**j).expand(),z)
            q=s.Matrix([p.nth(m) for m in range(1,k+1)])
            v=q.copy();v[k-1]=int((i,j)==(0,1))
            ret.append((i+j,s.Rational(1,factorial(i)*factorial(j)),q,v))
    return ret
def determinant_poly(feats,k,mode):
    H=s.zeros(k)
    for deg,w,q,v in feats:
        if mode=='vv':u=vv=v
        elif mode=='qv':u,vv=q,v
        else:u=vv=q
        H+=w*t**deg*u*vv.T
    return s.Poly(s.cancel(H.det(method='domain-ge')),t)
def construct(n):
    assert n>=5
    k=n-1;f=features(k)
    A=determinant_poly(f,k,'vv');N=determinant_poly(f,k,'qv');C=determinant_poly(f,k,'qq')
    D=1+k*(k-1)//2;fac=prod(factorial(i) for i in range(1,k))
    asym=-s.Rational(1,2)*sum(s.Rational(j*(j-1),factorial(j)*factorial(k-j+2)) for j in range(3,k))
    assert A.degree()==D and A.LC()==s.Rational(1,fac)
    assert N.degree()==D-1 and N.LC()==asym/fac<0
    assert all(c>=0 for c in A.all_coeffs()+C.all_coeffs())
    ao,co=poly_order(A),poly_order(C);m=minweight(n)
    assert min(ao,co)==m
    assert (C+2*s.Rational(1,factorial(k))*N+s.Rational(1,factorial(k)**2)*A).nth(m)>0
    if co<ao:
        t0=s.Integer(1);mu=s.Integer(1)
        while C.eval(t0)-mu**2*A.eval(t0)>=0:mu*=2
        nu=-mu
    else:
        xi0=N.nth(ao)/A.nth(ao)
        t0=s.Integer(1)
        while N.eval(t0)/A.eval(t0)==xi0:t0+=1
        xi=N.eval(t0)/A.eval(t0);mu=-(xi0+xi)/2
        nu=s.sign(mu+xi0)
        while True:
            F=C+(mu+nu)*N+mu*nu*A
            if F.nth(m)>0 and F.eval(t0)<0:break
            nu*=2
    F=C+(mu+nu)*N+mu*nu*A
    assert poly_order(F)==m and F.nth(m)>0 and F.eval(t0)<0
    assert F.degree()==k*(k+1)//2 and F.LC()>0
    assert (C+2*mu*N+mu**2*A).nth(m)>0
    print('n',n,'min t degree',m,'ord(A,C)',ao,co,'target t',t0,'mu,nu',float(mu),float(nu),'PASS',flush=True)
    return A,N,C,mu,nu,t0
if __name__=='__main__':
    for n in range(5,(int(sys.argv[1]) if len(sys.argv)>1 else 12)+1):construct(n)
