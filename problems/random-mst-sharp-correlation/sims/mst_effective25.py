#!/usr/bin/env python3
"""Exact small-n regression for A25's complex-seed and beta-integral bounds."""
from fractions import Fraction as F
from math import comb, factorial, isqrt
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 45

def beta(a,b):
    assert a>=1 and b>=1
    return F(1,b*comb(a+b-1,a-1))

def unicyclic(k):
    if k<3:return 0
    u=sum(F(factorial(k)//factorial(k-l)*k**(k-l),2*k) for l in range(3,k+1))
    assert u.denominator==1
    return int(u)
u=[unicyclic(k) for k in range(N+1)]
b=[0]*(N+1)
for k in range(4,N+1):
    z=F((comb(k,2)-k)*u[k])+sum(F(comb(k,a)*a*(k-a)*u[a]*u[k-a],2) for a in range(3,k-2))
    assert z.denominator==1
    b[k]=int(z)
W=[F(0)]*4
C=[[],[1]]
checks=0
for n in range(2,N+1):
    m=comb(n,2)
    cn=[0]*(m+1);cn[0]=1
    p=[0]*(m+1)
    for k in range(1,n):
        sh=k*(n-k); a=comb(n-1,k-1); z=comb(n-1,k)
        for i,v in enumerate(C[k]):
            if v:cn[sh+i]-=a*v;p[sh+i]+=z*v
    C.append(cn)
    if n<4:continue
    L=sum(F(v,i) for i,v in enumerate(p) if v and i)
    U=sum(F(v,i+1) for i,v in enumerate(p) if v)
    T=[F(0),F(0)]; V=[F(0),F(0)]
    J=[F(0)]*(n+1)
    dev=F(0)
    for k in range(1,n+1):
        S=k*(n-k)+comb(k,2)-k
        tcount=1 if k==1 else k**(k-2)
        for j in (0,1):
            T[j]+=comb(n,k)*tcount*beta(k,S+1+j)
            if k>=3:V[j]+=comb(n,k)*u[k]*beta(k+1,S+j)
        if k>=4:
            J[k]=comb(n,k)*b[k]*beta(k+1,S)
            mean=sum(F(1,S+i) for i in range(k+1))
            # sqrt(var) <= ceil(sqrt(k+1))/S, rational and rigorous.
            sd=F(isqrt(k)+1,S)
            dev+=J[k]*(abs(mean-F(1,n))+sd)
    W.append(sum(J[k]/k for k in range(4,n+1)))
    pair=sum(J[k]/k*W[n-k] for k in range(4,n+1))
    assert sum(J)<=F(n,4),(n,'disjoint seed sizes')
    assert abs(L-T[0]-V[0]+F(1,n))<=dev+pair,(n,'exponential complex')
    assert abs(U-T[1]-V[1]+F(1,n))<=dev+pair+F(1,2*n*n),(n,'uniform complex')
    checks+=3
    if n<=6 or n%10==0 or n==N:
        print(n,'births',float(sum(J)),'weighted',float(W[n]),'complex error',float(L-T[0]-V[0]+F(1,n)),'bound',float(dev+pair),flush=True)
print('PASS',checks,'exact rational tests through',N)
