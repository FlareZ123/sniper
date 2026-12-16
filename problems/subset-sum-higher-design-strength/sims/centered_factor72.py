#!/usr/bin/env python3
"""Rank-free coupled divisor sieve for the centered scalar (Agent 72).
Given a prime profile, no root can exist at any rank if candidates() is empty.
The optional finite census uses SymPy's exact isprime for p < 2**64.
"""
from math import gcd
from itertools import chain
import argparse
from sympy import divisors, factorint, isprime, primerange


def valuation(n, q):
    assert n > 0 and q > 1
    k = 0
    while n % q == 0:
        k += 1
        n //= q
    return k


def profile(p, d, u):
    assert p > 2 and d > 2 and p != d and 2 <= u <= p-2
    assert u % (d*d) == 0
    g = gcd(u*(u-1), p-1)
    a, c = u*(u-1)//g, (p-1)//g
    assert a % (d*d) == 0 and (d-1)*(d-2) % c == 0
    a0 = a//(d*d)
    e = c*u-a
    assert e % (d*d) == 0 and e > c and gcd(e, c) == 1
    e0 = e//(d*d)
    C = e0*(e-c)
    G, H = gcd(d-2, p-1), gcd(d-1, p-1)
    assert G*H % c == 0 and 0 < a0 < p
    return a0,c,e,e0,C,G,H


def local_d_ranks(p,d,a0,c):
    """Prior A72 mod-d^2 rank mask; used only as a comparison."""
    mod=d*d
    sq={x*x%mod for x in range(mod)}
    beta=a0*pow(c,-1,mod)%mod
    return [R for R in range(1,d*(d-1)+1)
            if (pow(p,2*R,mod)-16*beta*p+8*d*beta*(p+2)*pow(p,R,mod))%mod in sq]


def candidates(p,d,u):
    """All (k0,J) pairs surviving the new rank-independent conditions."""
    a0,c,e,e0,C,G,H=profile(p,d,u)
    N2,N1=C*G*G,C*H*H
    B0=a0*G*H//c
    primes_e0=list(map(int,factorint(e0)))
    result=[]
    dsJ=[int(J) for J in divisors(B0) if (B0//int(J))%2]
    for k0 in map(int,divisors(N2)):
        k1=N2//k0
        if (k0-a0)%2 or (k1-a0-c)%2:continue
        if any(k0%q==k1%q==0 for q in primes_e0):continue
        if pow((2*d*a0)*pow(k0,-1,p)%p,(p-1)//2,p)!=1:continue
        for J in dsJ:
            Jp=B0//J
            if valuation(k0,d)!=valuation(J,d) or valuation(k1,d)!=valuation(Jp,d):continue
            v=c*C*J*J
            if v%(a0*k0):continue
            t0=v//(a0*k0)
            if N1%t0:continue
            t1=N1//t0
            if valuation(t1,2)!=valuation(c,2):continue
            if any(t0%q==t1%q==0 for q in primes_e0):continue
            if H*k1%(c*Jp):continue
            # Redundant character check from the cross identity, useful as a diagnostic.
            assert pow((2*c*d)*pow(t1,-1,p)%p,(p-1)//2,p)==1
            result.append((k0,J))
    return result


def single_character_possible(p,d,u):
    a0,c,e,e0,C,G,H=profile(p,d,u)
    N2=C*G*G
    primes_e0=list(map(int,factorint(e0)))
    for k0 in map(int,divisors(N2)):
        k1=N2//k0
        if (k0-a0)%2 or (k1-a0-c)%2:continue
        if any(k0%q==k1%q==0 for q in primes_e0):continue
        if pow((2*d*a0)*pow(k0,-1,p)%p,(p-1)//2,p)==1:
            return True
    return False


def local_mask(p,d,u,k0,J,q):
    """Return period q-1 booleans for h=R-1, or None if denominators aren't units.
    Exact local search on Q0,Q1 mod q with the full coupled linear equations.
    """
    a0,c,e,e0,C,G,H=profile(p,d,u)
    Jp=a0*G*H//(c*J)
    k1=C*G*G//k0
    if gcd(2*c*p*d*J*Jp*G*H,q)!=1:return None
    ivG=pow(G,-1,q)
    iv0=pow(2*c*p*J,-1,q)
    iv1=pow(c*Jp,-1,q)
    qrs=[(x,pow(x,-1,q)) for x in range(1,q)]
    allowed=[]
    for h in range(q-1):
        m=d*pow(p,h,q)%q
        n=(m-2)*ivG%q
        ok=False
        # Coprime Q0,Q1; when n=0 either Q0=0 or Q1=0, not both.
        pairs=((x,n*inv%q) for x,inv in qrs) if n else ((0,x) for x,_ in qrs)
        if not n:pairs=chain(pairs,((x,0) for x,_ in qrs))
        for x,y in pairs:
            P0=(k0*x+d*a0*G*y)*iv0%q
            P1=(k1*y+d*a0*G*x)*iv1%q
            if H*P0*P1%q!=(m-1)%q:continue
            if not (x or P0) or not(y or P0) or not(x or P1) or not(y or P1):continue
            if not(P0 or P1) and (p-2*u)%q:continue
            ok=True;break
        allowed.append(ok)
    return allowed


def period_survivors(p,d,u,k0,J,M=5040):
    """Optional exact finite h-period intersection; no h cutoff."""
    if M<1:raise ValueError(M)
    mask=(1<<M)-1
    for q in map(int,primerange(3,M+2)):
        if M%(q-1):continue
        allowed=local_mask(p,d,u,k0,J,q)
        if allowed is None:continue
        block=sum(1<<j for j,ok in enumerate(allowed) if ok)
        mask &= block*((1<<M)-1)//((1<<(q-1))-1)
        if not mask:break
    return mask.bit_count()


def census(d_values,zmax,period=0,a0_values=(1,)):
    for d in d_values:
        assert isprime(d)
        stats=dict(profiles=0,old_local_survive=0,single_empty=0,coupled_empty=0,
                   periodic_empty=0,coupled_pairs=0,max_p=0)
        ex_single=ex_coupled=ex_period=None
        for c in map(int,divisors((d-1)*(d-2))):
            for a0 in a0_values:
                if gcd(c,a0)!=1:continue
                for z in range(1,zmax+1):
                    n=a0+c*z*(d*d*z-1)
                    if n%a0:continue
                    p=n//a0;u=d*d*z
                    if p<=100000 or p==d or u>p-2:continue
                    assert p<2**64
                    if not isprime(p):continue
                    aa,cc,*_=profile(p,d,u)
                    assert (aa,cc)==(a0,c)
                    stats['profiles']+=1
                    if not local_d_ranks(p,d,a0,c):continue
                    stats['old_local_survive']+=1
                    stats['max_p']=max(stats['max_p'],p)
                    single=single_character_possible(p,d,u)
                    cs=candidates(p,d,u)
                    if not single:
                        assert not cs
                        stats['single_empty']+=1
                        if ex_single is None:ex_single=(p,d,u,c,a0)
                    if not cs:
                        stats['coupled_empty']+=1
                        if single and ex_coupled is None:ex_coupled=(p,d,u,c,a0)
                    elif period:
                        if not any(period_survivors(p,d,u,k,J,period) for k,J in cs):
                            stats['periodic_empty']+=1
                            if ex_period is None:ex_period=(p,d,u,c,a0)
                    stats['coupled_pairs']+=len(cs)
        print(d,stats,dict(single=ex_single,coupled=ex_coupled,period=ex_period),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--d',type=int,nargs='+',default=[3,5,7,11,13]);ap.add_argument('--zmax',type=int,default=4000);ap.add_argument('--a0',type=int,nargs='+',default=[1]);ap.add_argument('--period',type=int,default=0)
    args=ap.parse_args();census(args.d,args.zmax,args.period,args.a0)
