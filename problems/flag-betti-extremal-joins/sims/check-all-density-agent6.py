#!/usr/bin/env python3
"""Exact rank, join formula and sampling identity regressions; networkx required."""
import networkx as nx
from math import comb
from itertools import combinations

def betti(n, edges):
    E={tuple(sorted(e)):i for i,e in enumerate(edges)}
    A=[set() for _ in range(n)]
    for i,j in E:A[i].add(j);A[j].add(i)
    bas={}
    for (i,j),k in E.items():
        for l in A[i]&A[j]:
            if l<=j:continue
            v=(1<<k)|(1<<E[i,l])|(1<<E[j,l])
            while v:
                p=v.bit_length()-1
                if p in bas:v^=bas[p]
                else:bas[p]=v;break
    left=set(range(n));cc=0
    while left:
        q=[left.pop()];cc+=1
        while q:
            y=A[q.pop()]&left;left-=y;q.extend(y)
    return len(E)-n+cc-len(bas)

def cost(n,p,r):
    return comb(r+1,2)+p*(n-r-1)-comb(p+1,2)

def formula(n,m):
    q=comb(n,2)-m
    return max((p*r for p in range(1,n//2) for r in range(p,n-p-1)
                if cost(n,p,r)<=q),default=0)

def enumeration(n,m):
    ans=0
    for s in range(1,n):
        u=n-s;t=m-s*u
        for x in range(s):
            for y in range(u):
                if x+y<=t<=comb(x+1,2)+comb(y+1,2):
                    ans=max(ans,(s-1-x)*(u-1-y))
    return ans

def sample_checks():
    nchecks=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2:continue
        es=list(g.edges);N=[set(g.neighbors(i)) for i in range(n)]
        b=betti(n,es);cc=nx.number_connected_components(g)
        for k in range(n-1):
            zs=0;ts=0
            for sub in combinations(range(n),k):
                S=set(sub)
                z=sum(i not in S and j not in S and not (N[i]&N[j]&S) for i,j in es)
                inc=sum(i in S or j in S for i,j in es)
                assert b+n-cc<=inc+z
                zs+=z
            for sub in combinations(range(n),k+2):
                S=set(sub)
                ts+=sum(i in S and j in S and not(N[i]&N[j]&S) for i,j in es)
            assert zs==ts
            nchecks+=1
    return nchecks

if __name__=='__main__':
    for n in range(2,25):
        for m in range(n*n//4,comb(n,2)+1):
            a,b=formula(n,m),enumeration(n,m)
            assert a==b,(n,m,a,b)
    ct=0
    for g in nx.graph_atlas_g():
        n=len(g);m=g.number_of_edges()
        if n<2 or m<n*n//4:continue
        b=betti(n,list(g.edges));a=formula(n,m)
        assert b<=a,(g,n,m,b,a)
        ct+=1
    print('all join tuples n<=24 and',ct,'atlas graphs checked')
    print('sample identity and quotient inequality:',sample_checks(),'atlas graph-size pairs')
