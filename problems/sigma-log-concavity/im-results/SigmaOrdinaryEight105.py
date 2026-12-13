#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb
from functools import lru_cache

def N(p,d):
 a=p*(p-1)**3;b=p*(p-1)*(p-2)**3
 return [p**3,a,a+b,a+3*b+p*(p-1)*(p-2)*(p-3)**3][d]
def floorroot(x,k):
    if x==0:return 0
    u=1<<((x.bit_length()+k-1)//k)
    while True:
        v=((k-1)*u+x//u**(k-1))//k
        if v>=u:
            assert u**k<=x<(u+1)**k;return u
        u=v
@lru_cache(None)
def PU(p,n,b):
    if p<2:return 0,0
    if p==2:return 2,2**(n//4)
    m=n+b//2
    L=F(p**n)*F(p-1,p)**m
    U=F(p**(3*n))*F(N(p,2),p**2)**(n-b)*F(N(p,3),p**3)**b
    lo=-(-L.numerator//L.denominator);hi=floorroot(U.numerator//U.denominator,6)
    d=p*(p-1);lo=(lo+d-1)//d*d;hi=hi//d*d
    assert lo<=hi,(p,n,b,lo,hi)
    return lo,hi
@lru_cache(None)
def B(p,n,b):
    if p<2:return 0,0
    lo=0;hi=None;l=0;u=0
    for j in range(p-1):
        c=comb(p,j);a,bnd=PU(p-j,n,b)
        l+=c*(a if j%2==0 else -bnd);u+=c*(bnd if j%2==0 else -a)
        if j%2==0:hi=u if hi is None else min(hi,u)
        else:lo=max(lo,l)
    return max(0,lo,l),min(hi,u)
def check(q,n,b):
    x=B(q,n,b)[0];a=B(q-1,n,b)[1];c=B(q+1,n,b)[1]
    return (q+1)*x*x>=q*a*c
if __name__=='__main__':
 for q in (7,8):
    nmax=q+1
    while 2*q*(q+1)*(q-1)**nmax>q**nmax:nmax+=1
    count=0
    for n in range(17,nmax):
        for b in range(0,n+1,2):
            assert check(q,n,b),(q,n,b)
            count+=1
    print(q,nmax,count,'PASS')
