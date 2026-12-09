#!/usr/bin/env python3
"""Exact witnesses for WOWII 184/185 (Agent20), no dependencies."""
from itertools import combinations
from fractions import Fraction

def construct(sizes):
    r = len(sizes)
    assert r >= 2 and min(sizes) >= 2
    core = list(range(2*r))
    groups = []
    n = 2*r
    for m in sizes:
        groups.append(list(range(n,n+m)))
        n += m
    a = [0]*n
    def edge(u,v):
        a[u] |= 1<<v
        a[v] |= 1<<u
    for part in [core]+groups:
        for u,v in combinations(part,2):
            edge(u,v)
    for i,part in enumerate(groups):
        edge(2*i, part[0])
        for v in part[1:]:
            edge(2*i+1,v)
    return a,core,groups

def vertices(mask):
    while mask:
        x=mask&-mask
        yield x.bit_length()-1
        mask ^= x

def connected(a,S):
    if not S:return False
    seen=todo=S&-S
    while todo:
        u=(todo&-todo).bit_length()-1
        todo ^= 1<<u
        add=a[u]&S&~seen
        seen |= add
        todo |= add
    return seen==S

def dominates(a,S):
    D=S
    for u in vertices(S):D|=a[u]
    return D == (1<<len(a))-1

def is_bipartite(a,S):
    color={}
    for u in vertices(S):
        if u in color:continue
        color[u]=0
        todo=[u]
        while todo:
            x=todo.pop()
            for v in vertices(a[x]&S):
                if v not in color:
                    color[v]=1-color[x]
                    todo.append(v)
                elif color[v]==color[x]:return False
    return True

def mask(xs):return sum(1<<x for x in xs)

def check(sizes,exhaustive_cds=False):
    a,core,groups=construct(sizes)
    n=len(a);r=len(groups);M=sum(sizes)
    D=mask(core)
    assert connected(a,D) and dominates(a,D)
    for i,part in enumerate(groups):
        X=mask([2*i,2*i+1]);C=mask(part)
        assert all((a[v]&~C)&~X==0 for v in part)
        assert all(a[u]&C and a[u]&C!=C for u in (2*i,2*i+1))
    if exhaustive_cds:
        for k in range(1,2*r):
            for X in combinations(range(n),k):
                S=mask(X)
                assert not (dominates(a,S) and connected(a,S))
    gamma=2*r
    for P in [core]+groups:
        for u,v in combinations(P,2):assert a[u]&(1<<v)
    W=mask([0,1]+[v for P in groups for v in P[:2]])
    assert W.bit_count()==2*r+2 and is_bipartite(a,W)
    b=2*r+2;L=n-gamma
    H=[]
    for u in range(n):
        S=a[u]
        for v in vertices(a[u]):S|=a[v]
        H.append(S&~(1<<u))
    deg=[x.bit_count() for x in H]
    assert max(deg)==n-1
    B=[u for u in range(n) if deg[u]<n-1]
    assert set(B)==set(v for P in groups for v in P)
    eF=sum(n-1-d for d in deg)//2
    assert eF==sum(sizes[i]*sizes[j] for i,j in combinations(range(r),2))
    AB=Fraction(1)+Fraction(2*eF,M*(n-1))
    A=Fraction(1)+Fraction(2*eF,n*(n-1))
    gap184=n-1+2*AB-(L+b)
    gap185=n-1+2*A-(L+b)
    print(dict(sizes=sizes,n=n,gamma=gamma,b=b,L=L,eF=eF,AB=str(AB),A=str(A),gap184=str(gap184),gap185=str(gap185)))
    return gap184,gap185

if __name__=='__main__':
    g1,g2=check((5,5,6),True)
    assert g1==Fraction(1,84)
    g1,g2=check((12,12,12),True)
    assert g1>0 and g2==Fraction(1,287)
    for sizes in ((2,2),(2,2,2),(3,3,3),(4,5,6,7),(100,)*10):
        check(sizes)
