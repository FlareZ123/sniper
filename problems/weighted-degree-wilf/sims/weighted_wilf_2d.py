#!/usr/bin/env python3
"""Exact exhaustive small-case check for S={(x,y): ux+vy in T}."""
from itertools import combinations, product
from math import gcd
import heapq


def semigroup(gens):
    m=min(gens); inf=10**30; dist=[inf]*m; dist[0]=0; q=[(0,0)]
    while q:
        d,r=heapq.heappop(q)
        if d!=dist[r]: continue
        for a in gens:
            nd=d+a; nr=nd%m
            if nd<dist[nr]: dist[nr]=nd; heapq.heappush(q,(nd,nr))
    F=max(dist)-m; c=F+1
    return [n>=dist[n%m] for n in range(c)],c,F


def compute(gens, u, v):
    mem,c,F=semigroup(gens)
    def T(t): return t>=c or mem[t]
    H=[(x,y) for x in range(F//u+1)
       for y in range((F-u*x)//v+1) if not T(u*x+v*y)]
    if not H: return None
    X=max(x for x,y in H)
    top=[-1]*(X+1)
    for x,y in H: top[x]=max(top[x],y)
    for x in range(X-1,-1,-1): top[x]=max(top[x],top[x+1])
    C=[(x,y) for x in range(X+1) for y in range(top[x]+1)]
    g=len(H); n=sum(T(u*x+v*y) for x,y in C); cgn=g+n
    m1=next(m for m in range(1,c//u+2) if m*u>=c or mem[m*u])
    m2=next(m for m in range(1,c//v+2) if m*v>=c or mem[m*v])
    # If x_i>=m_i, minimality forces w.x<c_T+m_i*w_i.
    # If all x_i<m_i, w.x<=sum_i (m_i-1)w_i.
    B=max(c+max(m1*u,m2*v)-1,(m1-1)*u+(m2-1)*v)
    V=[]
    for t in range(1,B+1):
        if T(t):
            for x in range(t//u+1):
                rem=t-u*x
                if rem>=0 and rem%v==0: V.append((x,rem//v))
    V.sort(key=lambda z:(u*z[0]+v*z[1],z))
    M=[]
    for x,y in V:
        if not any(a<=x and b<=y and T(u*(x-a)+v*(y-b)) for a,b in M):
            M.append((x,y))
    e=len(M)
    return e*n-2*cgn


def exhaustive():
    count=0; min_slack=None
    for k in (2,3,4):
        for gens in combinations(range(2,11),k):
            gg=0
            for a in gens: gg=gcd(gg,a)
            if gg!=1: continue
            for u,v in product(range(1,9),repeat=2):
                slack=compute(gens,u,v); count+=1
                if slack is not None and slack<0:
                    raise AssertionError((gens,(u,v),slack))
                if slack is not None:
                    min_slack=slack if min_slack is None else min(min_slack,slack)
    print(f"PASS: {count} presentations; minimum slack {min_slack}")


if __name__ == '__main__':
    exhaustive()
