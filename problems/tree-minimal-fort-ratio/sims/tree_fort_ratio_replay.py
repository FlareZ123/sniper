#!/usr/bin/env python3
"""Finite diagnostics for the rooted recurrence, not a proof of the asymptotic theorem."""
from fractions import Fraction as Q
from itertools import combinations
from math import prod
import networkx as nx

LO, HI = Q(13247, 10000), Q(13248, 10000)
BETA, XMAX, U = Q(999, 1000), Q(984, 1000), Q(991, 1000)

def constants():
    f = lambda p: p**3-p-1
    assert f(LO)<0<f(HI)
    rlo, rhi = HI**-2, LO**-2
    assert rhi<Q(57,100)
    assert 1-rlo<Q(431,1000)
    assert LO**-1<Q(755,1000)
    assert LO*BETA>Q(5,4) and HI*BETA<Q(4,3)
    assert 4/(LO**5*BETA**3)<XMAX
    assert XMAX+(1-XMAX)/LO<Q(997,1000)<BETA
    assert XMAX+(1-U)/LO<U
    assert 2*rhi/(2-rhi)<Q(4,5)<(BETA-U)*BETA/(1-U)
    assert Q(3,2)*rhi<BETA
    assert (1-rlo)**2+rhi**2+rhi/LO<BETA
    assert 1-rlo+rhi**3<BETA**2
    assert (1-rlo)**2+rhi**3+2*rhi**2/LO<BETA**2
    assert 1-rlo+(rhi+3/LO)*(rhi/BETA)**3<1
    assert Q(4,3)*rhi/BETA<1
    assert LO*BETA>1

def states(T, v, parent=None):
    child=[states(T,u,v) for u in T[v] if u!=parent]
    if not child:
        return 1,1,0,0,1,0
    B=prod(t[2] for t in child)
    A=B+sum(t[1]*prod(s[2] for j,s in enumerate(child) if j!=i)
            for i,t in enumerate(child))
    C=sum(t[0] for t in child)
    D=sum(t[3] for t in child)+sum(a[0]*b[0] for a,b in combinations(child,2))
    n=1+sum(t[4] for t in child)
    e=len(child)-1+sum(t[5] for t in child)
    # Rational outward bounds avoid a spurious failure at exact PF equality.
    w=HI**n*BETA**e
    assert A>=B>=0 and A<=w/LO and C<=XMAX*w
    assert A/HI+B/HI**2+C<=w
    return A,B,C,D,n,e

def minimal_forts(T):
    nodes=list(T); n=len(nodes); pos={v:i for i,v in enumerate(nodes)}
    N=[sum(1<<pos[u] for u in T[v]) for v in nodes]
    mins=[]
    for mask in sorted(range(1,1<<n),key=int.bit_count):
        if any((m&mask)==m for m in mins):
            continue
        if all((mask>>i)&1 or (N[i]&mask).bit_count()!=1 for i in range(n)):
            mins.append(mask)
    return len(mins)

def main():
    constants()
    count=roots=masks=literal_count=0
    for n in range(1,15):
        best=0
        for T in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            vals=[]
            for v in T:
                A,B,C,D,n0,e=states(T,v)
                assert n0==n
                vals.append(A+D); roots+=1
            assert len(set(vals))==1
            if n<=11:
                assert vals[0]==minimal_forts(T)
                literal_count+=1;masks+=(1<<n)-1
            count+=1;best=max(best,vals[0])
        print(n,best,flush=True)
    print('PASS constants, trees',count,'rootings',roots,'literal trees',literal_count,'candidate masks',masks)

if __name__=='__main__':
    main()
