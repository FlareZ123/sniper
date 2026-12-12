#!/usr/bin/env python3
"""Exact joint-density cycle polytope for bounded subtree cap.
Uses local seam polynomials from subtree_transfer121.py; Karp maximum-cycle
mean plus tight-edge witness, integer arithmetic and exact rational hull.
Optional numerical quadrature is kept separate from exact polytope claims.
"""
from fractions import Fraction as F
from math import lcm
from collections import defaultdict
import argparse
from subtree_transfer121 import shapes,profile,orders,kernel


def graph(Q):
    S=shapes(Q);prof=[profile(w) for w in S];edges=[]
    for i,W in enumerate(S):
        d=prof[i][0]
        for j,V in enumerate(S):
            e=prof[j][0];ex=set()
            for o in orders(d,e):ex.update(kernel(W,V,o,True))
            if ex:
                for x in sorted({min(ex),max(ex)}):
                    edges.append((i,j,e-1,prof[j][-1]+x))
    return S,edges


def max_mean(N,edges,direction):
    scale=lcm(*(x.denominator for x in direction));a,b=(int(x*scale) for x in direction)
    W=[a*x+b*y for i,j,x,y in edges]
    f=[[0]*N]
    for k in range(N):
        g=[None]*N
        for (i,j,*_),w in zip(edges,W):
            v=f[-1][i]+w
            if g[j] is None or v>g[j]:g[j]=v
        assert all(x is not None for x in g)
        f.append(g)
    lam=max(min(F(f[N][v]-f[k][v],N-k) for k in range(N)) for v in range(N))
    # Adjusted integer weights have no positive directed cycles.  A longest
    # path from a super-source of zero edges to each vertex needs <=N-1 edges.
    A=[w*lam.denominator-lam.numerator for w in W]
    h=[0]*N
    for _ in range(N-1):
        g=h.copy()
        for (i,j,*_),w in zip(edges,A):g[j]=max(g[j],h[i]+w)
        if g==h:break
        h=g
    assert all(h[j]>=h[i]+w for (i,j,*_),w in zip(edges,A))
    tight=defaultdict(list)
    for k,((i,j,*_),w) in enumerate(zip(edges,A)):
        if h[j]==h[i]+w:tight[i].append((j,k))
    # DFS finds a directed cycle of tight edges; its mean attains the upper
    # bound certified by the potential inequalities above.
    state=[0]*N;stack=[];pos={};incoming=[]
    def dfs(v):
        state[v]=1;pos[v]=len(stack);stack.append(v)
        for u,k in tight[v]:
            if state[u]==1:return incoming[pos[u]:]+[k]
            if state[u]==0:
                incoming.append(k);z=dfs(u)
                if z:return z
                incoming.pop()
        stack.pop();pos.pop(v);state[v]=2
    cyc=None
    for v in range(N):
        if state[v]==0:
            cyc=dfs(v)
            if cyc:break
    assert cyc
    es=[edges[k] for k in cyc];L=len(es)
    assert all(es[i][1]==es[(i+1)%L][0] for i in range(L))
    point=F(sum(x for i,j,x,y in es),L),F(sum(y for i,j,x,y in es),L)
    assert a*point[0]+b*point[1]==lam
    return point,es,lam/scale


def cross(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])


def hull(P):
    P=sorted(set(P));lo=[];hi=[]
    for x in P:
        while len(lo)>=2 and cross(lo[-2],lo[-1],x)<=0:lo.pop()
        lo.append(x)
    for x in reversed(P):
        while len(hi)>=2 and cross(hi[-2],hi[-1],x)<=0:hi.pop()
        hi.append(x)
    return lo[:-1]+hi[:-1]


def polytope(Q):
    S,E=graph(Q);N=len(S);print('graph',Q,'vertices',N,'extremal edges',len(E),flush=True)
    pts=set();wit={}
    for d in [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1),(1,-1),(-1,1)]:
        p,c,v=max_mean(N,E,tuple(map(F,d)));pts.add(p);wit[p]=c
    while True:
        H=hull(pts);new=set()
        for a,b in zip(H,H[1:]+H[:1]):
            # CCW hull: outward normal points right of directed edge.
            d=(b[1]-a[1],a[0]-b[0]);p,c,v=max_mean(N,E,d)
            assert v>=sum(x*y for x,y in zip(a,d))
            if v>sum(x*y for x,y in zip(a,d)):new.add(p);wit[p]=c
        if not new:break
        pts.update(new)
    for p in H:print('V',str(p[0]),str(p[1]),'cycle',wit[p],flush=True)
    return H

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--Q',type=int,default=1);a=ap.parse_args();polytope(a.Q)
