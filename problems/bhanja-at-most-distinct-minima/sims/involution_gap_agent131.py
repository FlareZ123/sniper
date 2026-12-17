#!/usr/bin/env python3
"""Finite regressions and explicit spectrum examples for the one-excess theorem.

The classification is analytic; finite samples are not a substitute for it.
"""
from itertools import combinations
from math import comb
from random import Random
from bounded_spectrum_agent131 import Group


def zero_order_certificate(G,S,H):
    # S is H-periodic; its image lies in quotient 2-torsion.
    return all(G.mul[2%G.exp][x] in H for x in S)


def check_profile(G,A,h):
    k=len(A); R=G.restricted(A,h); s=len(R)-k
    if not 0<=s<=1 or any(k<=d<=len(R) for d in G.divisors):
        return None
    S=G.sums(A,G.dilation(A,h-1)); H=G.stabilizer(S); d=len(H)
    t=sum(x==0 for x in G.mul[2%G.exp])
    if s==0:
        H0=G.stabilizer(set(A))
        assert zero_order_certificate(G,A,H0)
        return 0
    if d>1:
        if zero_order_certificate(G,S,H):
            return 1
        # Exceptional h=4, full H fibers over all but one point of K.
        assert h==4 and set(A)==S and all(G.mul[2%G.exp][x]==0 for x in H)
        assert len(R)==k+1
        Aplus=G.sums(A,H)
        z=next(iter(R-set(A)))
        L=Aplus|G.sums({z},H)
        assert len(L)==k+d and all(G.add[x][y] in L for x in L for y in L)
        assert all(G.mul[3%G.exp][x] in H for x in L)
        q=len(L)//d
        while q%3==0: q//=3
        assert q==1
        return 3
    # Trivial first stabilizer: the second dilation is injective on A.
    assert len(G.dilation(A,h-2))==k
    S2=G.sums(G.dilation(A,2),G.dilation(A,h-2)); H2=G.stabilizer(S2)
    if len(H2)>1:
        assert zero_order_certificate(G,S2,H2)
        return 1
    assert len(G.dilation(A,2))<=2 and k<=2*t
    return 2


def finite_regression():
    rng=Random(131121512026)
    profiles=0; counts=[0]*4
    for mods in ((2,2),(4,),(6,),(8,),(2,2,2),(2,4),(2,6),(4,4),(2,3,3),
                 (2,2,3),(10,),(14,),(16,),(18,),(20,),(22,),(24,),
                 (2,2,5),(2,2,2,3),(4,9),(2,5,5),(2,2,3,3),(2,2,7)):
        G=Group(mods)
        for k in range(3,min(G.n,14)+1):
            if k in G.divisors: continue
            n=comb(G.n-1,k-1)
            if G.n<=14:
                sets=((0,*a) for a in combinations(range(1,G.n),k-1))
            else:
                sets=((0,*rng.sample(range(1,G.n),k-1)) for _ in range(min(n,120)))
            for A in sets:
                for h in range(3,min(G.exp+3,15)):
                    profiles+=1
                    cat=check_profile(G,A,h)
                    if cat is not None: counts[cat]+=1
    return profiles,tuple(counts)


def exceptional_examples():
    count=0
    for a,j in ((1,1),(1,2),(1,3),(1,4),(2,1),(2,2),(3,1)):
        G=Group((2,)*a+(3,)*j)
        d=2**a;q=3**j
        A=tuple(t*q+x for t in range(d) for x in range(q-1))
        assert len(G.restricted(A,4))==d*(q-1)+1
        if not any(len(A)<=v<=len(A)+1 for v in G.divisors):
            assert check_profile(G,A,4)==3
        count+=1
    # Infinite spectra with b_5=b_7=0, all other bounds infinite, t=2.
    D=lambda k: k%5!=0 and k%7!=0
    assert all(any(D(k+i) for i in range(3)) for k in range(1,36))
    k=2*(3**4-1)
    assert (k,k+1,k+2)==(160,161,162)
    assert not D(k) and not D(k+1) and D(k+2)
    # If the 3-rank is only one, the exceptional condition cannot fail.
    assert D(2*(3-1))
    # With finite elementary T2=C2 and missing 5, h=4 obstruction at k=4.
    D2=lambda k:k%4!=0 and k%5!=0
    assert not D2(4) and not D2(5) and D2(6)
    return count,k


if __name__=='__main__':
    print('finite profiles and zero, quotient-zero, small, exceptional witnesses:',finite_regression())
    print('explicit exceptional products and equal-spectrum separating k:',exceptional_examples())
