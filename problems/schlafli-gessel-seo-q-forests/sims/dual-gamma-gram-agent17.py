#!/usr/bin/env python3
"""Exact diagnostics for the dual q-gamma Gram expansion; standard library only."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

@lru_cache(None)
def gauss(q,i,k):
    if i<0 or k<0 or k>i:return 0
    if k==0 or k==i:return 1
    return gauss(q,i-1,k-1)+q**k*gauss(q,i-1,k)

def g(q,n):
    a=q**(n*(n-1)//2)
    for h in range(1,n+1):a*=q**h-1
    return a

def G(q,b,n):
    z=1
    for h in range(n):z*=1+b*(q**h-1)
    return z

def qint(q,n):return (q**n-1)//(q-1)
def qfac(q,n):
    z=1
    for h in range(1,n+1):z*=qint(q,h)
    return z

@lru_cache(None)
def H(q,u,k):
    if not 0<=k<=u<=2*k:return 0
    d=u-k
    z=q**(d*d)*(q-1)**d*gauss(q,u,2*d)
    for h in range(1,d+1):z*=qint(q,2*h-1)
    return z

@lru_cache(None)
def TH(q,l,m,k):
    if m<0:return 0
    if l==0:return H(q,m,k)
    return q**m*TH(q,l-1,m,k)+(q**(m-1)*(q**m-1)*TH(q,l-1,m-1,k) if m else 0)

def R(q,u,l,k):return gauss(q,u,l)*TH(q,l,u-l,k)

def V(q,i,l,k):return q**(l*(i-l))*gauss(q,i,l)*gauss(q*q,i-l,k) if i>=l else 0

def A(q,n,l):
    a=[0]*n+[1]
    for h in range(n-1,-1,-1):
        b=[0]*(len(a)+1)
        for u,x in enumerate(a):
            b[u]+=x*(q**u+(q**h if h>=l else 0))
            b[u+1]+=x
        a=b
    return a

def main():
    identities=0
    for q in (2,3,4,5):
        for i,k in product(range(13),repeat=2):
            assert sum(gauss(q,i,u)*H(q,u,k) for u in range(i+1))==gauss(q*q,i,k)
            identities+=1
        for i,l,k in product(range(11),range(7),range(7)):
            assert sum(gauss(q,i,u)*R(q,u,l,k) for u in range(i+1))==V(q,i,l,k)
            identities+=1
        for n in range(1,8):
            for u in range(n,2*n+1):
                assert R(q,u,1,n-1)==F(q**(2*n-1)*qint(q,u)*H(q,u,n),q**u)
                identities+=1
        for c,i,j in product((F(0),F(1,3),F(1),F(3)),range(8),range(8)):
            b=1+c
            left=F(q**(i*j)*G(q,b,i+j),G(q,b,i)*G(q,b,j))
            right=F(0)
            for l in range(min(i,j)+1):
                w=F(c**l*q**(l*(l+1)//2)*g(q,l),G(q,b,l))
                for k in range(min(i,j)-l+1):
                    right+=w*g(q*q,k)*V(q,i,l,k)*V(q,j,l,k)
            assert left==right
            identities+=1
        for l,k in product(range(5),repeat=2):
            n=l+k;a=A(q,n,l)
            for u in range(n,2*n+1):
                assert R(q,u,l,k)==F(g(q,u)*a[u],q**(l*l+2*l*k)*g(q,l)*g(q*q,k))
                identities+=1
    print('exact identity comparisons',identities)
    vals=[]
    for q in (1,2):
        a,b=A(q,8,8),A(q,9,0)
        vals.append(a[10]*b[12]-a[12]*b[10])
    assert vals==[-10752,45358944350930991837142759620971436441600]
    print('strict sign change of raw minor:',*vals)
if __name__=='__main__':main()
