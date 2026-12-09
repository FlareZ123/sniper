#!/usr/bin/env python3
"""Exact recurrence regression for p=3,d=4 square-root deficit.
Enumerate rooted unlabeled trees through N and random rooted trees; proof is analytic.
"""
from functools import lru_cache
import random

@lru_cache(None)
def rooted(n):
    if n==1:return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in rooted(s))
    out=[]
    def rec(rem,i,kids):
        if rem==0:out.append(tuple(kids));return
        for j in range(i,len(opts)):
            sz,t=opts[j]
            if sz>rem:break
            rec(rem-sz,j,kids+[t])
    rec(n-1,0,[])
    return tuple(out)

def check(t,D):
    kids=[check(v,D) for v in t];n=1+sum(x[0] for x in kids);k=len(kids)
    assert k<=D
    if not k:c=(1,0,0,0,0)
    else:
        sc=[sum(v[1][r] for v in kids) for r in range(5)]
        z=sc[2]+min(v[1][0]-v[1][2] for v in kids)
        c=(1+sc[1],sc[2],sc[3],min(sc[4],z),z)
    x=[n-4*a for a in c]
    A=x[1]+x[2]-2;E=x[2]+x[3];K=x[2]+x[4];C=x[0]+x[3]+2;J=x[1]+x[3]-2;G=x[0]+x[2]+2;P=x[0]+x[1]+2
    assert A>=0 and E>=K>=0 and C>=0 and J>=0 and G>=0 and P>=0
    assert A==sum(v[2][1] for v in kids)
    assert G==2*k+sum(v[2][4] for v in kids)
    assert P==2*k+sum(v[2][0] for v in kids)
    assert J>=sum(v[2][2] for v in kids)
    if k:
        assert K==max(v[2][3]+sum(w[2][1] for j,w in enumerate(kids) if i!=j) for i,v in enumerate(kids))
        for i,v in enumerate(kids):
            assert C>=2*(k-2)+v[2][6]+sum(w[2][0] for j,w in enumerate(kids) if i!=j)
    assert n<=6*D*K+4,(n,D,c,K)
    return n,c,(A,E,K,C,J,G,P)

def max_children(t):return max([len(t),*(max_children(v) for v in t)])

def random_tree(n,rng):
    child=[[] for _ in range(n)]
    for i in range(1,n):child[rng.randrange(i)].append(i)
    def f(i):return tuple(f(j) for j in child[i])
    return f(0)

if __name__=='__main__':
    total=0
    for n in range(1,13):
        for t in rooted(n):check(t,max(1,max_children(t)))
        total+=len(rooted(n))
    rng=random.Random(510304)
    for _ in range(500):
        t=random_tree(rng.randrange(1,503),rng);check(t,max(1,max_children(t)))
    print('PASS',total,'rooted unlabeled shapes through 12 and 500 random rooted trees; integer identities and N<=6DK+4')
