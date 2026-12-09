#!/usr/bin/env python3
"""Exact diagnostics for CRT residuals and numerical-semigroup conductor bounds."""
from fractions import Fraction
from math import gcd, lcm, isqrt
from itertools import combinations
import random


def primes(n):
    isprime = bytearray(b'\x01')*(n+1)
    isprime[:2] = b'\x00\x00'
    for p in range(2, isqrt(n)+1):
        if isprime[p]:
            isprime[p*p:n+1:p] = b'\x00'*(((n-p*p)//p)+1)
    return [p for p in range(2,n+1) if isprime[p]]


def crt_residual(Q, P):
    """Return exact multiset dictionary for 1-1/(D*prod(P))."""
    from math import prod
    assert Q and P and len(set(P)) == len(P)
    D, u = prod(Q), len(Q)
    L = prod(P)
    assert all(gcd(q,r)==1 for q,r in combinations(Q,2))
    assert all(gcd(p,D)==1 for p in P)
    assert u*sum(Fraction(1,p) for p in P)+Fraction(len(P),D) <= 1
    H = [u*D+((-pow(L//p,-1,p)-u*D)%p) for p in P]
    Z, rem = divmod(D*L-1-sum(h*(L//p) for h,p in zip(H,P)),L)
    assert rem == 0 and Z >= 0
    H[0] += P[0]*Z
    mult = {}
    def add(x,c):
        if c:
            mult[x] = mult.get(x,0)+c
    for p,h in zip(P,H):
        cs = [(h*pow(D//q,-1,q))%q for q in Q]
        a, rem = divmod(h-sum(c*(D//q) for c,q in zip(cs,Q)),D)
        assert rem == 0 and a >= 0
        add(p,a)
        for q,c in zip(Q,cs): add(p*q,c)
    assert 1-sum(Fraction(c,x) for x,c in mult.items()) == Fraction(1,D*L)
    assert sum(mult.values()) < max(p*q for p in P for q in Q)
    return D*L,mult


def conductor_bound(b, generators, R):
    A = {0} | {h%b for h in generators if 1 <= h <= R}
    assert gcd(b,*A)==1
    n = (2*b+len(A)-1)//len(A)
    vals={0:0}
    representatives={r:min((h for h in generators if h%b==r),default=0) for r in A}
    representatives[0]=0
    for _ in range(n):
        new={}
        for r,v in vals.items():
            for s,h in representatives.items():
                k=(r+s)%b
                new[k]=min(new.get(k,10**20),v+h)
        vals=new
    assert len(vals)==b and max(vals.values())<=n*R


def main():
    rng=random.Random(343209)
    pc=0
    for R in [1000,3000,10000,30000,100000,300000]:
        import math
        m=math.ceil(4*math.log(R)); P0=R//m
        pool=[p for p in primes(P0) if P0/2<p<=P0 and p>m]
        for excluded in [None,2,3,5,7,11,13,17,19,23,29,31]:
            Q=[]
            for p in primes(m):
                if p==excluded: continue
                q=p
                while q*p<=m: q*=p
                Q.append(q)
            Ps=[p for p in pool if p!=excluded]
            # Select at most 12 primes so exact diagnostic is inexpensive.
            Ps=Ps[:12]
            if not Ps or not Q: continue
            u=len(Q); from math import prod
            if u*sum(Fraction(1,p) for p in Ps)+Fraction(len(Ps),prod(Q))>1: continue
            inv, mult=crt_residual(Q,Ps)
            assert all(x<=R for x in mult)
            assert excluded is None or all(x%excluded for x in mult)
            pc+=1
    nc=0
    for b in range(2,100):
        for _ in range(30):
            R=rng.randrange(b,4*b+1)
            hs={b,*rng.sample(range(1,R+1),rng.randrange(1,min(R,20)+1))}
            if gcd(*hs)!=1: continue
            conductor_bound(b,hs,R);nc+=1
    print(f'PASS {pc} grouped CRT/excluded-prime exact identities, {nc} seeded cyclic conductor cases')

if __name__=='__main__': main()
