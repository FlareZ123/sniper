#!/usr/bin/env python3
"""Exact standard-library certificate of Agent 42's 32-vertex witness."""
from math import comb

r,L,k0=12,4,7
types=[(1,0,10,40),(3,0,3,10),(7,6,2,8),(8,5,1,2)]
def add_binom(p,shift,power,mult):
    for j in range(power+1): p[shift+j]+=mult*comb(power,j)
def polynomial():
    p=[0]*(r+1)
    add_binom(p,0,r,1)
    add_binom(p,1,k0,L)
    for k,j,a,b in types:
        assert max(0,k+k0-r)<=j<=min(k,k0,r-2) and k<r and 0<=b<=L*a
        add_binom(p,1,k,a)
        add_binom(p,2,j,b)
    return p
def graph():
    n=r+L+sum(a for k,j,a,b in types)
    adj=[0]*n
    def edge(u,v):
        assert u!=v and not (adj[u]>>v&1)
        adj[u]|=1<<v;adj[v]|=1<<u
    for u in range(r):
        for v in range(u):edge(u,v)
    for u in range(r,r+L):
        for v in range(k0):edge(u,v)
    u=r+L
    for k,j,a,b in types:
        for i in range(a):
            for v in list(range(j))+list(range(k0,k0+k-j)):edge(u+i,v)
        for t in range(b):edge(u+t//L,r+t%L)
        u+=a
    return adj
def clique_counts(adj):
    p=[0]*(len(adj)+1)
    def dfs(mask,k):
        p[k]+=1
        while mask:
            z=mask&-mask;mask-=z;u=z.bit_length()-1
            dfs(mask&adj[u],k+1)
    dfs((1<<len(adj))-1,0)
    while p[-1]==0:p.pop()
    return p
p=polynomial()
adj=graph()
assert len(adj)==32 and p==clique_counts(adj)
f=[1,0,3,0,1]
q=[1,32,192,345,327,185,63,12,1]
product=[0]*(len(f)+len(q)-1)
for i,a in enumerate(f):
    for j,b in enumerate(q):product[i+j]+=a*b
assert p==product
print("32-vertex exact graph certificate:",p)
print("quartic quotient:",q)
