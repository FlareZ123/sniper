#!/usr/bin/env python3
"""Exact C^3 negative individual dual Gram term, not a full-minor witness."""
from math import comb, factorial, prod
from functools import lru_cache

@lru_cache(None)
def qi(n,q):return n if q==1 else (q**n-1)//(q-1)

@lru_cache(None)
def G(n,k,q):
    if k<0 or k>n or n<0:return 0
    if q==1:return comb(n,k)
    if k==0 or k==n:return 1
    return q**k*G(n-1,k,q)+G(n-1,k-1,q)

@lru_cache(None)
def H(u,k,q):
    d=u-k
    if d<0 or u<2*d:return 0
    return q**(d*d)*G(u,2*d,q)*prod(qi(2*i-1,q) for i in range(1,d+1))

@lru_cache(None)
def DH(l,t,k,q):
    if t<0:return 0
    if l==0:return H(t,k,q)
    return q**t*DH(l-1,t,k,q)+(q**(t-1)*qi(t,q)*DH(l-1,t-1,k,q) if t else 0)

def R(u,n,l,q):
    return G(u,l,q)*DH(l,u-l,n-l,q) if u>=l else 0

def det(U,J,q):
    a=[[R(u,n,l,q) for n,l in J] for u in U];n=len(a);sign=1;prev=1
    for k in range(n-1):
        if a[k][k]==0:
            for i in range(k+1,n):
                if a[i][k]:a[k],a[i]=a[i],a[k];sign=-sign;break
            else:return 0
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=p*a[i][j]-a[i][k]*a[k][j]
                assert z%prev==0
                a[i][j]=z//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

J=((2,1),(2,2),(3,0),(4,0),(5,0),(6,0))
U=(2,3,4,5,6,7)
V=(2,3,4,5,7,8)
a,b,c=det(U,J,1),det(V,J,1),det(U,J,2)
assert (a,b,c)==(-945,79380,1576806043232)
weight=2*prod(2**(n-l)*factorial(n-l) for n,l in J)
delta_U=sum(U)-sum(n for n,l in J)
delta_V=sum(V)-sum(n for n,l in J)
C_degree=sum(l for n,l in J)
r_degree=sum(n for n,l in J)+delta_U+delta_V
assert (C_degree,r_degree,weight)==(3,34,13045963161600)
coefficient=weight*a*b
assert coefficient==-978631185200578560000
print('normalized U,V determinants at q=1:',a,b)
print('normalized U determinant at q=2:',c)
print('individual cross Gram coefficient C^3 r^34:',coefficient)
