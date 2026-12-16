#!/usr/bin/env python3
"""Exact polynomial replay for the phase-independent boundary lattice identity."""
from fractions import Fraction as F
from math import gcd

def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z

def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a):z[i]+=x
    for i,x in enumerate(b):z[i]+=x
    while len(z)>1 and z[-1]==0:z.pop()
    return z

def shift(a,q):return [x*q**i for i,x in enumerate(a)]
def value(a,x):return sum(c*x**i for i,c in enumerate(a))
def Q(q,n):
    x=F(1)
    for i in range(1,n+1):x*=1-q**i
    return x

count=0
for q in map(lambda pr:F(*pr),[(1,10),(1,3),(1,2),(2,3),(4,5),(19,20)]):
    for M in range(1,11):
        for p in range(M):
            m=M-p
            c=[F(0),q**(1-m)]
            for i in range(1,m):c.append(-c[-1]*(1-q**(m-i))*q**(-(m-i-1)))
            assert value(c,F(1))==1
            for s in range(11):
                lhs=sum((-1)**j*q**(j*(j-1)//2-(m-1)*j)/Q(q,j) for j in range(s+1))
                rhs=(-1)**s*q**(s*(s-1)//2-(m-1)*s)*value(c,q**s)/Q(q,s)
                assert lhs==rhs
            V=[F(0)]
            for i in range(1,m+1):
                A=[F(0)]*(m-i)+[q**M*c[i]]
                for j in range(1,p+i):A=mul(A,[q**j,F(1)])
                V=add(V,A)
            P=[F(0)]*m+[F(1)]
            for j in range(1,p+1):P=mul(P,[q**j,F(1)])
            assert add(mul(V,[F(1),F(1)]),[-x for x in shift(V,q)])==shift(P,q)
            count+=1
print('PASS',count,'exact polynomial antiderivatives and',count*11,'partial sums')
for p,r in [(8,15),(7,16),(7,17),(7,25),(8,29)]:
    q=F(p,r); assert gcd(p,r)==1 and q<=F(2,3)
    f=lambda x:1+(1-q*q)*x-q*q*(1-q)**2*x*x
    assert f(r-1-q)<0 and f(p-1-q)>=0
    print('PASS rational',q,'negative numerator',f(r-1-q))
