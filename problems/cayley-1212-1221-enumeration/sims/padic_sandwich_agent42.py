#!/usr/bin/env python3
"""Exact diagnostics for the p-adic event compression theorem.
No external libraries. Tests the general s theorem, not only prime powers.
The all-s high-height result also uses the existing c<=80 certificate.
"""
from fractions import Fraction
from math import comb
from random import Random


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def vp(n,p):
    assert n>0
    e=0
    while n%p==0:
        n//=p; e+=1
    return e


def M(s,u,j):
    assert 0<=u<s and 0<=j<=u
    return C(u+j,u)*C(2*s-1-u-j,s-1-u)


def P(s,t,h):
    return sum(M(s,t-1,j) for j in range(max(0,t-h+1)))


def prefix(s,t,h):
    r=2*t-h
    return sum(C(r,k)*C(2*s-r,s-k) for k in range(t,min(r,s)+1))


def compress(s,t,h,p,k):
    m=vp(s,p)
    assert 1<=k<=m+1
    q=p**(m-k+1)
    S=s//q
    T=(t-1)//q+1
    K=T-(t-h)//q
    return P(S,T,K) % (p**k)


def H(s,a,h):
    b=s-a
    ca,cb=C(2*a,a),C(2*b,b)
    return ca*cb+P(s,a,h)+P(s,b,h)-cb*C(2*a-h,a)-ca*C(2*b-h,b)


def check():
    carry=term=event=literal=dyadic=aligned=0
    # Systematic small general totals, including composite prime-power multiples.
    for s in range(2,65):
        for p in (2,3,5,7,11,13):
            if s%p: continue
            m=vp(s,p)
            for u in range(s):
                for j in range(u+1):
                    z=M(s,u,j)
                    if j:
                        assert vp(z,p)>=max(0,m-vp(j,p)); carry+=1
                        if s==p**m:
                            assert vp(z,p)==m-vp(j,p)
                    for k in range(1,m+2):
                        q=p**(m-k+1)
                        target=M(s//q,u//q,j//q) if j%q==0 else 0
                        assert (z-target)%(p**k)==0
                        term+=1
            for t in range(1,s+1):
                for h in range(1,t+3):
                    z=P(s,t,h)
                    assert z==prefix(s,t,h); literal+=1
                    for k in range(1,m+2):
                        assert z%(p**k)==compress(s,t,h,p,k); event+=1
            # Aligned whole-coefficient compression at all positive h, including 1.
            for a in range(1,s):
                b=s-a
                for h in range(1,s+1):
                    r=min(vp(a,p),vp(b,p),vp(h,p))
                    for k in range(1,r+2):
                        q=p**(r-k+1)
                        if q==1: continue
                        assert (H(s,a,h)-H(s//q,a//q,h//q))%(p**k)==0
                        aligned+=1
    # Larger total samples plus every split and height in dyadic totals up to 128.
    rng=Random(42150819)
    for p,s in ((2,128),(2,256),(2,384),(2,1024),(3,81),(3,243),(3,486),(5,125),(5,625),(7,343)):
        m=vp(s,p)
        for _ in range(80):
            t=rng.randint(1,s); h=rng.randint(1,t+2); k=rng.randint(1,m+1)
            assert P(s,t,h)%(p**k)==compress(s,t,h,p,k); event+=1
            assert P(s,t,h)==prefix(s,t,h); literal+=1
    for m in range(1,8):
        s=2**m
        for a in range(1,s//2+1):
            b=s-a
            for h in range(1,b+3):
                z=H(s,a,h)
                assert z%2==(int(h<=a)+int(h<=b))%2; dyadic+=1
                if h<=a:
                    assert z%4==2*int(a==b or a+h<=s//2); dyadic+=1
    # Exact rational base for the geometric high-height theorem.
    c=60
    U=Fraction(C(3*c+1,c),2**(c+1)*C(2*c,c))
    V=4*Fraction(c,2*c-1)*U*c*(2*c+1)
    assert V<Fraction(1,2)
    print(f'PASS {carry} carry valuations, {term} term congruences, {event} event compressions, {literal} independent prefix identities, {aligned} aligned full-coefficient compressions, {dyadic} dyadic parity/mod-four checks; V(60)={V}<1/2')


if __name__=='__main__':
    check()
