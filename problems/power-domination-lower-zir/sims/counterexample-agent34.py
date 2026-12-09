#!/usr/bin/env python3
"""Literal zero-forcing replay for Agent34 Q7.6 counterexample."""
from itertools import combinations
from math import comb

def instance(q):
    n = 22*q
    a = [0]*n
    def edge(u,v):
        assert u != v
        a[u] |= 1<<v
        a[v] |= 1<<u
    for j in range(q):
        b=22*j
        for i in range(4):
            edge(b+i,b+4+i)
            edge(b+4+i,b+8+i)
            edge(b+4+i,b+12+i//2)
            edge(b+8+i,b+14+2*i)
            edge(b+8+i,b+15+2*i)
        edge(b,b+2)
        edge(b+1,b+3)
        if j: edge(b-22+9,b+8)
    S=sum(1<<(22*j+i) for j in range(q) for i in range(4))
    D=sum(1<<(22*j+8+i) for j in range(q) for i in range(4))
    P=sum(1<<(22*j+4+i) for j in range(q) for i in range(4))
    extra=sum(1<<(22*j+4) for j in range(q))
    return a,S,D,P,extra

def closure(a,s):
    while True:
        old=s
        for i,v in enumerate(a):
            if s>>i&1:
                w=v&~s
                if w and not w&(w-1):
                    s |= w
        if s==old: return s

def observe(a,s):
    r=s
    for i,v in enumerate(a):
        if s>>i&1: r|=v
    return r

def irr(a,s):
    return all(not (closure(a,s^(1<<i))>>i&1)
               for i in range(len(a)) if s>>i&1)

def maximal(a,s):
    return irr(a,s) and all(not irr(a,s|(1<<i))
                            for i in range(len(a)) if not s>>i&1)

def pd(a,s):
    return closure(a,observe(a,s))==(1<<len(a))-1

def mask(c):
    return sum(1<<v for v in c)

a,S,D,P,extra=instance(1)
assert closure(a,S)==S|P
assert maximal(a,S)
assert closure(a,observe(a,D))==observe(a,D)
assert pd(a,D|extra)
assert not any(pd(a,mask(c)) for c in combinations(range(22),4))
print("PD four-seed census:",comb(22,4),"tested, zero successes")
counts=[]
for k in range(5):
    count=mx=0
    for c in combinations(range(22),k):
        x=mask(c)
        if irr(a,x):
            count+=1
            if maximal(a,x):mx+=1
    counts.append((count,mx))
assert counts==[(1,0),(22,0),(223,0),(1370,0),(5463,5)]
print("ZIr / maximal ZIr census:",counts)
for q in range(1,9):
    a,S,D,P,extra=instance(q)
    assert closure(a,S)==S|P
    assert maximal(a,S)
    assert not pd(a,D)
    assert pd(a,D|extra)
    assert not any(pd(a,D|(extra^(1<<(22*j+4)))) for j in range(q))
print("Connected family q=1..8: all displayed closure, maximality and PD checks PASS")
