#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the prime-denominator companion.
No external dependencies. The general nonzero-polynomial lemma is analytic.
"""
from fractions import Fraction
from math import comb, prod


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def qpoly(rho):
    q=[1]
    for l in rho: q=mul(q,[comb(l,j) for j in range(1,l+1,2)])
    return q


def parts(n,m=2):
    if n==0: yield ()
    for a in range(m,n+1):
        for tail in parts(n-a,a): yield (a,)+tail


def primes(n):
    sieve=bytearray(b'\1')*(n+1); sieve[:2]=b'\0\0'
    for k in range(2,int(n**0.5)+1):
        if sieve[k]: sieve[k*k:n+1:k]=b'\0'*((n-k*k)//k+1)
    return [k for k in range(2,n+1) if sieve[k]]


def hpoly(rho,d):
    q=qpoly(rho); s=len(q)-1; D=sum(l-1 for l in rho); A=3 if d==3 else 1
    # 2^s H(X,((d-1)X+D+2)/2): each linear factor is multiplied by two.
    out=[0]*(s+1)
    for i,qi in enumerate(q):
        term=[qi*A**i]
        for k in range(i): term=mul(term,[D+2-2*k,d-1])
        for k in range(i+1,s+1): term=mul(term,[2*k-D-2,3-d])
        for k,v in enumerate(term): out[k]+=v
    return out


def evalpoly(f,x):
    v=0
    for a in reversed(f): v=v*x+a
    return v


def moment(rho):
    assert sum(l%2==0 for l in rho)%2==1
    q=qpoly(rho); D=sum(l-1 for l in rho)
    return sum((Fraction(a,D+2-2*j) for j,a in enumerate(q)), Fraction())/2**D


def root_order(q,z):
    # successive formal derivatives (exact); terminate at nonzero constant
    m=0
    while evalpoly(q,z)==0:
        q=[i*q[i] for i in range(1,len(q))]; m+=1
    return m


def run():
    ps=primes(5000); tails=0; polys=0; prime_tests=0; fractions=0; top=0
    for M in range(0,21):
        for rho in parts(M):
            tails+=1; q=qpoly(rho); e=sum(l%2==0 for l in rho); s=len(q)-1
            D=M-len(rho)
            assert D==2*s+e
            assert root_order(q,-1)==sum(l%4==0 for l in rho)
            if e%2:
                I=moment(rho)
                for p in ps:
                    if p>D+2: break
                    if p<=2 or 3*p<=D+2: continue
                    j=(D+2-p)//2
                    if (D+2-p)%2: continue
                    coef=q[j] if j<len(q) else 0
                    # Since 3p>D+2, p is the only possible p-divisible odd denominator.
                    assert (I.denominator%p==0)==(coef%p!=0)
                    if p==D+2:
                        assert coef==prod(rho) and I.denominator%p==0
                        top+=1
                    fractions+=1
            for d in (3,4):
                hp=hpoly(rho,d); assert any(hp); polys+=1
                for b in (max(2,M),max(2,M)+1,37,48,99,100):
                    if (e+(d==4)*b)%2!=1: continue
                    n=D+(d-1)*b+2; mass=M+d*b; A=3 if d==3 else 1
                    for p in ps:
                        if p>n: break
                        if p<=mass//2+2 or p<=3 or p<=b+s: continue
                        j=(n-p)//2
                        if not 0<=j<=b: continue
                        coef=sum(q[i]*comb(b,j-i)*A**(b-j+i) for i in range(min(s,j)+1))
                        assert (coef%p==0)==(evalpoly(hp,b)%p==0)
                        prime_tests+=1
    print('PASS',tails,'fixed tails;',polys,'nonzero integer polynomials;',prime_tests,'prime congruences;',fractions,'direct Fraction denominator checks;',top,'prime top-denominator checks')

if __name__=='__main__': run()
