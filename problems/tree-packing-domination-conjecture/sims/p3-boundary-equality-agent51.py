#!/usr/bin/env python3
"""Regression for p=3 boundary equality and tight side phases, d>=5."""
from functools import lru_cache
import random

@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in shapes(s))
    out=[]
    def rec(rem,i,kids):
        if rem==0:out.append(tuple(kids));return
        for j in range(i,len(opts)):
            sz,t=opts[j]
            if sz>rem:break
            rec(rem-sz,j,kids+[t])
    rec(n-1,0,[])
    return tuple(out)

def phi(m):
    d=len(m)-1
    return max(m[0]+sum(m[d-h+1:])-h-1 for h in range(d+1))

def transition(m):
    d=len(m)-1
    M=phi(m)-m[0]+1
    assert m[2]<=d-2
    t=max(0,max(sum(m[d-j+1:])-j+1 for j in range(1,d)))
    assert m[d]<=t<=sum(m[3:])
    r=list(m);l=t
    for j in range(d,2,-1):
        z=min(l,r[j]);l-=z;r[j]-=z
    a=(t,m[0],m[1],m[2],*r[3:d])
    b=(0,m[0],m[1]+t,m[2],*r[3:d])
    assert sum(a)==sum(b)==d and l==0
    assert phi(a)==max(t-1,-m[0],-1) and phi(b)==max(-m[0],-1)
    return a,b,M-phi(a)

def reachable(d):
    q=[tuple([0]+[sum(abs(i-j)+1==r for j in range(d)) for r in range(1,d+1)]) for i in range(d)]
    seen=set(q);side=set()
    for m in q:
        M=phi(m)-m[0]+1
        assert m[0]<=2 and m[1]<=2 and m[2]<=3 and M<=1
        assert not M or m[0]==m[1]==0
        assert m[0]!=2 or m[1]==m[2]==0
        assert m[0]!=0 or m[2]>=1
        a,b,z=transition(m)
        if phi(b)==0:
            assert b[0]==b[1]==0 and 2<=b[2]<=d-2 and b[3]>=1
            assert all(sum(b[d-h+1:])<=h for h in range(d-1))
            side.add(b)
        for v in (a,b):
            if v not in seen:seen.add(v);q.append(v)
    m=(1,0,0,d-1)+(0,)*(d-3)
    for j in range(d-1):
        a,b,z=transition(m)
        assert phi(b)==-1
        if j==d-2:assert z==1
        else:assert z==0
        m=a
    return side

def cost(t,d):
    kids=[cost(v,d) for v in t];n=1+sum(v[0] for v in kids)
    if not kids:c=(1,)+(0,)*d
    else:
        sc=[sum(v[1][r] for v in kids) for r in range(d+1)]
        z=sc[2]+min(v[1][0]-v[1][2] for v in kids)
        c=(1+sc[1],sc[2],sc[3])+tuple(min(sc[r+1],z) for r in range(3,d))+(z,)
    return n,c

def path(n):
    t=()
    for _ in range(1,n):t=(t,)
    return t

def randtree(n,rng):
    ch=[[] for _ in range(n)]
    for i in range(1,n):ch[rng.randrange(i)].append(i)
    def f(i):return tuple(f(j) for j in ch[i])
    return f(0)

if __name__=='__main__':
    rng=random.Random(510305)
    for d in range(5,13):
        side=reachable(d);count=0
        for t in [*(t for n in range(1,11) for t in shapes(n)),*(randtree(rng.randrange(1,502),rng) for _ in range(250)),path(d)]:
            n,c=cost(t,d);x=[n-d*v for v in c];e=x[2]+x[3]
            assert e>=0 and (e==0)==(t==path(d)),(d,n,c)
            for m in side:
                s=n-sum(a*v for a,v in zip(m,c))
                assert s>=0 and (s==0)==(t==path(d)),(d,n,m,c)
            count+=1
        print(d,len(side),count,'PASS')
