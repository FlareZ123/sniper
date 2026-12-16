#!/usr/bin/env python3
"""Exact direct persistence and beta1 checks for corrected equality."""
from itertools import combinations
from random import Random
from math import prod, comb
from importlib.machinery import SourceFileLoader
from pathlib import Path
D=Path(__file__).parent
p=SourceFileLoader('persistent',str(D/'check-persistent-symmetrization-agent25.py')).load_module()
q=SourceFileLoader('total',str(D/'check-total-persistence-agent25.py')).load_module()

def mat(n,order):
    W=[[p.INF]*n for _ in range(n)]
    for t,(a,b) in enumerate(order,1):W[a][b]=W[b][a]=t
    return W

def good(n,order):
    nb=[set() for _ in range(n)];out=[]
    for a,b in order:
        if not nb[a]&nb[b]:out.append((a,b))
        nb[a].add(b);nb[b].add(a)
    return out

def avoid(n,k):
    m=k+1;r=n%m;s=n//m
    sizes=[s+(i<r) for i in range(m)]
    # choose B=first (large) class, A=second, rest D
    groups=[];z=0
    for a in sizes:groups.append(list(range(z,z+a)));z+=a
    B,A,*Ds=groups;x,y,w=B[:3];z=A[0]
    order=[];all_edges=list(combinations(range(n),2))
    for i in range(m):
        for j in range(i+1,m):
            if (i,j)!=(0,1):order += [tuple(sorted((u,v))) for u in groups[i] for v in groups[j]]
    order += [tuple(sorted((u,v))) for u in A for v in B if (u,v)!=(z,w)]
    order += [tuple(sorted((x,y))),tuple(sorted((z,w)))]
    order += [e for e in all_edges if e not in set(order)]
    assert len(order)==len(set(order))==comb(n,2)
    T=comb(n,2)-sum(comb(a,2) for a in sizes)
    K={x,y,z,*[g[0] for g in Ds]};G=set(order[:T]);assert all(e in G for e in combinations(sorted(K),2))
    assert p.bars(mat(n,order),k)==prod(a-1 for a in sizes)
    return len(order)

def main():
    E=[(0,2),(0,3),(0,4),(1,2),(1,3),(2,3),(1,4),(0,1),(2,4),(3,4)]
    assert p.bars(mat(5,E),1)==2
    seq=q.betti(5,E);assert seq==[0,0,0,0,1,0,1,0,0,0]
    print('n=5 counterexample beta1:',seq)
    rng=Random(250025);cases=0;strict=0
    for n in range(4,11):
        for t in range(100):
            order=list(combinations(range(n),2));rng.shuffle(order)
            if t<20 and n>=5:
                # maximal-bar order without the Turan stage
                a=n//2;A=list(range(a));B=list(range(a,n));x,y,w=B[:3];z=A[0]
                first=[(u,v) for u in A for v in B if (u,v)!=(z,w)];rng.shuffle(first)
                order=first+[(x,y),(z,w)]+[e for e in order if e not in set(first+[(x,y),(z,w)])]
            g=good(n,order);s=set(g);bad=[e for e in order if e not in s];sorted_order=g+bad
            assert good(n,sorted_order)==g
            assert p.bars(mat(n,order),1)==len(g)-n+1
            x=sum(q.betti(n,order));y=sum(q.betti(n,sorted_order));assert y>=x
            if t<20 and n>=5:assert len(g)==n*n//4 and y>x;strict+=1
            cases+=1
    higher=0
    for k in range(1,5):
        for n in range(2*k+3,min(15,2*k+9)):avoid(n,k);higher+=1
    print('PASS',cases,'good-edge/sorting checks;',strict,'strict maximal-bar swaps;',higher,'stage-avoiding extremizers')
if __name__=='__main__':main()
