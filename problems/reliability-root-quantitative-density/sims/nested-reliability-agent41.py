#!/usr/bin/env python3
"""Exact rational certificate for the bounded-degree nested reliability construction."""
from fractions import Fraction as F
from math import comb

def clique_ratio(q,n):
    C=[None,F(1)]
    for i in range(2,n+1):
        C.append(1-sum(comb(i-1,j-1)*C[j]*q**(j*(i-j)) for j in range(1,i)))
    S=sum(comb(n-2,j-1)*C[j]*C[n-j]*q**(j*(n-j)) for j in range(1,n))
    return S/(q*(C[n]+S))

def parameters(x,e,p): return x/(1+x),x**e,x**p/(1+x**p)
def psi(u,a): return a*u/(1-(1-a)*u)
def invpsi(v,a): return v/(a+(1-a)*v)

def digits(x,e,p,U,k):
    h,a,w=parameters(x,e,p)
    assert 0<x<1 and e%2==0 and p%2==1
    assert 2*h<U<1 and 2*h+psi(U,a)<=U
    assert a/(1-(1-a)*U)**2<=F(1,2)
    assert w<=psi(2*h,a)-psi(h,a) and psi(h,a)+2*w<=h
    m=int(1/h); target=1-(m-1)*h
    out=[]; u=target
    for _ in range(k):
        assert h<=u<=2*h
        d=int((u-psi(h,a))/w)
        assert d>=2
        out.append(d); u=invpsi(u-d*w,a)
        assert h<=u<=2*h
    return m,out

def value(x,e,p,m,ds,U):
    h,a,w=parameters(x,e,p)
    u=2*h
    for d in reversed(ds):
        u=d*w+psi(u,a)
        assert 0<=u<=U
    return (m-1)*h+u

def sizes(n,e,p,m,ds):
    copies=m+1+len(ds)*e+sum(ds)*p
    vertices=(2*n-1)+len(ds)*e*(n-2)+sum(ds)*(1+p*(n-2))+(m-1)*(n-1)-1
    edges=copies*(n*(n-1)//2-1)
    return copies,vertices,edges,max(n-1,(2*p+e)*(n-2))

def main():
    n=3; q0=F(-3,17); q1=q0+F(1,10**23)
    x0=-clique_ratio(q0,n); x1=-clique_ratio(q1,n)
    assert (x0,x1)==(-2*q0/(1+q0),-2*q1/(1+q1))
    e,p,U,k=4,7,F(7,10),20
    m,ds=digits(x0,e,p,U,k)
    f0=value(x0,e,p,m,ds,U); f1=value(x1,e,p,m,ds,U)
    assert f0>=1 and f1<1
    print('q interval',q0,q1,'width',q1-q0)
    print('H order',n,'parallel exponents',e,p,'m',m,'digits',ds)
    print('F(q0)-1',float(f0-1),'F(q1)-1',float(f1-1))
    print('copies,vertices,edges,maximum degree upper bound:',sizes(n,e,p,m,ds))
    print('PASS: both inequalities checked exactly as rational numbers')
if __name__=='__main__': main()
