#!/usr/bin/env python3
"""Finite diagnostics for the fixed-q linear residual-star classification."""
from fractions import Fraction
from itertools import combinations, product
from math import comb
from random import Random
from bounded_hub18 import excursions, forced_vec, add
from critical_integer18 import nested_vec, key, normalized


def g(u,s):return s-u*s*(s-1)
def optimum(u):
    z=Fraction(1,2)/u
    s=(z.numerator+z.denominator-1)//z.denominator
    return g(u,s)


def score_checks():
    rng=Random(181226);n=0;eq=0
    for q in range(2,7):
        E=comb(q+1,2);hc=tuple(combinations(range(q),2))
        # Terminal zero is the residual star's center, with an arbitrary mask.
        for trial in range(1800):
            h=tuple(e for e in hc if rng.randrange(3)==0)
            masks=(rng.randrange(1<<q),)+tuple(rng.randrange(1<<q) for _ in range(rng.randrange(7)))
            ex,c,es=excursions(q,h,masks)
            R=sum(a==q for a,b,w,e in ex);P=len(ex)-R
            for u in (Fraction(1,5),Fraction(1,6),Fraction(1,8),Fraction(1,10),Fraction(1,12),Fraction(1,2*q)):
                if u>=Fraction(1,4):continue
                M=optimum(u);score=len(es)-2*u*P-R
                assert score<=max(E,q*M),(q,h,masks,u,score)
                if score==max(E,q*M):
                    eq+=1
                    clique=len(h)==comb(q,2) and sorted(m for m in masks if m)==[(1<<q)-1]
                    independent=not h and masks[0]==0 and all(g(u,sum((m>>i)&1 for m in masks[1:]))==M for i in range(q))
                    assert clique or independent,(q,h,masks,u,score)
                    if E>q*M:assert clique
                    if E<q*M:assert independent
                n+=1
    print('component-score/equality checks:',n,'equality cases:',eq)


def safe_vec(S,t,T):
    """Safe center anchor with t ordinary neighbors, T those in small support."""
    q=len(S);L=2*q+1;y=-1;support=set().union(*S)
    assert T<=support and t>len(T)
    result=[0]*(L+1)
    for z,m in [(z,1) for z in T]+[(-2,t-1-len(T))]:
        for k in range(q+1):
            for I in combinations(range(q),k):
                for E in product(*(combinations(sorted(S[j]),2) for j in I)):
                    add(result,forced_vec(y,z,E,L),m)
    return tuple(result)


def placement_checks():
    rng=Random(1826);checks=0;mix=0;poly=0
    for q in (2,3,4):
        E=comb(q+1,2);N=1000003
        for s in (2,3,4):
            K=N//(2*s);B=K+E
            t=B-q*s
            S=[set(range(s)) for _ in range(q)]
            assert safe_vec(S,t,set(range(s)))==nested_vec(q+1,B,s)
            poly+=1
            for _ in range(6):
                sizes=[s+rng.randrange(2) for _ in range(q)]
                t=B-sum(sizes)
                S=[set(rng.sample(range(s+3),d)) for d in sizes]
                support=set().union(*S)
                T={z for z in support if rng.randrange(2)}
                v=safe_vec(S,t,T)
                ideal=[set(range(d)) for d in sizes]
                w=safe_vec(ideal,t,set().union(*ideal))
                assert key(N,v)>=key(N,w)
                loss=sum(len(Si-T) for Si in S)+sum(min(sizes[i],sizes[j])-len(S[i]&S[j]) for i,j in combinations(range(q),2))
                assert (v==w) == (loss==0)
                checks+=1
            V=[]
            for k in range(q+1):
                sizes=[s+int(j<k) for j in range(q)]
                t=B-sum(sizes);S=[set(range(d)) for d in sizes]
                V.append(safe_vec(S,t,set().union(*S)))
            for k in range(q-1):
                d=tuple(V[k+2][i]-2*V[k+1][i]+V[k][i] for i in range(len(V[k])))
                assert key(N,d)<(0,0)
                mix+=1
    print('placement:',checks,'mixed concavity:',mix,'nested polynomial:',poly)


if __name__=='__main__':score_checks();placement_checks()
