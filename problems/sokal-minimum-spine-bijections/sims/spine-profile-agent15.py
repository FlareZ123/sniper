#!/usr/bin/env python3
"""Independent Prüfer enumeration and exact rational formal inverse check."""
from collections import Counter
from heapq import heapify, heappop, heappush
from itertools import product
from math import factorial, prod
from fractions import Fraction as Q
import sys


def profiles(n):
    if n == 0:
        return Counter({(0, (), ()): 1})
    result=Counter()
    for code in product(range(n+1), repeat=n-1):
        deg=[1]*(n+1)
        for a in code: deg[a]+=1
        leaf=[a for a in range(n+1) if deg[a]==1]
        heapify(leaf)
        adj=[[] for _ in range(n+1)]
        for a in code:
            b=heappop(leaf); adj[a].append(b); adj[b].append(a)
            deg[a]-=1
            if deg[a]==1: heappush(leaf,a)
        a,b=leaf; adj[a].append(b); adj[b].append(a)
        parent=[-1]*(n+1); order=[0]
        for u in order:
            for w in adj[u]:
                if w!=parent[u]: parent[w]=u; order.append(w)
        mu=list(range(n+1))
        for w in reversed(order[1:]): mu[parent[w]]=min(mu[parent[w]],mu[w])
        p=[0]*n; h=[0]*n
        for w in range(1,n+1):
            u=parent[w]
            if u==0: continue
            if u<mu[w]: p[u-1]+=1
            else: h[mu[w]-1]+=1
        result[len(adj[0]),tuple(p),tuple(h)]+=1
    return result


def expected(n):
    out=Counter()
    def go(v,L,k,p,h,W):
        if v==n:
            if L==0:
                den=factorial(k)*prod(factorial(i) for i in p)
                assert W%den==0
                out[k,p,h]=W//den
            return
        if L<=0: return
        for d in range(n-v+1-L):
            for a in range(d+1): go(v+1,L-1+d,k,p+(a,),h+(d-a,),W*L)
    for k in range(1,n+1): go(0,k,k,(),(),1)
    if n==0: out[0,(),()]=1
    return out


def mul(a,b,N):
    c=[Q(0)]*(N+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i+1]): c[i+j]+=x*y
    return c


def check_inverse(N):
    phi=[Q(2)]+[Q((-1)**i*(i+2),i+1) for i in range(1,N+1)]
    xi=[Q(3)]+[Q(i*i+1,2*i+1) for i in range(1,N+1)]
    psi=mul(phi,xi,N)
    R=[Q(0)]*(N+1)
    for n in range(1,N+1):
        power=[Q(1)]+[Q(0)]*N; a=Q(0)
        for m in range(n):
            a+=psi[m]*power[n-1]
            power=mul(power,R,N)
        R[n]=a/n
    inv=[1/psi[0]]+[Q(0)]*N
    for n in range(1,N+1): inv[n]=-sum(psi[j]*inv[n-j] for j in range(1,n+1))/psi[0]
    composed=[Q(0)]*(N+1); power=[Q(1)]+[Q(0)]*N
    for m in range(N):
        power=mul(power,R,N)
        for n in range(N+1): composed[n]+=inv[m]*power[n]/(m+1)
    assert composed==[Q(0),Q(1)]+[Q(0)]*(N-1),composed

if __name__=='__main__':
    for n in range((int(sys.argv[1]) if len(sys.argv)>1 else 7)+1):
        a,b=profiles(n),expected(n)
        assert a==b,(n,a-b,b-a)
        print(n,sum(a.values()),len(a),'PASS',flush=True)
    check_inverse(12)
    print('arbitrary rational split weights, inverse through degree 12: PASS')
