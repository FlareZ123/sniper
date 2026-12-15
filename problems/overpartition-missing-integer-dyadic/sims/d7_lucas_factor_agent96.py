#!/usr/bin/env python3
"""Finite exact regressions for the D=7 Lucas rank-sector identities."""
from itertools import combinations
from math import gcd, lcm

def U(n):
    a,b=0,1
    for _ in range(n): a,b=b,b-2*a
    return a

def A(n):
    a,b=2,1
    for _ in range(n): a,b=b,b-2*a
    return a

def prime(n):
    if n<2:return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p==0:return n==p
    d,s=n-1,0
    while d%2==0:s+=1;d//=2
    for a in (2,325,9375,28178,450775,9780504,1795265022):
        if a%n==0:continue
        x=pow(a,d,n)
        if x in (1,n-1):continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def rho(n):
    if n%2==0:return 2
    if n%3==0:return 3
    c=1
    while True:
        x=y=2;d=1
        while d==1:
            x=(x*x+c)%n;y=(y*y+c)%n;y=(y*y+c)%n
            d=gcd(abs(x-y),n)
        if d!=n:return d
        c+=1

def factor(n):
    out={}
    def rec(x):
        if x==1:return
        if prime(x):out[x]=out.get(x,0)+1;return
        d=rho(x);rec(d);rec(x//d)
    rec(abs(n))
    return out

def rank(p,limit):
    a,b=0,1
    for r in range(1,limit+1):
        a,b=b,(b-2*a)%p
        if a==0:return r
    raise AssertionError((p,limit))

def divs(n):
    ds=[1]
    for p,e in factor(n).items():ds=[d*p**j for d in ds for j in range(e+1)]
    return sorted(ds)

def mu(n):
    f=factor(n)
    if any(e>1 for e in f.values()):return 0
    return -1 if len(f)%2 else 1

def tau2(n):
    z=1
    for e in factor(n).values():z*=2*e+1
    return z

def check_rank(m):
    fs=factor(U(m))
    rp=[(p,e,rank(p,m)) for p,e in fs.items()]
    assert all(p%8 in (1,7) and m%r==0 for p,e,r in rp),(m,rp)
    for p,e,r in rp:assert factor(U(r)).get(p,0)==e,(m,p,e,r)
    s=sum(e for p,e,r in rp if r==m)
    pair=sum(e*f for (_,e,r),(_,f,t) in combinations(rp,2) if lcm(r,t)==m)
    direct=(2*s+4*pair)%8
    inverse=sum(mu(m//d)*tau2(U(d)) for d in divs(m))%8
    assert direct==inverse,(m,direct,inverse,rp)
    return (m,len(fs),s,pair,direct)

def check_quotient(b):
    n=3**b;u=U(n);a=A(n);p=2**n
    q=a**4-3*p*a**2+p**2
    assert a*a+7*u*u==2**(n+2)
    assert q-5*p*p==-7*u*u*(a*a+p)
    assert U(5*n)==u*q and gcd(abs(u),abs(q))==1
    assert q%8==1 and q%3==2 and q%5==4 and q%7==5
    assert q%840==89
    assert rank(89,15)==15 and U(15)==-89
    assert factor(q).get(89)==1 and 89 not in factor(u)
    assert tau2(U(5*n))==tau2(u)*tau2(q)
    assert tau2(q)%3==0
    return (b,n,u,q,tau2(u)%8,tau2(q)%8)

if __name__=="__main__":
    for m in (3,5,9,15,25,27,45,75,81,125,135):print("rank",check_rank(m))
    for b in (1,2,3):print("quotient",check_quotient(b))
    print("PASS: D=7 Lucas factor, fixed 89 divisor, and rank/Mobius regressions")
