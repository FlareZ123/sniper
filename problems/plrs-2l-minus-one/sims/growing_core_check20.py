#!/usr/bin/env python3
"""Exact diagnostics for the growing shared-core theorem, not an unbounded proof."""
from math import gcd, prod, lcm, isqrt, comb
from fractions import Fraction
from random import Random


def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))


def nextprime(n):
    n += 1
    while not prime(n): n += 1
    return n


def make(k):
    ps=[]; n=6
    while len(ps)<2*k:
        n=nextprime(n); ps.append(n)
    bs=ps[:k]; pp=ps[k:]; q=2**k
    a=nextprime(max(q*max(bs),max(ps),5))
    L=a+8+sum(q*b*(p-1) for b,p in zip(bs,pp))
    assert L%2==1
    orders={2:2,6:1,10:1,a:1}
    for b,p in zip(bs,pp):
        for i in range(k+1):
            for m in [2**i*p,2**i*b*p]:
                assert m not in orders
                orders[m]=1
    actual={m:e-(L%m==0) for m,e in orders.items() if e-(L%m==0)>0}
    assert [(m,e) for m,e in actual.items() if q%m==0]==[(2,2)]
    Q=[3,5,a]+[b*p for b,p in zip(bs,pp)]
    assert all(gcd(v,q)==1 for v in Q) and all(gcd(v,w)==1 for i,v in enumerate(Q) for w in Q[i+1:])
    assert all(q%m==0 or any(q*v%m==0 for v in Q) for m in actual)
    assert all(2**k*b*p in actual for b,p in zip(bs,pp))
    period=lcm(*actual); J=prod(m//2 for m in actual if m!=2 and m%2==0 and prime(m//2))
    assert J>=prod(pp) and period%prod(ps)==0
    first=None
    if k<=4:
        R=[1]*a
        for step,p in [(3,2),(5,2)]+[(q*b,p) for b,p in zip(bs,pp)]:
            v=[0]*(len(R)+(p-1)*step)
            # sliding window sum on each step residue, exact integer coefficients
            for i in range(len(v)):
                v[i]=(v[i-step] if i>=step else 0)+(R[i] if i<len(R) else 0)-(R[i-p*step] if 0<=i-p*step<len(R) else 0)
            R=v
        assert len(R)==L and R[0]==R[1]==R[-1]==1 and min(R)>0
        C=[2*R[i-1]-R[i] for i in range(1,L)]+[2*R[-1]]
        assert C[0]==1 and C[-1]==2 and min(C)>=0
        assert sum(c*2**(L-i-1) for i,c in enumerate(C))==2**L
        b=[]; rhs=0
        for n in range(3*L):
            if n<L: rhs+=R[n]-1
            b.append(rhs-sum(R[j]*b[n-j] for j in range(1,min(n+1,L))))
            if b[-1]<0:
                first=len(b);break
        H=[]; s=0
        for i,v in enumerate(b):
            h=(1 if i<L else 0)+sum(C[j-1]*H[i-j] for j in range(1,min(i,L)+1))
            H.append(h); assert 1+s-h==v; s+=h
    return L,q,max(Q),period,J,first


def test_primary():
    rng=Random(20); checked=0; prime_power_checks=0
    # polynomial with p-primary nonconstant phase, plus independent small-prime phase.
    # Subtract exact minimum after arbitrary integer lifts. No numerical character sums.
    for s,p,a in [(1,5,1),(1,5,3),(2,17,1),(2,17,2),(3,37,1),(3,37,2),(4,67,1),(4,67,2),(5,101,1),(5,101,2)]:
        assert p>4*s*s
        P=p**a; Q=8*P
        for _ in range(4):
            A=[rng.randrange(P) for _ in range(s+1)]
            A[s]=rng.randrange(1,p)+(P//p-1)*p
            B=[rng.randrange(2) for _ in range(s+1)]
            fp=lambda t:sum(c*t**j for j,c in enumerate(A))%P
            deriv=lambda t:sum(j*c*t**(j-1) for j,c in enumerate(A) if j)%p
            fq=lambda t:sum(c*comb(t,j) for j,c in enumerate(B))%2
            vals=[]
            for t in range(Q):
                assert fq(t+8)==fq(t) and fp(t+P)==fp(t)
                vals.append((2*fp(t)+P*fq(t))%(2*P))
            lo=min(vals)
            # g >=0 and min zero, exact mean lower bound 1/16.
            assert 16*sum(v-lo for v in vals)>2*P*Q
            assert all((vals[t]-vals[t%8])%P == 2*(fp(t)-fp(t%8))%P for t in range(Q))
            if a>=2:
                assert sum(deriv(t)==0 for t in range(p))<=s-1
                for t in range(P//p):
                    for j in [0,1,p-1]:
                        assert (fp(t+j*(P//p))-fp(t)-j*(P//p)*deriv(t))%P==0
                        prime_power_checks+=1
            checked+=1
    return checked,prime_power_checks

if __name__=='__main__':
    print('primary phase cases / exact prime-power linearizations',test_primary(),flush=True)
    for k in range(1,11): print('family',k,make(k),flush=True)
