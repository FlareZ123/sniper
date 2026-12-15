#!/usr/bin/env python3
"""Finite diagnostics: unique-touch decomposition and union-aware expansion.
Exact sign identities; numerical complex bound and elementary parameter checks.
"""
from itertools import product
from collections import defaultdict
import random, math, cmath

def prod(xs):
    z=1
    for x in xs: z*=x
    return z

def main():
    rng=random.Random(1313611)
    for _ in range(500):
        n=rng.randrange(2,7); nt=rng.randrange(1,11)
        z=[]; sets=[]; rates=[]; f=[]
        for t in range(nt):
            v=[]; touch=set()
            for i in range(n):
                if rng.random()<.35:
                    touch.add(i)
                    a,ap,b,bp=[rng.choice([-1,1]) for _ in range(4)]
                    v.append((a*b,a*bp,ap*b,ap*bp))
                else:v.append((1,1,1,1))
            z.append(v);sets.append(frozenset(touch));rates.append(rng.randrange(1,6)/32);f.append(rng.choice([-1,1]))
        h=[[sum(r*f[t]*(z[t][i][v]-1) for t,r in enumerate(rates) if sets[t]=={i}) for v in range(4)] for i in range(n)]
        byset=defaultdict(float)
        for S,r in zip(sets,rates):
            if len(S)>=2:byset[S]+=r
        const=sum(r*s for r,s in zip(rates,f))
        q=.99; G=sum(abs(sum(cmath.exp(1j*x) for x in h_i)/4)<=q for h_i in h)
        avg=0j
        for v in product(range(4),repeat=n):
            orig=sum(r*f[t]*prod(z[t][i][v[i]] for i in range(n)) for t,r in enumerate(rates))
            recon=const+sum(h[i][v[i]] for i in range(n))+sum(r*f[t]*(prod(z[t][i][v[i]] for i in sets[t])-1) for t,r in enumerate(rates) if len(sets[t])>=2)
            assert orig==recon
            avg+=cmath.exp(1j*orig)
        actual=abs(avg/4**n)
        # Group repeated locations with same touched subset; summing the
        # exponential Taylor series for each nonempty selected interaction
        # produces exp(2*rate)-1, and only the UNION spoils contractions.
        ss=list(byset); bound=0.
        for flags in product((0,1),repeat=len(ss)):
            U=set();w=1.
            for i,flag in enumerate(flags):
                if flag:
                    U.update(ss[i]);w*=math.expm1(2*byset[ss[i]])
            bound+=w*q**max(G-len(U),0)
        assert actual<=bound+1e-10
    for _ in range(1000):
        A=1+10**rng.uniform(0,4);g=10**rng.uniform(-5,-.05);q=1-10**rng.uniform(-6,-.05)
        a=g/4;b=a/2;k=b/4
        # All asymptotic exponents divided by theta*m.
        logth=-1.
        while True:
            th=math.exp(logth)
            v1=a*math.log(q)/2+2*A*A*th
            v2=k*(math.log(2*math.e*A*A/k)+logth)
            v3=b*(math.log(math.e*A*k/b)+logth)+k*(math.log(2*math.e/k)-logth)
            if max(v1,v2,v3)<0:break
            logth-=1
        assert logth<0 and max(v1,v2,v3)<0
    print('PASS 500 unique-touch/union expansion models; 1000 parameter choices')
if __name__=='__main__':main()
