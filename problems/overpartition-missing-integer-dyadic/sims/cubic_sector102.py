#!/usr/bin/env python3
"""Exact checks for the cubic-residue sector of the order formula.

Python stdlib only. The finite computations are diagnostics, not the proof.
Run: python cubic_sector102.py --max-t 16
"""
from math import gcd,isqrt
from functools import lru_cache
import argparse

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

def mobius(n):
    s=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

def omega(n):
    r=0;p=2
    while p*p<=n:
        if n%p==0:
            r+=1
            while n%p==0:n//=p
        p+=1
    return r+(n>1)

@lru_cache(None)
def representations(t):
    N=1<<(t+2)
    reps={}
    for u in range(1,isqrt(N-1)+1,2):
        n=N-u*u
        for v in range(1,isqrt(n//7)+1,2):
            if n%(v*v):continue
            m=n//(v*v)
            if m%8!=7:continue
            assert m not in reps
            reps[m]=(u,v)
    return reps

@lru_cache(None)
def class_number(m):
    h=0
    for a in range(1,isqrt(m//3)+1):
        for b in range(-a,a+1):
            if (b*b+m)%(4*a):continue
            c=(b*b+m)//(4*a)
            if a>c or ((abs(b)==a or a==c) and b<0):continue
            if gcd(gcd(a,abs(b)),c)==1:h+=1
    return h

def sector(t):
    return {m for m,(u,v) in representations(t).items() if m%3==0 and v%3!=0}

def exact(t):
    old=set().union(*(representations(d) for d in divisors(t) if d<t))
    return sector(t)-old

def formula(t):
    return sum(2*mobius(t//d)*((1<<d)-1)//3 for d in divisors(t) if d%2==0 and (t//d)%3!=0)

def mul(a,b,mod,t):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a>>t:a^=mod
    return c

def power(a,k,mod,t):
    r=1
    while k:
        if k&1:r=mul(r,a,mod,t)
        a=mul(a,a,mod,t);k>>=1
    return r

def pgcd(a,b):
    while b:
        while a and a.bit_length()>=b.bit_length():
            a^=b<<(a.bit_length()-b.bit_length())
        a,b=b,a
    return a

def irreducible(t):
    for f in range((1<<t)+1,1<<(t+1),2):
        x=2; a=x;ok=True
        for k in range(1,t+1):
            a=mul(a,a,f,t)
            if k<=t//2 and pgcd(a^x,f)!=1:
                ok=False;break
        if ok and a==x:return f
    raise AssertionError('no irreducible polynomial')

def field_count(t):
    if t%2:return 0
    f=irreducible(t);k=((1<<t)-1)//3
    ds=[d for d in divisors(t) if d<t]
    return sum(power(a,k,f,t)!=1 and all(power(a,1<<d,f,t)!=a for d in ds) for a in range(1,1<<t))

def main(max_t):
    for t in range(1,max_t+1):
        ms=sector(t);es=exact(t)
        h=sum(class_number(m) for m in ms)
        he=sum(class_number(m) for m in es)
        assert h==(2*((1<<t)-1)//3 if t%2==0 else 0),(t,h)
        assert he==formula(t),(t,he,formula(t))
        if t<=12:assert field_count(t)==he,(t,field_count(t),he)
        r=sum(omega(m)==2 for m in ms)
        re=sum(omega(m)==2 for m in es)
        tt=t
        while tt%3==0:tt//=3
        assert r%2==int(t%2==0),(t,r)
        assert re%2==int(tt==2),(t,re)
        print(f't={t:2}  all={len(ms):4}  exact={len(es):4}  H={h:8}  H_exact={he:8}  rank1={r}  rank1_exact={re}',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-t',type=int,default=16)
    main(p.parse_args().max_t)
