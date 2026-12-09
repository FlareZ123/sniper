#!/usr/bin/env python3
"""Finite diagnostics for the odd-A-fan residual. NetworkX >=3.2."""
from itertools import product,combinations
from fractions import Fraction
from collections import Counter
from functools import lru_cache
import networkx as nx

@lru_cache(None)
def cover_cost(corners):
    n=len(corners);best=n
    for cut in range(n):
        c=corners[cut:]+corners[:cut]
        dp={(0,False):0}
        for i in range(n):
            for single in (False,True):
                k=dp.get((i,single),n+1)
                if k==n+1:continue
                for sz in (1,2,3):
                    if i+sz>n:continue
                    if sz==2 and not c[i]:continue
                    if sz==3 and c[i:i+2]!=(6,6):continue
                    ns=single or sz==1
                    dp[i+sz,ns]=min(dp.get((i+sz,ns),n+1),k+1)
        best=min(best,dp.get((n,True),n+1),dp.get((n,False),n+1)+1)
    return best

def high_words():
    result={}
    for d in range(6,12):
        words=excess=exceptions=0
        for a in product((0,1),repeat=d):
            opts=[(0,2,6) if a[i]==a[(i+1)%d]==0 else (0,) for i in range(d)]
            if all(a):k=d//2
            else:
                k=run=0;i=a.index(0)
                for v in a[i+1:]+a[:i+1]:
                    if v:run+=1
                    else:k+=run//2;run=0
            r=sum(a[i]==0 and a[i-1]==a[(i+1)%d]==1 for i in range(d))
            for c in product(*opts):
                words+=1
                p=sum(c[i-1]==c[i]==6 for i in range(d))
                if sum(c)+p+2*k+4*r<=12*(d-5):continue
                excess+=1
                if cover_cost(c)>4:
                    assert d==11 and not any(a) and c==(6,)*d,(a,c,k,r)
                    exceptions+=1
        result[d]=(words,excess,exceptions)
    return result

def low_words():
    counts=Counter()
    for a in product((0,1),repeat=5):
        for tri in product((0,1),repeat=5):
            if all(tri):continue
            if any(tri[i] and a[i]==a[(i+1)%5]==0 for i in range(5)):continue
            if any(tri[i-1] and tri[i] and a[i-1]==a[i]==a[(i+1)%5]==1 for i in range(5)):continue
            k=sum(tri[i] and a[i]==a[(i+1)%5]==1 for i in range(5))
            r=sum(a[i]==0 and a[i-1]==a[(i+1)%5]==1 and tri[i-1] and tri[i] for i in range(5))
            m=5-sum(tri)
            cost=Fraction(k+2*r,3*m)
            counts['words']+=1
            for i,t in enumerate(tri):
                if t:continue
                assert cost<=Fraction(2+a[i]+a[(i+1)%5],3),(a,tri,i,cost)
                counts['corners']+=1
    return counts

def c4_free(g):
    return all(len(set(g[u])&set(g[v]))<=1 for u,v in combinations(g,2))

def parameters(g,X):
    X=tuple(X);idx={v:i for i,v in enumerate(X)};N=1<<len(X)
    neighborhoods=[sum(1<<idx[u] for u in set(g[v])|{v} if u in idx) for v in g]
    conf=[sum(1<<idx[u] for u in X if ((set(g[v])|{v})&(set(g[u])|{u}))) for v in X]
    gam=[0]+[len(X)+1]*(N-1);rho=[0]*N
    for x in range(1,N):
        i=(x&-x).bit_length()-1
        gam[x]=1+min(gam[x&~c] for c in neighborhoods if c&(1<<i))
        rho[x]=max(rho[x&~(1<<i)],1+rho[x&~conf[i]])
    return gam[-1],rho[-1]

def surgery_checks():
    count=Counter()
    for g in nx.graph_atlas_g():
        n=len(g)
        if not n or not nx.check_planarity(g)[0]:continue
        for x in range(1,1<<n):
            X={v for v in g if x&(1<<v)}
            h=g.copy();h.remove_edges_from([(u,v) for u,v in g.edges if u not in X and v not in X])
            centers=[v for v in h if v not in X and h.degree(v)==3]
            if not centers or not c4_free(h):continue
            before=parameters(h,X);count['marked_graphs']+=1
            for b in centers:
                s=h.copy();ns=list(s[b]);s.remove_node(b)
                for j,(u,v) in enumerate(combinations(ns,2)):
                    if not s.has_edge(u,v):s.add_edges_from([(u,n+j),(v,n+j)])
                after=parameters(s,X)
                assert nx.check_planarity(s)[0] and c4_free(s)
                assert after[1]==before[1] and after[0]>=before[0],(h.edges(),X,b,before,after)
                count['star_replacements']+=1
    return count

if __name__=='__main__':
    print('high words:',high_words(),flush=True)
    print('low words:',dict(low_words()),flush=True)
    print('surgery:',dict(surgery_checks()),flush=True)
