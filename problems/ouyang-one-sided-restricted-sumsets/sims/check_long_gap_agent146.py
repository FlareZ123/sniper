#!/usr/bin/env python3
"""Exact long-gap identity, minimum, adjacency bound, and finite DP replay."""
from itertools import combinations
from math import comb

def literal(B,g):
    B=set(B)
    return sum((b+u in B) or (b+u-g-1 in B)
               for b in B for u in range(1,g+1))

def pair_cost(B,g):
    return (2*sum(y-x<=g for x,y in combinations(B,2))
            -sum(sum(x<b<x+g+1 for b in B)
                 for x in B if x+g+1 in B))

def long_bound(n,d,g,w=None):
    assert 2*g+1>=d
    t=d-g
    s=min(n,2*t)
    if w is not None:
        s=min(s,t+(w+2)//2)
    return n*(n-1)-(n+s%2)*(s//2)

def lower(n,d,g,w):
    if g==0:
        return 0
    j=(d+g+1)//(g+1)
    q,r=divmod(n,j)
    c=2*(j*comb(q,2)+r*q)
    if 2*g+1>=d:
        c=max(c,long_bound(n,d,g,w))
    return c

def p_bound(n,d,m,w):
    budget=n*(2*n-4)
    opts={}
    for g in range(d):
        c=lower(n,d,g,w)
        opts[c]=max(g,opts.get(c,0))
    dp=[-1]*(budget+1)
    dp[0]=0
    for _ in range(m):
        new=[-1]*(budget+1)
        for c,g in opts.items():
            for i in range(budget+1-c):
                if dp[i]>=0:
                    new[i+c]=max(new[i+c],dp[i]+g)
        dp=new
    return m+max(dp)

def check_subsets():
    count=0
    for d in range(1,12):
        for g in range(1,d):
            for n in range(1,d+2):
                best=n*n
                for B in combinations(range(d+1),n):
                    F=literal(B,g)
                    assert F==pair_cost(B,g)
                    w=sum(b+1 in B for b in B)
                    assert F>=lower(n,d,g,w),(B,d,g,F)
                    best=min(best,F)
                    count+=1
                if 2*g+1>=d:
                    assert best==long_bound(n,d,g),(n,d,g,best)
    assert count==73681,count
    print("PASS subset-gap cases",count)

def check_midpoint():
    count=0
    for p in (3,5,7,11):
        u=lambda x:min(x%p,(-x)%p)
        for tm in range(1<<p):
            T=[i for i in range(p) if tm>>i&1]
            for dm in range(1<<(p//2)):
                D={i for i in range(1,p//2+1) if dm>>(i-1)&1}
                for x in range(p):
                    if x in T:
                        continue
                    hits=sum(u(x-t) in D for t in T)
                    merges=sum((a+b-2*x)%p==0 and u(x-a) not in D
                               for a,b in combinations(T,2))
                    loss=hits+merges
                    assert len(D|{u(x-t) for t in T})==len(D)+len(T)-loss
                    assert loss<=len(T)+len(T)//2
                    count+=1
    print("PASS midpoint loss cases",count)

ROWS=[
    (16,56,24,15,256),(16,59,24,9,256),(16,58,24,10,256),
    (16,59,23,9,253),(16,59,19,9,241),(16,62,16,9,256),
    (16,60,17,10,256),(17,59,24,16,254),(17,59,24,9,245),
    (17,59,24,10,248),(17,59,24,11,248),(17,59,24,12,251),
    (18,54,28,17,256),(18,57,28,10,256),
]
if __name__=="__main__":
    check_subsets()
    check_midpoint()
    for n,d,m,w,want in ROWS:
        got=p_bound(n,d,m,w)
        assert got==want,(n,d,m,w,got,want)
        print("PASS n,d,m,w,p:",n,d,m,w,got)
