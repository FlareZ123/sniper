#!/usr/bin/env python3
"""Exact diagnostics for the uniform alternating-chord entropy gap."""
from fractions import Fraction as Q
from itertools import combinations
from random import Random


def check_constants():
    D = 999
    delta, gamma, eta = Q(1,2000), Q(3,500), Q(1,10**15)
    E = Q(7,10**8)
    # Prove eta/delta^2 + 2sqrt(eta) < E by squaring positive sides.
    slack = E - eta/delta**2
    assert slack > 0 and slack**2 > 4*eta
    K = 1/((Q(1,2)-delta)*D)
    C = (2+3/gamma)*(Q(1,2)-delta)/(gamma-2*delta)
    assert C == Q(250749,5) < 50200
    small = K*(2*(delta+gamma)*D+1)
    lam = K*(D+1)-2
    assert small == Q(27974,998001) < Q(281,10000)
    assert lam == Q(3998,998001) < Q(41,10000)
    omega = small + (C+1)*E
    assert omega < Q(32,1000)
    theta = 3*(omega+lam+E)
    assert theta < Q(109,1000)
    mink = (1-omega-E)/K
    ratio = (1+lam+omega+E)/(1-omega-E)
    assert mink > 480 and ratio < Q(108,100)
    assert 1-Q(109,1000) > Q(3,4)+Q(1,4*480**2)+Q(109,1000)*Q(108,100)
    print('PASS rational constants')


def check_chains():
    for k in range(1,201):
        seen=set(); lengths=[]
        for r in range(k):
            c=k-1-r
            chain=[(r,j) for j in range(c+1)]+[(i,c) for i in range(r+1,k)]
            assert all(x<=a and y<=b and (x,y)!=(a,b)
                       for (x,y),(a,b) in zip(chain,chain[1:]))
            assert not seen.intersection(chain)
            seen.update(chain);lengths.append(len(chain))
        assert len(seen)==k*k
        assert lengths==list(range(2*k-1,0,-2))
        assert sum(min(k,n) for n in lengths)==(3*k*k+1)//4
    print('PASS 200 symmetric chain decompositions')


def check_ranks():
    count=0
    for t in range(3,9):
        for tail in combinations(range(1,12),t-1):
            p=(0,)+tail;P=set(p)
            for i,a in enumerate(p):
                for j,b in enumerate(p[i+1:],i+1):
                    overlap=sum(x+b-a in P for x in p)
                    assert j-i<=t-overlap
            count+=1
    assert count==1804
    print('PASS 1804 rank-gap palette checks')


def check_triples():
    rng=Random(1956)
    for _ in range(1200):
        P=set(rng.sample(range(-30,31),rng.randrange(4,22)))
        U=set(rng.sample(sorted(P),rng.randrange(1,len(P))))
        V=P-U;k=len(U)
        X=sum(a+b-c in V for a in U for b in U for c in V)
        Y=sum(a+b-c in U for a in V for b in V for c in U)
        assert X==Y
        for v in V:
            assert sum(a+b-v in U for a in U for b in U)<=(3*k*k+1)//4
    print('PASS 1200 triple-split and chain-bound checks')


if __name__=='__main__':
    check_constants();check_chains();check_ranks();check_triples()
