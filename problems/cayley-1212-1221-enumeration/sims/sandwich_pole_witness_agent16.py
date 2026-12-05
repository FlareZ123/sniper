#!/usr/bin/env python3
"""Explicit sharp pole/primitive witnesses and independent small residual DP."""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache

def q(k):return 0 if k==1 else 1 if k==2 else 3 if k==3 else 3*k-7
def pole(k,m):return 3*k-2+(m-2)*q(k)
def maxlen(k,m):return 3*k-2+(2*m-3)*q(k)

def witness(k,m):
    events=[]
    def span(b,f,l):events.extend([(Q(f),b),(Q(l),b)])
    def markers(b,l,r,count):
        l,r=Q(l),Q(r)
        assert l<r
        for i in range(1,count+1):events.append((l+(r-l)*Q(i,count+1),b))
    if k==1:span(1,0,1)
    elif k==2:
        span(1,0,2);span(2,-1,3);markers(2,0,2,m-1)
    elif k==3:
        span(1,0,4);span(2,3,7);span(3,-1,8)
        markers(2,3,4,m-2);markers(3,0,3,m-1);markers(3,4,7,m-1)
    else:
        span(1,0,4);span(2,3,7);span(3,6,10)
        markers(2,3,4,m-2);markers(3,6,7,m-2)
        fprev,lprev=Q(2),Q(8)
        for b in range(4,k):
            f=1+Q(1,b-2); l=9-Q(1,b-2)
            span(b,f,l);markers(b,f,fprev,m-2);markers(b,lprev,l,m-2);markers(b,4,6,m-1)
            fprev,lprev=f,l
        span(k,-1,11);markers(k,0,fprev,m-1);markers(k,lprev,10,m-1);markers(k,4,6,m-1)
    return tuple(b for _,b in sorted(events))

def direct(word,m,events=True):
    k=max(word); pos=[[] for _ in range(k+1)]
    for i,b in enumerate(word):pos[b].append(i)
    f=[0]+[v[0] for v in pos[1:]];l=[0]+[v[-1] for v in pos[1:]]
    assert all(sum(f[a]<q<l[a] for q in pos[b])<m for b in range(1,k+1) for a in range(1,b))
    if events:assert all(i==f[b] or i==l[b] or any(f[a]<i<l[a] for a in range(1,b)) for i,b in enumerate(word))
    return sum(any(f[b]<=i<l[b] for b in range(1,k+1)) for i in range(len(word)-1))

def primitive(w):
    k=max(w); f=[0]+[w.index(b) for b in range(1,k+1)]; l=[0]+[len(w)-1-w[::-1].index(b) for b in range(1,k+1)]
    z=[]
    for i,b in enumerate(w):
        z.append(b)
        if i+1<len(w):
            c=next((x for x in range(1,k+1) if f[x]<=i<l[x]),None)
            if c is not None and c!=b and c!=w[i+1]:z.append(c)
    return tuple(z)

def endpoints(k):
    def rec(w,c):
        if all(x==2 for x in c):yield w;return
        for i,x in enumerate(c):
            if x==0:
                c[i]=2;yield from rec(w+(i,),c)
                c[i]=1;yield from rec(w+(i,),c);c[i]=0
            elif x==1:
                c[i]=2;yield from rec(w+(i,),c);c[i]=1
    yield from rec((),[0]*k)

def max_dp(w,m):
    k=max(w)+1;f=[w.index(b) for b in range(k)];l=[len(w)-1-w[::-1].index(b) for b in range(k)]
    g=sum(any(f[b]<=i<l[b] for b in range(k)) for i in range(len(w)-1))
    for b in range(k):
        cap=tuple(m-1-int(f[a]<f[b]<l[a])-int(f[b]!=l[b] and f[a]<l[b]<l[a]) for a in range(b))
        if min(cap,default=0)<0:return -1
        active=[tuple(a for a in range(b) if f[a]<=j<l[a]) for j in range(f[b],l[b])]
        active=[a for a in active if a]
        @lru_cache(None)
        def dp(i,c):
            if i==len(active):return 0
            A=active[i]
            return max(t+dp(i+1,tuple(x-t if a in A else x for a,x in enumerate(c))) for t in range(min(c[a] for a in A)+1))
        g+=dp(0,cap)
    return g

if __name__=='__main__':
    n=0;p=0
    for k in range(1,101):
        for m in range(2,11):
            w=witness(k,m);assert direct(w,m)==pole(k,m),(k,m,w);n+=1
            if k>=2:
                z=primitive(w);assert len(z)==maxlen(k,m),(k,m,len(z));assert all(a!=b for a,b in zip(z,z[1:]));direct(z,m,False);p+=1
    for k,m in product(range(1,5),range(2,6)):
        assert max(max_dp(w,m) for w in endpoints(k))==pole(k,m),(k,m)
    print('PASS',n,'pole witnesses;',p,'primitive witnesses; exact residual-vector DP for all endpoint patterns k<=4,m<=5')
