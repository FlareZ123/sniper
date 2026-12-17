#!/usr/bin/env python3
"""Finite diagnostics for the row-budget mixed-phase lemma.
Tests algebra and shared-touch expansion; not a formal compactness proof.
"""
from fractions import Fraction as F
from itertools import product
import random, math, cmath


def prod(xs):
    z=1
    for x in xs: z*=x
    return z


def tails(rng):
    cases=0
    for _ in range(1200):
        n=rng.randrange(2,9)
        probs=[F(rng.randrange(1,8)) for _ in range(n)]
        probs=[v/sum(probs) for v in probs]
        eta=F(rng.randrange(1,6),10)
        low=F(0); budget=F(0)
        for _ in range(rng.randrange(1,12)):
            row=[F(rng.randrange(-4,5),4) for _ in range(n)]
            mu=F(rng.randrange(1,100),rng.randrange(1,8))
            avg=sum(p*x for p,x in zip(probs,row))
            b=1 if avg>=0 else -1
            pmin=sum(p*(1-b*x)/2 for p,x in zip(probs,row))
            assert 0<=pmin<=F(1,2)
            avgdiff=sum(probs[a]*probs[c]*abs(row[a]-row[c]) for a,c in product(range(n),repeat=2))
            mixed=avgdiff**2
            assert mixed<=16*pmin*pmin
            budget+=mu*pmin
            if pmin<=eta: low+=mu*mixed
            for k in range(1,n):
                left=sum(probs[:k]); c_I=min(left,1-left)
                t=[-1]*k+[1]*(n-k)
                d=min(sum(p*abs(x-s*y) for p,x,y in zip(probs,row,t)) for s in (-1,1))
                assert 2*pmin+d>=2*c_I
                cases+=1
        assert low<=16*eta*budget
    return cases


def owner_shared(rng):
    cases=0
    for _ in range(400):
        n=rng.randrange(2,7); nt=rng.randrange(2,10)
        rates=[rng.random()/2 for _ in range(nt)]
        z=[]; owners=[]
        for t in range(nt):
            owner=rng.randrange(-1,n); owners.append(owner)
            v=[]
            for i in range(n):
                if i==owner or rng.random()<.30:
                    a,ap,b,bp=[rng.choice([-1,1]) for _ in range(4)]
                    v.append([a*b, a*bp, ap*b, ap*bp])
                else: v.append([1]*4)
            z.append(v)
        f=[rng.choice([-1,1]) for _ in range(nt)]
        touches=[{i for i in range(n) if i==owners[t] or any(v!=1 for v in z[t][i])} for t in range(nt)]
        h=[[sum(r*f[t]*(z[t][i][v]-1) for t,r in enumerate(rates)) for v in range(4)] for i in range(n)]
        provision=[rng.randrange(4) for _ in range(n)]
        signs=(1,-1,-1,1)
        scorechange=0.
        for i in range(n):
            orig=sum(r*f[t]*prod(z[t][j][provision[j]] for j in range(n) if j!=i)*sum(a*b for a,b in zip(signs,z[t][i])) for t,r in enumerate(rates))
            single=sum(a*b for a,b in zip(signs,h[i]))
            scorechange+=abs(orig-single)
        assert scorechange<=8*sum(r*len(t) for r,t in zip(rates,touches) if len(t)>=2)+1e-10
        q=.95
        G=sum(abs(sum(cmath.exp(1j*x) for x in v)/4)<=q for v in h)
        J=sum(r*len(t)*q**(-len(t)) for r,t in zip(rates,touches) if len(t)>=2)
        actual=sum(cmath.exp(1j*sum(r*f[t]*prod(z[t][i][v[i]] for i in range(n)) for t,r in enumerate(rates))) for v in product(range(4),repeat=n))/4**n
        assert abs(actual)<=q**G*math.exp(4*J)+1e-10
        cases+=1
    return cases


if __name__=='__main__':
    rng=random.Random(1313610)
    print('PASS 1200 exact minority-tail cases; threshold comparisons:',tails(rng))
    print('PASS numerical owner/shared interactions:',owner_shared(rng))
