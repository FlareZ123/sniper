#!/usr/bin/env python3
"""Independent exact min-plus Apery calculation for general gluing review."""
from heapq import heappush, heappop
from math import gcd


def apery(G):
    m=min(G)
    d=[None]*m; w=[None]*m
    d[0]=0; w[0]=[]
    heap=[(0,0)]
    while heap:
        a,r=heappop(heap)
        if a!=d[r]: continue
        for g in G:
            b=a+g; s=(r+g)%m
            if d[s] is None or b<d[s]:
                d[s]=b; w[s]=w[r]+[g]; heappush(heap,(b,s))
    assert all(v is not None for v in d)
    # Finite certificate, independent of trusting the search algorithm.
    assert d[0]==0
    for r in range(m):
        assert sum(w[r])==d[r] and d[r]%m==r and all(g in G for g in w[r])
        for g in G:
            assert d[(r+g)%m]<=d[r]+g
    return d,w


def advance(G,a):
    m=min(G)
    return [min(a[(r-g)%m]+g for g in G) for r in range(m)]


def certify(G):
    m=min(G); a,w=apery(G); rows=[a]; H=[]
    while True:
        b=advance(G,a)
        assert all(y>=x and (y-x)%m==0 for x,y in zip(a,b))
        H.append(sum((y-x)//m for x,y in zip(a,b)))
        rows.append(b)
        if all(y==x+m for x,y in zip(a,b)): break
        a=b
        assert len(rows)<1000
    return H,rows,w


A=[40,41,64,67,72,75]
B=[1]
T=sorted([3*g for g in A]+[113])
assert gcd(40,41)==1 and gcd(3,113)==1
assert 113==41+72 and 3==1+1+1
assert all(2*min(G)>g for G in [A,B,T] for g in G)
for G in (A,B,T):
    H,rows,w=certify(G)
    print(G, 'H =',H,'then constant',min(G),'stabilizes at degree',len(H)-1,'max_apery=',max(rows[0]),'last_max=',max(rows[-1]))
    if G==A: assert H==[1,6,18,30,36,38]+[39]*17+[40]
    if G==B: assert H==[1]
    if G==T: assert H==[1,7,24,50,76,94,101,104,103,106,109,112,113]
