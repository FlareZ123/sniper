#!/usr/bin/env python3
"""Exact independent finite checks of the general-offset formulas."""
from fractions import Fraction as F
from math import comb,prod
import sympy as sp

def add(*a):
    z=[0]*max(map(len,a))
    for p in a:
        for i,v in enumerate(p):z[i]+=v
    return z
def sc(p,c):return [c*v for v in p]
def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z
def der(p):return [k*p[k] for k in range(1,len(p))]
def trim(p):
    while len(p)>1 and p[-1]==0:p.pop()
    return p
def negx(p):return [(-1)**k*v for k,v in enumerate(p)]
def modrev(p):
    a=mul(p,negx(p)); assert all(v==0 for v in a[1::2])
    return [(-1)**(i//2)*a[i] for i in range(len(a)-1,-1,-2)]
def lag(m,c):return [comb(m,k)*prod(range(c-m+1,c-k+1)) for k in range(m+1)]
def theta(p):return [i*v for i,v in enumerate(p)]

k,l,t=sp.symbols('k l t')
a=lambda k:2*k*k+10*k+18
b=lambda k:k*(k-1)
A=lambda l:a(k+1)*l+b(k+1)
D=lambda l:(a(k)*l+b(k))*(k-l)*(k+1-2*l)
p=sp.Poly(sp.expand((A(l+1)*D(l)-A(l)*D(l+1)).subs(k,2*l+2+t)),l,t)
rows=[[576,1398,1257,537,111,9],[19872,28900,15770,4172,526,24],[53888,65432,28428,5564,468,12],[59936,58400,19000,2464,104],[34688,25344,5472,352],[11072,5376,576],[1856,448],[128]]
assert p.as_expr()==sp.Poly(sum(v*l**i*t**j for i,row in enumerate(rows) for j,v in enumerate(row)),l,t).as_expr()

def coeffs(m,d):
    q,r=lag(m,2*m+d),lag(m+1,2*m+d)
    K=modrev(add(mul(q,der(r)),sc(mul(r,der(q)),-1)))
    P=modrev(q);Q=theta(P);U=[F(v,i+1) for i,v in enumerate(P)];V=[F(d*v,2*i+d) for i,v in enumerate(P)]
    B=(m+1)*(m+d);e=d-1
    N=trim(add(P,Q,[0]+sc(add(mul(U,Q),sc(mul(theta(U),P),-1)),e*B)))
    K0=trim(add(sc(mul(V,V),B),sc(V[1:],-1),sc(mul(add([2],sc(V,-1)),U),e*B),sc(add(sc(P,d+1),sc(Q,2)),-e),[0]+sc(add(sc(mul(U,U),B),sc(mul(add(sc(P,d+1),sc(Q,2)),U),-1),mul(P,P)),e*e*B)))
    assert K0==K
    assert min(K)>0 and min(N)>0
    N=N+[0]*(len(K)-len(N))
    assert all(K[i+1]*N[i]>=K[i]*N[i+1] for i in range(len(K)-1)),(m,d)
for m in range(1,21):
    for d in range(1,11):coeffs(m,d)
print("200 exact Wronskian modulus and coefficient-ratio tests PASS; 33 positive MLR coefficients")
# Independent numerical evaluation/interpolation of the two Newton ratios:
def gm(N,k):
    B=N*(N+1)
    P=[comb(2*i,i)*prod(B-j*(j+1) for j in range(i)) for i in range(k+3)]
    C=[-F(v,2*i-1) for i,v in enumerate(P)];Q=theta(P)
    Delta=add(mul(C,C),[-1,4*B])
    G=add(mul(C,Delta),[0]+sc(add(mul(add(Q,theta(Q)),Delta),sc(mul(Q,theta(Delta)),-1)),4),[0]+add(mul(mul(P,P),P),sc(P,-2),C,sc(Q,-4)),[0,0]+sc(theta(Q),4))
    Z=mul(P,P);T=mul(Q,Q)
    M=F(8*B*(8*T[k]-k*(k-1)*Z[k]),k*(k+2))
    return G[k+2],M
def newton(k,n):
    values=[gm(i,k) for i in range(n+1)]
    coeff=[]
    for i in range(n+1):
        B=i*(i+1)
        f=[prod(B-j*(j+1) for j in range(h)) for h in range(i+1)]
        coeff.append(tuple(F(values[i][a]-sum(coeff[j][a]*f[j] for j in range(i)),f[i]) for a in range(2)))
    return coeff[-1][0]/coeff[-1][1]
assert newton(8,4)==F(1037,1029)
assert newton(9,5)==F(22147,23520)
print("fixed-overlap counterexample PASS")
