#!/usr/bin/env python3
"""Exact rank-two defect 2**h*q**2 cover, h=0..12.

Uses the proved w>=1862 barrier and prior rank-two D<=35000 exclusion.
All integers exact; no primality heuristic for recovered p.
"""
from math import gcd,isqrt
from collections import Counter


def primes(n):
    s=bytearray(b'\1')*(n+1);s[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if s[i]:s[i*i:n+1:i]=b'\0'*((n-i*i)//i+1)
    return [i for i in range(3,n+1,2) if s[i]]


def divisors(n):
    ds=[]
    for j in range(1,isqrt(n)+1):
        if n%j==0:
            ds.append(j)
            if j*j!=n:ds.append(n//j)
    return ds


def cover(h):
    H=1<<h;C=Counter();unresolved=[]
    for q in primes(10*H-1):
        C['prime']+=1
        # t k^2 <= 4 H (q+1)/q, so t>=1 gives this bound.
        kmax=isqrt(4*H*(q+1)//q)
        for k in range(1,kmax+1,2):
            D=(k*q+1)//2
            if D<=35000 or D%2==0:continue
            C['D']+=1
            D2=D*D;t=H*q*q//D2+1;c=D2*t-H*q*q
            if t>4*H or t*k*k*q>4*H*(q+1):continue
            if not 0<c<=(D-1)*(D-2) or (D-1)*(D-2)%c:continue
            if gcd(c,t)!=1 or gcd(c,H*q)!=1:continue
            C['defect']+=1
            for a in {q,H*q}:
                if gcd(a,D)!=1:continue
                for b in divisors(t):
                    M=a+b
                    if M%c or gcd(a,b)!=1:continue
                    G=t//b;K=M//c;v=D2*G*K
                    if (v-1)%a:continue
                    p=1+M*((v-1)//a)
                    if p%2==0 or gcd(p,D)!=1 or p<=v+1:continue
                    if min(v,p-v)<=200000 or p<=10**7:continue
                    # The exact scalar's completed-square discriminant at R=2.
                    C['profile']+=1
                    m=D*p;Q=c*c*p**4+4*c*t*(m-2)*((p+1)*m-2)
                    if isqrt(Q)**2!=Q:
                        C['nonsquare']+=1;continue
                    unresolved.append((h,q,k,D,t,c,a,b,v,p))
    return C,unresolved


if __name__=='__main__':
    total=Counter();bad=[]
    for h in range(13):
        C,u=cover(h);total.update(C);bad+=u
        print(h,dict(C),'unresolved',len(u))
    print('TOTAL',dict(total),'unresolved',bad)
    assert not bad
