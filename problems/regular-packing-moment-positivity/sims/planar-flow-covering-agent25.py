#!/usr/bin/env python3
"""Exact terminal-profile covering replay; NetworkX integral max flow."""
from collections import defaultdict
from itertools import product
from math import comb
import random
import networkx as nx

def step(D,h,v):
    d=len(v);c=tuple(v[i]+1+h[i+1] for i in range(d));E=defaultdict(int)
    for a,w in D.items():
        weights=[[comb(l+h[i],h[i])*comb(a[i]-l+v[i],v[i]) for l in range(a[i]+1)] for i in range(d)]
        for l in product(*(range(x+1) for x in a)):
            b=tuple(c[i]+a[i]-l[i]+(l[i+1] if i+1<d else 0) for i in range(d))
            q=w
            for i in range(d):q*=weights[i][l[i]]
            E[b]+=q
    return E

def laws(a,h,v,N):
    D={a:1};yield D
    for _ in range(N):
        D=step(D,h,v);yield D

def covers(D,E,allow_zero=True):
    """Integer transport with capacities clearing both denominators."""
    d,e=sum(D.values()),sum(E.values());G=nx.DiGraph()
    for a,w in D.items():
        G.add_edge('s',(0,a),capacity=w*e)
        targets=[tuple(x+(i==j) for j,x in enumerate(a)) for i in range(len(a))]
        if allow_zero:targets.append(a)
        for b in targets:
            if b in E:G.add_edge((0,a),(1,b),capacity=d*e)
    for b,w in E.items():G.add_edge((1,b),'t',capacity=w*d)
    return nx.maximum_flow_value(G,'s','t')==d*e

def replay():
    rng=random.Random(25);checks=ratios=0
    for d,repeat,N in [(1,32,5),(2,60,4),(3,24,3),(4,10,2)]:
        for _ in range(repeat):
            h=tuple(rng.randrange(3) for _ in range(d+1))
            v=tuple(rng.randrange(3) for _ in range(d))
            a=tuple(rng.randrange(3) for _ in range(d))
            L=list(laws(a,h,v,N))
            for i in range(d):
                b=tuple(x+(i==j) for j,x in enumerate(a))
                for n,E in enumerate(laws(b,h,v,N)):
                    assert covers(L[n],E),(d,h,v,a,i,n)
                    checks+=1
            c=tuple(v[i]+1+h[i+1] for i in range(d))
            M=[sum(P.values()) for P in laws(c,h,v,N)]
            for i in range(1,len(M)-1):
                assert M[i-1]*M[i+1]>M[i]**2,(d,h,v,i)
                ratios+=1
    print('PASS terminal cover checks:',checks,'strict log-convex checks:',ratios)

if __name__=='__main__':replay()
