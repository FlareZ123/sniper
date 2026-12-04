#!/usr/bin/env python3
"""Finite diagnostics for the clique-spider game bounds, not proof premises."""
from itertools import combinations_with_replacement
from functools import lru_cache
import argparse
import clique_star_q_agent66 as cs

def normalize(S,L):
    S=sorted(x for x in S if x>=2)
    L=sorted(x for x in L if x>=1)
    while True:
        t=sorted([(x,0,i) for i,x in enumerate(S)]+[(x,1,i) for i,x in enumerate(L)])
        if len(t)<2:
            return (),()
        if t[-1][0]==t[-2][0]:
            return tuple(S),tuple(L)
        x,typ,i=t[-1]
        (S,L)[typ][i]=t[-2][0]
        S=sorted(x for x in S if x>=2)
        L=sorted(x for x in L if x>=1)

@lru_cache(None)
def profile(S,L,q):
    if not S and not L:
        return 0
    vals={}
    for typ,vec in enumerate([S,L]):
        for i,x in enumerate(vec):
            if i and x==vec[i-1]:
                continue
            y=list(vec)
            y[i]-=1
            ns,nl=normalize(y,L) if typ==0 else normalize(S,y)
            v=profile(ns,nl,q)
            vals[x]=min(v,vals.get(x,v))
    ans=1+min(vals.values())
    if len(vals)>q:
        ans=min(ans,sorted(vals.values())[q])
    return ans

def rectangle(s,l,N,q):
    m=s+l
    r0=min(q,m-1,N-1)
    D0=r0*(m+N-r0-2)
    if l<2:
        return D0
    r1=min(q,m-1,N)
    return max(D0,r1*(m+N-r1-1)-s)

def rankdim(heights,q):
    d={0:0}
    for x in sorted(heights):
        nd={}
        for r,v in d.items():
            nd[r]=max(nd.get(r,-1),v+r)
            if r<q and x>=r+1:
                nd[r+1]=max(nd.get(r+1,-1),v+x)
        d=nd
    return max(d.values(),default=0)

def mixed_dimension(S,L,q):
    a=sorted(S+L)
    if not a:
        return 0
    d={j:max(0,sum(x>=j for x in a)-1) for j in range(2,max(a)+1)}
    D=rankdim(list(d.values()),q)
    if q==0:
        return D
    for h in sorted(set(L)):
        b=sum(x>=h for x in L)
        if b<2:
            continue
        heights=[v-int(j<=h) for j,v in d.items()]
        assert min(heights,default=0)>=0
        D=max(D,b-1+sum(j<=h for j in d)+rankdim(heights,q-1))
    return D

def profile_checks(max_n,max_m):
    total=0
    for N in range(2,max_n+1):
        for m in range(2,max_m+1):
            for s in range(m+1):
                l=m-s
                for q in range(1,min(m,N)+1):
                    a=profile((N,)*s,(N,)*l,q)
                    b=rectangle(s,l,N,q)
                    assert a==b,(N,s,l,q,a,b)
                    total+=1
    print("UNIFORM PROFILE PASS",total,profile.cache_info(),flush=True)
    total=0
    for q in range(1,5):
        for m in range(2,7):
            for s in range(m+1):
                for S in combinations_with_replacement(range(2,6),s):
                    for L in combinations_with_replacement(range(1,6),m-s):
                        if normalize(S,L)!=(S,L):
                            continue
                        a=profile(S,L,q)
                        b=mixed_dimension(S,L,q)
                        assert a==b,(S,L,q,a,b)
                        total+=1
    print("MIXED DIMENSION PASS",total,flush=True)

def spider(lengths):
    e=[];s=1
    for length in lengths:
        p=0
        for _ in range(length):
            e.append((p,s))
            p=s
            s+=1
    adj=[[] for _ in range(s)]
    for i,j in e:
        adj[i].append(j)
        adj[j].append(i)
    return adj

def graph(n,tree):
    return [sum(1<<(i*n+j) for j in range(n) if j!=c)
            +sum(1<<(v*n+c) for v in tree[i])
            for i in range(len(tree)) for c in range(n)]

def partitions(total,minimum=1):
    if total==0:
        yield ()
    else:
        for i in range(minimum,total+1):
            for tail in partitions(total-i,i):
                yield (i,)+tail

def full_checks(max_vertices):
    runs=states=responses=unproved=0
    original_graph=cs.graph
    try:
        for N in range(2,max_vertices//3+1):
            for total in range(2,max_vertices//N):
                for lengths in partitions(total):
                    k=len(lengths)
                    if k<2:
                        continue
                    s0=sum(x==1 for x in lengths)
                    l0=k-s0
                    s=s0-(l0==0)
                    l=max(0,l0-1)
                    adj=graph(N,spider(lengths))
                    cs.graph=lambda n,k:adj
                    for q in range(min(N,k-2)+2):
                        v,st,re=cs.full_minimax(N,total,q)
                        want=N+rectangle(s,l,N,q)
                        assert v>=want,(N,lengths,q,v,want)
                        exact=(q in (0,1) or l0 in (0,1,2,k)
                               or q>=min(N,k-2))
                        if exact:
                            assert v==want,(N,lengths,q,v,want)
                        else:
                            unproved+=1
                            print("UNPROVED SCOPE TEST",N,lengths,q,v,want,flush=True)
                        runs+=1;states+=st;responses+=re
    finally:
        cs.graph=original_graph
    print("FULL SPIDER PASS",runs,states,responses,
          "instances outside proven exact regimes",unproved,flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-n",type=int,default=8)
    p.add_argument("--max-m",type=int,default=8)
    p.add_argument("--max-vertices",type=int,default=16)
    a=p.parse_args()
    profile_checks(a.max_n,a.max_m)
    full_checks(a.max_vertices)
