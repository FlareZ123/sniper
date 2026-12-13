#!/usr/bin/env python3
"""Exact diagnostics for conditional CRT selectors and overlapping PLRS families."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd, lcm, prod
from collections import Counter


def selector_checks():
    leaves = (5, 7, 11)
    V = 6 * prod(leaves)
    slopes = {5: 2, 7: 3, 11: 4}
    # All three selected primes interact with the SAME outside coordinates 2,3.
    # Their fractional phases are linear; neighbor-dependent integer shifts
    # change the minimizing residue but leave the conditional mean zero.
    def term(p, t):
        x = t % p
        target = (t % 2 + 2 * (t % 3)) % p
        return F((slopes[p]*x) % p - (p-1)//2, p) + (2 if x == target else -2 if x == (target+1)%p else 0)
    def outside(t):
        return 1-2*(t%2) + (t%3)-1
    table = {p: [term(p,t) for t in range(V)] for p in leaves}
    f = [outside(t)+sum(table[p][t] for p in leaves) for t in range(V)]
    for t in range(V):
        poly = -sum(F(slopes[p]*t-(p-1)//2,p) for p in leaves)
        assert (poly+f[t]).denominator == 1
    assert sum(f)==0
    alphas, weights = {}, {}
    for p in leaves:
        C=V//p
        mins={}
        alpha=F(0)
        w=[0]*V
        for a in range(C):
            args=[a+C*j for j in range(p)]
            assert sum(table[p][t] for t in args)==0
            t0=min(args,key=lambda t:(table[p][t],t%p))
            m=table[p][t0]
            assert -m>=F(1,6)  # s=1, A20 elementary phase bound
            alpha-=m
            w[t0]=p
        alphas[p]=alpha/C
        weights[p]=w
        assert all(w[t]==w[(t+6*p)%V] for t in range(V))
    cases=0
    for k in range(1,len(leaves)+1):
        for S in combinations(leaves,k):
            W=[prod(weights[p][t] for p in S) for t in range(V)]
            assert sum(W)==V
            assert sum(W[t]*f[t] for t in range(V))/V == -sum(alphas[p] for p in S)
            assert sum(W[t]*f[t] for t in range(V))/V<=-F(k,6)
            Q=lcm(*(6*p for p in S))
            assert all(W[t]==W[(t+Q)%V] for t in range(V))
            cases+=1
    print('CRT selector checks:',cases,'period:',V,'mean deficits:',alphas)


def primes(k):
    out=[]
    x=7
    while len(out)<k:
        if all(x%j for j in range(2,int(x**.5)+1)):
            out.append(x)
        x+=2
    return out


def multiply_geom(r,length,step):
    out=[0]*(len(r)+(length-1)*step)
    for i,c in enumerate(r):
        for j in range(length):
            out[i+j*step]+=c
    return out


def family(k):
    ps=primes(k)
    a=1
    while a<max(5,2*ps[-2]): a*=2
    r=[1]*a
    r=multiply_geom(r,2,3)
    r=multiply_geom(r,2,5)
    factors=Counter({2:3,6:1,10:1})
    v=4
    while v<=a:
        factors[v]+=1
        v*=2
    for p,q in zip(ps,ps[1:]):
        r=multiply_geom(r,q,2*p)
        for m in (q,2*q,p*q,2*p*q): factors[m]+=1
    L=len(r)
    assert L==a+8+sum(2*p*(q-1) for p,q in zip(ps,ps[1:]))
    assert L%2==0 and r[0]==r[1]==r[-1]==1 and min(r)>0
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    assert min(c)>=0 and c[0]==1 and c[-1]==2
    assert sum(c[i]*2**(L-i-1) for i in range(L))==2**L
    actual={m:e-(L%m==0) for m,e in factors.items() if e>(L%m==0)}
    assert {m:e for m,e in actual.items() if e>=2}=={2:2}
    V=lcm(*(m//gcd(m,2) for m in actual if m!=2))
    J=prod((p if 2*p in actual else 1) for p in ps[1:])
    local={p:lcm(*(m//gcd(m,2) for m in actual if (m//gcd(m,2))%p==0)) for p in ps if V%p==0}
    for i,p in enumerate(ps):
        if p in local:
            assert prod(ps[max(0,i-1):i+2])%local[p]==0
    # Brown coefficients from the exact root-2 convolution.
    b=[];force=0;first=None
    for n in range(min(500,3*L)):
        if n<L: force+=r[n]-1
        b.append(force-sum(r[j]*b[n-j] for j in range(1,min(n,L-1)+1)))
        if b[-1]<0:
            first=n+1
            break
    # Independent literal recurrence through that same prefix.
    h=[];s=1
    for n in range(len(b)):
        h.append((1 if n<L else 0)+sum(c[j-1]*h[n-j] for j in range(1,min(n,L)+1)))
        assert b[n]==s-h[-1]
        s+=h[-1]
    print('k',k,'L',L,'period',V,'J2 lower bound',J,'max local',max(local.values()),'first negative',first)


if __name__=='__main__':
    selector_checks()
    for k in range(2,10): family(k)
    print('PASS')
