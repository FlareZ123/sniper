#!/usr/bin/env python3
"""Exact finite checks for the four-point residual phase and interaction moments."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
from random import Random

def mixed_difference():
    checked=0
    pairs=[(0,1),(2,3),(0,2),(1,3)]
    weights=[1,1,-1,-1]
    # The actual sign at one target can be arbitrary; no probabilistic assumption.
    for d in product([-1,1],repeat=4):
        for f in [-1,1]:
            vals=[f*(d[a]*d[b]-1) for a,b in pairs]
            mixed=sum(w*v for w,v in zip(weights,vals))
            e=[int(x==-1) for x in d]
            assert mixed==4*f*sum(w*e[a]*e[b] for w,(a,b) in zip(weights,pairs))
            assert mixed==f*(d[0]-d[3])*(d[1]-d[2])
            assert abs(mixed)<=4*sum(e[a]*e[b] for a,b in pairs)
            checked+=1
    # Finite cumulative marked measures: internal four-point formula.
    for signs in product([-1,1],repeat=6):
        pref=[0]
        for x in signs: pref.append(pref[-1]+x)
        for t in combinations(range(7),4):
            vals=[pref[-1]-2*(pref[t[b]]-pref[t[a]]) for a,b in pairs]
            assert sum(w*v for w,v in zip(weights,vals))==4*(pref[t[2]]-pref[t[1]])
            checked+=1
    return checked

def exact_moments(rng):
    checked=0
    for _ in range(1200):
        n=rng.randrange(1,11)
        ps=[F(rng.randrange(11),10) for _ in range(n)]
        z=F(rng.randrange(11,26),10)
        law=[F(1)]
        for p in ps:
            nxt=[F(0)]*(len(law)+1)
            for k,v in enumerate(law):
                nxt[k]+=v*(1-p); nxt[k+1]+=v*p
            law=nxt
        t=sum(ps)
        prod_bound=F(1)
        for p in ps: prod_bound*=1+(z-1)*p
        exact=sum(k*z**k*v for k,v in enumerate(law) if k>=2)
        factorial=sum(k*(k-1)*z**k*v for k,v in enumerate(law))
        assert exact<=factorial<=z*z*t*t*prod_bound
        # Square moment in the Efron-Stein estimate at z^2.
        w=z*z
        prod_bound=F(1)
        for p in ps: prod_bound*=1+(w-1)*p
        moment=sum((k+1)**2*w**(k+1)*v for k,v in enumerate(law))
        assert moment<=w*(w*w*t*t+3*w*t+1)*prod_bound
        checked+=2
    return checked

def interaction_decomposition(rng):
    checked=0
    # Exact signs and rational weights, arbitrary local six-option functions.
    for _ in range(600):
        n=rng.randrange(1,7); Y=rng.randrange(1,9)
        prob=[F(rng.randrange(1,10),10) for y in range(Y)]
        f=[rng.choice([-1,1]) for y in range(Y)]
        D=[[[rng.choice([-1,1]) if rng.randrange(3)==0 else 1 for a in range(4)]
            for y in range(Y)] for i in range(n)]
        options=list(combinations(range(4),2))
        touches=[tuple(i for i in range(n) if -1 in D[i][y]) for y in range(Y)]
        for _ in range(10):
            X=[rng.choice(options) for i in range(n)]
            zs=[[D[i][y][X[i][0]]*D[i][y][X[i][1]] for y in range(Y)] for i in range(n)]
            phase=F(0); base=sum(w*s for w,s in zip(prob,f)); single=F(0); group={}
            for y in range(Y):
                v=1
                for i in range(n): v*=zs[i][y]
                phase+=prob[y]*f[y]*v
                additive=sum(zs[i][y]-1 for i in range(n))
                single+=prob[y]*f[y]*additive
                T=touches[y]
                term=prob[y]*f[y]*(v-1-additive)
                group[T]=group.get(T,F(0))+term
                assert len(T)>=2 or term==0
            assert phase==base+single+sum(group.values())
            for T,v in group.items():
                assert abs(v)<=4*len(T)*sum(prob[y] for y in range(Y) if touches[y]==T)
            checked+=1
    return checked

if __name__=="__main__":
    rng=Random(135081)
    print("mixed-difference identities:",mixed_difference())
    print("generating-function inequalities:",exact_moments(rng))
    print("interaction decompositions:",interaction_decomposition(rng))
    print("PASS")
