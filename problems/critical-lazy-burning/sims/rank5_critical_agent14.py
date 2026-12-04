#!/usr/bin/env python3
"""Exact rank-split diagnostics (all seed masks on small instances)."""
from itertools import combinations
from random import Random
from critical_burning_agent14 import bits,burn,optimum


def split(n,E,e,A):
    B=e^A; pair=3<<n
    return n+2,[f for f in E if f!=e]+[A|pair,B|pair]


def check(n,E,e,A):
    n2,F=split(n,E,e,A)
    k,S=optimum(n,E);l,T=optimum(n2,F)
    assert l==k+1
    U=0;V=0
    for s in S:U|=s
    for t in T:V|=t
    assert V==U|(3<<n)
    # With one separator seed, all original seed families are preserved exactly.
    full=(1<<n)-1;full2=(1<<n2)-1
    for s in range(1<<n):
        x=burn(E,s)==full
        assert (burn(F,s|(1<<n))==full2)==x
        assert (burn(F,s|(2<<n))==full2)==x
    return 2*(1<<n),len(S)+len(T)


def main():
    count=0; checks=0; optima=0
    # Every simple hypergraph on 4 vertices containing the full edge.
    n=4; e=(1<<n)-1
    for mask in range(1<<(e-1)):
        E=[x+1 for x in bits(mask)]+[e]
        for A in (3,5,9):
            c,o=check(n,E,e,A);count+=1;checks+=c;optima+=o
    # Random full-size rank reductions, including singleton/isolated cases.
    rng=Random(1414)
    for n in (5,6,7,8):
        e=(1<<n)-1
        for _ in range(150):
            E=list(set([e]+rng.sample(range(1,e),rng.randrange(0, min(e-1,12)+1))))
            A=sum(1<<v for v in rng.sample(range(n),rng.randrange(2,n-1)))
            c,o=check(n,E,e,A);count+=1;checks+=c;optima+=o
    print('splits',count,'literal seed-family checks',checks,'optimum seed realizations',optima)

if __name__=='__main__':main()
