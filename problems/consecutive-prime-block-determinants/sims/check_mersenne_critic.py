#!/usr/bin/env python3
"""Exact divisor-pair audit and primitive-prime scan, with recursive Lucas proofs.
Requires sympy solely to propose factorizations; every factorization and primality
claim used in the scan is checked by exact integer arithmetic independently.
"""
from functools import lru_cache
from math import gcd, isqrt, prod
from sympy import factorint

@lru_cache(None)
def fact(n):
    f = tuple(sorted((int(p), int(k)) for p,k in factorint(n).items()))
    assert all(p>=2 and k>=1 for p,k in f)
    assert prod(p**k for p,k in f)==n
    for p,k in f:
        prove_prime(p)
    return f

@lru_cache(None)
def prove_prime(p):
    if p == 2:
        return
    assert p>2 and p%2==1
    qs = [q for q,k in fact(p-1)]
    # Full Lucas primality criterion: for every prime q | p-1,
    # a^(p-1)=1 and gcd(a^((p-1)/q)-1,p)=1.
    for q in qs:
        for a in range(2,p):
            if pow(a,p-1,p)==1 and gcd(pow(a,(p-1)//q,p)-1,p)==1:
                break
        else:
            raise AssertionError(('unproved prime',p,q))


def split(a,x,y,t):
    p=gcd(x,a+t); n=gcd(x,a-t)
    m=gcd(y,a+t); q=gcd(y,a-t)
    assert x==n*p and y==m*q and a+t==m*p and a-t==n*q
    assert x+y-2*a==(m-n)*(q-p)
    assert y-x==(m+n)*(q-p)+2*t
    return p,q,m,n


def divisors(f):
    out=[1]
    for p,k in f:
        out=[d*p**j for d in out for j in range(k+1)]
    return out


def exact_order(p,order):
    return pow(2,order,p)==1 and all(pow(2,order//ell,p)!=1 for ell,k in fact(order))


def primitive(a,e,t):
    return [p for p,k in fact(a+t) if exact_order(p,2*e if t==1 else e)]


def main():
    counts=0; raw=[]
    for e in range(1,21):
        a=1<<e; N=a*a-1
        for x in range(1,isqrt(N)+1):
            if N%x: continue
            y=N//x; counts+=1
            z,rem=divmod(x+y-2*a,2)
            assert rem==0 and z>=0
            v=(y-x)//2
            assert v*v==z*z+1+2*a*z
            if z==0:
                assert (x,y)==(a-1,a+1)
                continue
            s,rem=divmod(z,4*e)
            if rem: continue
            # Match A14's convention when signs coincide modulo e.
            if (2*s)%e not in (1%e,(-1)%e): continue
            t=1 if (2*s)%e==1%e else -1
            r,rem=divmod(2*s-t,e)
            assert rem==0 and r>0 and r%2==1
            p,q,m,n=split(a,x,y,t)
            raw.append((e,x,y,t,r,p,q,m-n))
    assert counts==594 and len(raw)==8
    assert all(row[5]==1 for row in raw)
    assert [row[0] for row in raw]==[3,5,7,9,11,13,15,19]
    print('A14 independent literal scan:',counts,'pairs;',len(raw),'raw tuples; all p=1')
    for row in raw: print('e,x,y,t,r,p,q,m-n =',row)

    # Complete exact-prime-factor scan for odd e <= 63. This covers all r,
    # including e divisible by three, and tests both signs. No width premise.
    pair_count=0; primitive_count=0; actual=[]; reconstructed=[]; raw_count=0; exact_gap_count=0; total_divisor_pairs=0; exact_gap_p1=0
    for e in range(1,64,2):
        a=1<<e; h=2*e; N=a*a-1
        fminus=fact(a-1); fplus=fact(a+1)
        minus=primitive(a,e,-1); plus=primitive(a,e,1)
        primitive_count+=len(minus)+len(plus)
        for t,ps,qs in [(1,plus,minus),(-1,minus,plus)]:
            qs=set(qs)
            for p in ps:
                pair_count+=1
                q=p+h
                if q in qs: actual.append((e,t,p,q))
        # Independently enumerate all divisors of the two coprime halves.
        for u in divisors(fminus):
            for w in divisors(fplus):
                x=u*w; y=N//x
                if x>=y: continue
                total_divisor_pairs+=1
                z=(x+y-2*a)//2
                if z<=0 or z%(4*e): continue
                s=z//(4*e)
                for t in (-1,1):
                    if (2*s-t)%e: continue
                    r=(2*s-t)//e
                    if r<=0 or r%2==0: continue
                    raw_count+=1
                    p,q,m,n=split(a,x,y,t)
                    if q-p==h:
                        exact_gap_count+=1
                        assert m-n==h*r+2*t
                        assert (y-x)//2==h*((m+n)//2)+t
                        if p==1: exact_gap_p1+=1
                        if p in primitive(a,e,t) and q in primitive(a,e,-t):
                            reconstructed.append((e,t,p,q))
        # Each prime q=h+1 supplies the explicit p=1 branch.
        q=h+1
        if len(fact(q))==1 and fact(q)[0]==(q,1):
            t=1 if pow(2,e,q)==1 else -1
            assert pow(2,e,q)==t%q
            n=(a-t)//q; m=a+t
            if n>0 and m>n:
                x=n; y=m*q
                assert split(a,x,y,t)==(1,q,m,n)
                assert m-n==h*n+2*t
                assert (x+y-2*a)==h*(h*n+2*t)
    assert sorted(actual)==sorted(reconstructed)==[]
    print('odd e <= 63:',primitive_count,'primitive primes (half-order/sign counted),',pair_count,'direct gap tests;',len(actual),'genuine opposite-sign pairs')
    print('all divisor pairs:',total_divisor_pairs,'raw sign-tagged tuples:',raw_count,'exact reconstructed gaps:',exact_gap_count,'of which p=1:',exact_gap_p1)
    print('recursively certified integers:',prove_prime.cache_info().currsize)

if __name__=='__main__': main()
