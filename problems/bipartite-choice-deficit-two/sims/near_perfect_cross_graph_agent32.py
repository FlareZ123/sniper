#!/usr/bin/env python3
"""Exact arithmetic for near-perfect surplus and arbitrary cross-graph hit bound.
The mathematical proof is in ../im-results/near-perfect-cross-graph-agent32.md.
Small-graph tests are diagnostic, not used as premises of the theorem.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from random import Random
from math import prod

p0=F(632121,10**6)
d,o,k=F(642,1000),F(6287,10000),F(625,1000)
q=(F(1),F(3,4),F(19,27),F(175,256))

def check_surplus(P,c,e,triangle_free):
    assert d*d*c*c>=P*P
    assert d*e*e>=P
    assert d**(3 if triangle_free else 1)*o**2*e>=P**(5 if triangle_free else 3)
    assert F(631,1000)>=P*c
    assert F(623,1000)>=P*c*c
    assert F(6305,10000)>=P*e*e
    assert F(632,1000)>=P*e
    assert F(634,1000)>=(P*e if triangle_free else P)
    assert F(635,1000)>=P
    if not triangle_free:
        assert F(6322,10000)>=P
        assert F(638,1000)**5*F(631,1000)**3>=P**8
        assert F(638,1000)**25*F(631,1000)**30*F(623,1000)**9>=P**64
        assert F(631,1000)**5*F(623,1000)**3>=(P*c)**8
    thresholds=[]
    for qi in q:
        n=0
        while qi*P**n<p0**n: n+=1
        assert qi*P**n>=p0**n and (n==0 or qi*P**(n-1)<p0**(n-1))
        thresholds.append(n)
    print('surplus',P,'thresholds',thresholds)
    return thresholds

def first_hit(a,b,D):
    pairs=[]
    for i,ai in enumerate(a):
        C=1-prod(1-bj/(1-D[i][j]) if D[i][j]!=1 else 1 if bj==0 else 0 for j,bj in enumerate(b))
        pairs.append((C,ai))
    t=F(0)
    for C,ai in sorted(pairs,reverse=True):
        t+=ai*max(F(0),C-t)
    return t

def hit_bound(a,b,D):
    A=1-prod(1-x for x in a); B=1-prod(1-x for x in b)
    DT=[list(row) for row in zip(*D)] if a else [[] for _ in b]
    pair_sum=sum(ai*bj/(1-D[i][j]+D[i][j]**2) for i,ai in enumerate(a) for j,bj in enumerate(b))
    return min(A,B,first_hit(a,b,D),first_hit(b,a,DT),pair_sum)

def grouped_bound(a,b,D):
    N=len(a)+len(b); seen=set(); factors=[]
    for u in range(N):
        if u in seen: continue
        todo=[u]; seen.add(u); comp=[]
        while todo:
            v=todo.pop(); comp.append(v)
            neigh=([len(a)+j for j in range(len(b)) if D[v][j]] if v<len(a)
                   else [i for i in range(len(a)) if D[i][v-len(a)]])
            for w in neigh:
                if w not in seen: seen.add(w);todo.append(w)
        ii=[i for i in comp if i<len(a)];jj=[j-len(a) for j in comp if j>=len(a)]
        aa=[a[i] for i in ii];bb=[b[j] for j in jj];DD=[[D[i][j] for j in jj] for i in ii]
        P=prod(1-x for x in aa);Q=prod(1-x for x in bb)
        H=hit_bound(aa,bb,DD)
        assert (1-P)*(1-Q)<=H<=min(1-P,1-Q)
        factors.append(P+Q-1+H)
    return 1-prod(1-x for x in a)-prod(1-x for x in b)+prod(factors)

def weight(priv,edge):
    n=len(priv)
    @lru_cache(None)
    def go(mask):
        if not mask:return F(1)
        v=(mask&-mask).bit_length()-1
        S=[i for i in range(n) if (mask>>i)&1]
        ans=priv[v]*go(mask^(1<<v))
        for w in S:
            if w!=v and edge[v][w]:ans+=edge[v][w]*go(mask^(1<<v)^(1<<w))
        for c in S:
            avail=[i for i in S if i!=c and edge[c][i]]
            for k in range(2,len(avail)+1):
                for leaves in combinations(avail,k):
                    if v!=c and v not in leaves:continue
                    cm=(1<<c)|sum(1<<l for l in leaves)
                    ans+=prod(edge[c][l] for l in leaves)*go(mask^cm)
        return ans
    return go((1<<n)-1)

def diagnostic():
    rng=Random(32); tested=0; improvements=0
    for _ in range(500):
        n=rng.randrange(2,8); na=rng.randrange(1,n); nb=rng.randrange(1,n-na+1)
        edge=[[F(0)]*n for _ in range(n)]; priv=[F(1)]*n
        for i,j in combinations(range(n),2):
            if rng.randrange(3)==0:
                v=min(priv[i],priv[j],F(rng.randrange(1,5),10))
                edge[i][j]=edge[j][i]=v;priv[i]-=v;priv[j]-=v
        a=[min(priv[i],F(rng.randrange(1,8),10)) for i in range(na)]
        b=[min(priv[na+j],F(rng.randrange(1,8),10)) for j in range(nb)]
        D=[[edge[i][na+j] for j in range(nb)] for i in range(na)]
        pa=priv.copy();pb=priv.copy();pab=priv.copy()
        for i,x in enumerate(a):pa[i]-=x;pab[i]-=x
        for j,x in enumerate(b):pb[na+j]-=x;pab[na+j]-=x
        w=weight(priv,edge)
        if w==0:continue
        H=(w-weight(pa,edge)-weight(pb,edge)+weight(pab,edge))/w
        local=hit_bound(a,b,D); grouped=grouped_bound(a,b,D)
        assert H<=local and H<=grouped,(H,local,grouped)
        improvements+=grouped<local; tested+=1
    print('diagnostic exact random graphs',tested,'grouping strict improvements',improvements)

if __name__=='__main__':
    assert check_surplus(F(6322,10000),F(992,1000),F(998,1000),False)==[0,2303,2812,3044]
    assert check_surplus(F(635,1000),F(9905,10000),F(995,1000),True)==[0,64,78,84]
    diagnostic()
