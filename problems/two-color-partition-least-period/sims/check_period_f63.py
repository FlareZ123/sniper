#!/usr/bin/env python3
"""Independent exact regression for F_k: finite q-binomial expansion, not F recurrence.
Pure standard library; default J=0..10, p=3,5,7,11,13, h=1,2,3.
Checks literal integral quotient, coprimality mod p, and exact order in the
monic denominator quotient for prime powers (no coefficient-prefix inference).
"""
from functools import lru_cache
from math import lcm
import argparse


def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a


def add(a,b):
    c = a.copy() + [0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i] += x
    return trim(c)


def mul(a,b,mod=None):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    bs=[(j,y) for j,y in enumerate(b) if y]
    for i,x in enumerate(a):
        if x:
            for j,y in bs: c[i+j]+=x*y
    if mod is not None: c=[v%mod for v in c]
    return trim(c)


def shift(a,j,sgn=1): return [0]*j+[sgn*x for x in a] if a else []


def divrem(a,b,mod=None):
    assert b
    a=a.copy(); q=[0]*max(0,len(a)-len(b)+1)
    inv=pow(b[-1],-1,mod) if mod else None
    bs=[(j,y) for j,y in enumerate(b) if y]
    while len(a)>=len(b):
        i=len(a)-len(b)
        if mod:
            v=a[-1]*inv%mod
        else:
            v,r=divmod(a[-1],b[-1]); assert r==0
        q[i]=v
        for j,y in bs:
            a[i+j]-=v*y
            if mod: a[i+j]%=mod
        trim(a)
    return trim(q),a


def exact(a,b):
    q,r=divrem(a,b); assert not r
    return q


def gcd_mod(a,b,p):
    a=trim([x%p for x in a]); b=trim([x%p for x in b])
    while b: a,b=b,divrem(a,b,p)[1]
    return a


@lru_cache(None)
def cyclo(d):
    a=[-1]+[0]*(d-1)+[1]
    for e in range(1,d):
        if d%e==0: a=exact(a,cyclo(e))
    return a


def one_minus(d): return [1]+[0]*(d-1)+[-1]


def mult(d,J): return J//d + 2*(d <= 2*(J%d)+1)


def vp(n,p):
    v=0
    while n%p==0: n//=p; v+=1
    return v


def phi_power(p,i): return 1 if i==0 else (p-1)*p**(i-1)


def root_mult(e,J,p):
    i=0; total=0
    while e*p**i<=2*J+1:
        total+=phi_power(p,i)*mult(e*p**i,J); i+=1
    return total


def factors(n):
    d=2
    while d*d<=n:
        if n%d==0:
            yield d
            while n%d==0:n//=d
        d+=1
    if n>1:yield n


def reduced_from_sum(J):
    # [j choose ell]_{q^2}, finite polynomial Pascal recurrence.
    B=[[1]]; P=[1]
    for j in range(1,J+1):
        old=B
        B=[[1]]+[add(old[i] if i<j else [],shift(old[i-1],2*(j-i))) for i in range(1,j+1)]
    for j in range(J+1):P=mul(P,one_minus(2*j+1))
    N=[]
    for i in range(J+1):
        N=add(N,shift(mul(B[i],exact(P,one_minus(2*i+1))),i*(i+2)+1,(-1)**i))
    raw=mul(P,P)
    D=[1]
    for d in range(1,2*J+2,2):
        for _ in range(mult(d,J)):D=mul(D,cyclo(d))
    if D[0]==-1:D=[-x for x in D]
    assert D[0]==1 and abs(D[-1])==1
    A=exact(N,exact(raw,D))
    assert len(A)<len(D) and A[0]==0 and A[1]==1
    return A,D


def pow_x(n,D,m):
    D=trim([x%m for x in D]); a=[1]; x=divrem([0,1],D,m)[1]
    while n:
        if n&1:a=divrem(mul(a,x,m),D,m)[1]
        n//=2
        if n:x=divrem(mul(x,x,m),D,m)[1]
    return a


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-J',type=int,default=10);a=ap.parse_args()
    ncases=checks=0
    for J in range(a.max_J+1):
        A,D=reduced_from_sum(J)
        N=lcm(*range(1,2*J+2,2))
        for p in (3,5,7,11,13):
            assert len(gcd_mod(A,D,p))==1,(J,p,'numerator')
            mu=root_mult(1,J,p)
            for e in range(1,2*J+2,2):
                if e%p:assert root_mult(e,J,p)<=mu
            b=1
            while b<mu:b*=p
            T=N//p**vp(N,p)*b
            for h in (1,2,3):
                m=p**h; target=T*p**(h-1)
                assert pow_x(target,D,m)==[1],(J,p,h,'upper')
                checks+=1
                # For h>1 all prime-to-p factors already forced mod p.
                for r in (list(factors(target)) if h==1 else [p]):
                    assert pow_x(target//r,D,m)!=[1],(J,p,h,r,'lower')
                    checks+=1
                ncases+=1
        print('J',J,'PASS, degree',len(D)-1,flush=True)
    print('PASS:',ncases,'prime-power cases;',checks,'exact polynomial order checks')

if __name__=='__main__':main()
