#!/usr/bin/env python3
"""Exact diagnostics for the higher-degree fixed-cycle diagonal prime theorem.

No numerical saddle extrapolation: the analytic nonvanishing is proved in
writing.  Tests cover congruence, denominator height, derivative, and prime
filter on actual rational moments.  Python standard library only.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, isqrt


def mul(a,b,cap=None):
    n=len(a)+len(b)-1
    if cap is not None: n=min(n,cap+1)
    c=[0]*n
    for i,x in enumerate(a):
        for k,y in enumerate(b[:max(0,n-i)]): c[i+k]+=x*y
    return tuple(c)


def parts(M,lo=2):
    if M==0: yield ()
    for x in range(lo,M+1):
        for r in parts(M-x,x): yield (x,)+r


def Q(l): return tuple(comb(l,2*j+1) for j in range((l-1)//2+1))


@lru_cache(None)
def tail_q(rho):
    if not rho: return (1,)
    return mul(tail_q(rho[:-1]),Q(rho[-1]))


def D0(rho): return sum(x-1 for x in rho)


def parity(rho): return sum(x%2==0 for x in rho)%2


@lru_cache(1024)
def generalized(d,a,j):
    """[z^k] (Q_d(z)/d)^(a/(d-1)), k<=j; logarithmic recurrence."""
    alpha=F(a,d-1); P=tuple(F(x,d) for x in Q(d)); v=[F(1)]
    for k in range(1,j+1):
        v.append(sum(P[i]*((alpha+1)*i-k)*v[k-i]
                     for i in range(1,min(k,len(P)-1)+1))/k)
    return tuple(v)


def diag(d,rho,j):
    a=2*j-D0(rho)-2; v=generalized(d,a,j)
    return sum(c*v[j-i] for i,c in enumerate(tail_q(rho)) if i<=j)


def primes(n):
    s=bytearray(b'\x01')*(n+1);s[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if s[p]: s[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(n+1) if s[p]]


def modfrac(x,p): return x.numerator*pow(x.denominator,-1,p)%p


def vden(n,p):
    a=0
    while n%p==0: a+=1;n//=p
    return a


def fpoly(l):
    # f_l(x)=i^{-(l-1)} F_l(i x), scaled by 2^{l-1}.
    a=[0]*l
    for j,c in enumerate(Q(l)): a[l-1-2*j]=(-1)**j*c
    return tuple(a)


def check():
    tails=[rho for M in range(13) for rho in parts(M)]
    ps=primes(1300)
    heights=integers=congruences=valuations=derivative=0
    max_zero=0; zero_examples=[]
    for d in range(5,15):
        D=d-1; Qd=Q(d); K=d*D*D
        # derivative F'_d=d/2 F_{d-1}; scaled real polynomial derivative
        f=fpoly(d); prev=fpoly(d-1)
        assert tuple(i*f[i] for i in range(1,len(f)))==tuple(d*x for x in prev)
        derivative+=1
        for rho in tails:
            if d%2 and not parity(rho): continue
            q=tail_q(rho); E=D0(rho); scale=1
            for j in range(61):
                x=diag(d,rho,j); y=x*scale
                assert y.denominator==1,(d,rho,j,x)
                if 2*j>=E+2:
                    assert abs(y)<=2**E*(K*2**(d+2))**j,(d,rho,j)
                    heights+=1
                if (2*j-E-2)%D==0 and 2*j>=E+2 and (len(Qd)-1)*((2*j-E-2)//D)+len(q)-1<j:
                    assert x==0,(d,rho,j);integers+=1
                elif (2*j-E-2)%D!=0 and x==0:
                    max_zero=max(max_zero,j)
                    if len(zero_examples)<10:zero_examples.append((d,rho,j))
                scale*=K
            coeff=q
            for b in range(1,31):
                coeff=mul(coeff,Qd)
                if (parity(rho)+(d%2==0)*b)%2!=1:continue
                n=E+D*b+2
                # Exact integral on modest sample; no p-adic assumptions.
                I=None
                if b<=5: I=sum((F(c,n-2*j) for j,c in enumerate(coeff)),F(0))/2**(n-2)
                for p in ps:
                    if p>n:break
                    if p<=max(d,n//3) or p==2:continue
                    j=(n-p)//2
                    if j>=len(coeff):direct=0
                    else:direct=coeff[j]%p
                    x=diag(d,rho,j)
                    got=pow(d,b,p)*modfrac(x,p)%p
                    assert got==direct,(d,rho,b,p,j)
                    congruences+=1
                    if I is not None:
                        assert vden(I.denominator,p)==int(got!=0),(d,rho,b,p)
                        valuations+=1
    print('PASS',derivative,'derivative identities;',heights,'height bounds;',integers,'integer-exponent degree zeros;',congruences,'prime diagonal congruences;',valuations,'exact denominator valuations')
    print('Finite nonintegral zero diagnostic (not a theorem): max j',max_zero,'examples',zero_examples)

if __name__=='__main__':check()
