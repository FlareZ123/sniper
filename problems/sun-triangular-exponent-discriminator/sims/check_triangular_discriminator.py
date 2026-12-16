#!/usr/bin/env python3
"""Finite diagnostics for the exact order/valuation formula, not a proof of infinitude."""
from math import gcd, isqrt
from itertools import product

def factor(n):
    p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            yield p,e
        p+=1 if p==2 else 2
    if n>1:yield n,1

def tri(i):return i*(i-1)//2

def direct(a,m):
    seen=set();t=1%m;b=t
    while t not in seen:
        seen.add(t);b=b*a%m;t=t*b%m
    return len(seen)

def formula(a,m):
    u=1;L=1
    for p,e in factor(m):
        if a%p:
            u*=p**e
        else:
            b=abs(a);w=0
            while b%p==0:b//=p;w+=1
            while tri(L)*w<e:L+=1
    d=1
    if u>1:
        b=a%u
        while b!=1:b=b*a%u;d+=1
    h=d
    while h%2==0:h//=2
    divs=[]
    for q in range(1,isqrt(h)+1,2):
        if h%q==0:
            divs.append(q)
            if q*q!=h:divs.append(h//q)
    best=None
    for q in divs:
        r=2*d//q
        x=(r+2*L-1+q-1)//q
        x+=1-x%2
        y=(q+2*L-1+r-1)//r
        z=min(r+q*x,q+r*y)
        best=z if best is None else min(best,z)
    return (best-1)//2

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

def is_safe(p):return prime(p) and p%2==1 and prime((p-1)//2) and (p-1)//2>2

def main():
    c=0
    for a,m in product([i for i in range(-25,26) if abs(i)>1],range(1,601)):
        x,y=direct(a,m),formula(a,m)
        assert x==y,(a,m,x,y)
        c+=1
    print('Exact capacity formula comparisons:',c,flush=True)
    c=0
    for n in range(64,151):
        for m in range(1,5*n+1):
            actual=direct(16,m)>=n
            expected=is_safe(m) and m>=4*n-1
            assert actual==expected,(n,m,actual,expected)
            c+=1
    print('Base 16 safe-prime window comparisons:',c,flush=True)
    for t in range(10):
        k=19+24*t;n=2**k
        assert (n+1)%3==0 and (3*n+1)%5==0 and (4*n-1)%7==0 and (4*n-5)%3==0
        assert (k+1)%8==4 and (k+1)//4%2==1 and (2*n+1)%(2**4+1)==0
    print('Ten progression arithmetic checks passed; no brute-force claim at exponential n.')

if __name__=='__main__':main()
