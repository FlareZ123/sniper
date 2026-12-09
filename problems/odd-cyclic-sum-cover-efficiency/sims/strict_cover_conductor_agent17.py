#!/usr/bin/env python3
"""Finite/symbolic diagnostics for the conductor/square-spectrum theorem."""
from collections import Counter
from math import gcd
import sympy as sp

def valuation(x):
    assert x
    v=0
    while x%3==0:
        x//=3
        v+=1
    return v

def lift3():
    Q=3**7
    counts=Counter()
    for c in range(2,92,3):
        def F(x): return (x*x-c)%Q
        def P(x): return F(F(F(x)))
        for x in range(2,Q,3):
            h=(P(x)-x)%Q
            assert h%9==0
            counts['three_step_mod9']+=1
            if h and valuation(h)<=5:
                h3=(P(P(P(x)))-x)%Q
                assert h3 and valuation(h3)==valuation(h)+1
                counts['three_cycle_lift']+=1
    return counts

def symbolic():
    m,s,e,t,x,c,B=sp.symbols('m s e t x c B')
    N=m*m/2-m+1+e/2-s
    b=8*s-5-4*e
    D1=4*m-7-4*e+8*s
    D2=D1-4
    assert sp.expand(32*N-D1**2+2*(b+2)*D1-b**2)==0
    assert sp.expand(32*N-D2**2+2*(b-2)*D2-b*(b-8))==0
    F=lambda y:y*y-c
    dyn=sp.div(F(F(F(x)))-x,F(x)-x,x)[0]
    T=x+F(x)+F(F(x))
    assert sp.rem(T*T+T+2-c,dyn,x)==0
    L=4*t*t+6*t+9
    assert sp.expand(3*t+9*(t*t+t+2)-t*t-2*L)==0
    assert sp.expand(4*(3*(t*t+t+e+4-2*s)-t)-3*L+10*t+3*(b-2))==0
    assert sp.expand(4*(-3*(B-2))**2+60*(-3*(B-2))+900-36*(B*B-9*B+39))==0
    return 6

def divisors(n): return [d for d in range(1,n+1) if n%d==0]
def rational_slices():
    checked=0
    for q in range(5,65,2):
        if gcd(q,3)!=1: continue
        ds=divisors(q)
        mu={1:1}
        for d in ds[1:]: mu[d]=-sum(mu[e] for e in divisors(d) if e!=d)
        R={d:[sum(f*mu[d//f] for f in divisors(gcd(d,g))) for g in range(q)] for d in ds}
        for v in range(1,15,2):
            a,b=(1+v)//2,(1-v)//2
            k=gcd(q,v)
            if k==q: continue
            for mask in range(1<<(len(ds)-1)):
                vals=[sum((a if mask>>(i-1)&1 else b)*R[d][g] for i,d in enumerate(ds) if i) for g in range(q)]
                residue=(-vals[1])%q
                if any((residue+y)%q for y in vals): continue
                C=[(residue+y)//q for y in vals]
                assert len({C[g] for g in range(q) if g%(q//k)})==1
                checked+=1
    return checked

def concentrated_spike():
    from itertools import product
    checked=solutions=0
    for k in (5,7,11):
        for a in range(5,16):
            for side in product(range(-1,4),repeat=(k-1)//2):
                E=[a-2*sum(side)]+list(side)+list(reversed(side))
                L=-sum(x for x in E if x<0)
                if a<=5*L+4: continue
                checked+=1
                conv=[sum(E[h]*E[(g-h)%k] for h in range(k)) for g in range(k)]
                E2=[E[(g*pow(2,-1,k))%k] for g in range(k)]
                E2[0]+=a*(a-1)
                if conv==E2:
                    assert E==[a]+[0]*(k-1)
                    solutions+=1
    return checked,solutions

if __name__=='__main__':
    print('period-three lift:',dict(lift3()))
    print('symbolic identities:',symbolic())
    print('integral rational spectra:',rational_slices())
    print('signed spikes:',concentrated_spike())
