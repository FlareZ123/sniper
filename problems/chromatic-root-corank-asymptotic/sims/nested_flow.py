#!/usr/bin/env python3
"""Exact scalar flow-norm DP and independent dense-transform reference."""
from fractions import Fraction as Q
from itertools import combinations
from collections import defaultdict
from random import Random
from math import comb

def canonical(p):
    seen={}; return tuple(seen.setdefault(x,len(seen)) for x in p)

def join(p,i,j):
    if p[i]==p[j]: return p
    return canonical(tuple(p[i] if z==p[j] else z for z in p))

def nested_norm(n,edges,R,order=None):
    """edges=(u,v,length); length None means deleted. Return 1+raw norm."""
    edges=[e for e in edges if e[2] is not None]
    if order is not None: edges=[edges[i] for i in order]
    last={}
    for i,(u,v,L) in enumerate(edges):
        assert 0<=u<n and 0<=v<n and L>=1
        last[u]=last[v]=i
    front=[]; dp={((),()):1}; D=1
    N,B=R.numerator,R.denominator
    assert N>B>0
    for i,(u,v,L) in enumerate(edges):
        for w in dict.fromkeys((u,v)):
            if w not in front:
                front.append(w)
                dp={(a+(max(a,default=-1)+1,),b+(max(b,default=-1)+1,)):c for (a,b),c in dp.items()}
        p,q=front.index(u),front.index(v)
        nxt=defaultdict(int); A=N**L; T=B**L; C=(N-B)*B**(L-1); D*=A
        keep=[j for j,w in enumerate(front) if last[w]!=i]
        def add(a,b,c):
            if c:
                x=canonical(tuple(a[j] for j in keep)); y=canonical(tuple(b[j] for j in keep))
                nxt[x,y]+=c
        for (a,b),c in dp.items():
            af=a[p]==a[q]; bf=b[p]==b[q]
            assert not bf or af
            if bf: add(a,b,c*(A+T+C))
            elif af:
                add(a,b,c*(A+T)); add(a,join(b,p,q),-c*T)
            else:
                a1=join(a,p,q)
                add(a,b,c*A); add(a1,b,-c*T); add(a1,join(b,p,q),c*T)
        front=[front[j] for j in keep]
        dp={k:c for k,c in nxt.items() if c}
    assert not front
    return Q(dp.get(((),()),0),D)

def dense_norm(n,edges,R):
    """Independent exact subset Mobius of q^nullity, no frontier logic."""
    edges=[e for e in edges if e[2] is not None]; m=len(edges); size=1<<m
    z=[]; w=[]
    for mask in range(size):
        p=tuple(range(n)); count=0; L=0
        for i,(u,v,l) in enumerate(edges):
            if mask>>i&1:
                count+=p[u]==p[v]; p=join(p,u,v); L+=l
        z.append((1-R)**count);w.append(R**(-L))
    for j in range(m):
        for mask in range(size):
            if mask>>j&1:z[mask]-=z[mask^(1<<j)]
    return sum(abs(c)*x for c,x in zip(z,w))

def selftest():
    rng=Random(20261210); total=0
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            e=[(*uv,1) for i,uv in enumerate(pairs) if mask>>i&1]
            R=Q(81,20); want=dense_norm(n,e,R)
            for _ in range(3):
                rng.shuffle(e); assert nested_norm(n,e,R)==want;total+=1
    for j in range(200):
        n=rng.randrange(1,7);m=rng.randrange(0,11)
        e=[(rng.randrange(n),rng.randrange(n),rng.choice((1,2,3,4,None))) for _ in range(m)]
        R=rng.choice((Q(81,20),Q(373,100),Q(7,3),Q(2,1)))
        assert nested_norm(n,e,R)==dense_norm(n,e,R);total+=1
    print('independent exact equalities',total)

if __name__=='__main__':selftest()
