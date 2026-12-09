#!/usr/bin/env python3
"""Exact uniform-ball optimizer for m_N <= w-1, standard library only."""
from itertools import product, permutations
from time import monotonic
import argparse

def diamond_points(w,R):
    if w==0:
        yield ();return
    for a in range(-R,R+1):
        for b in diamond_points(w-1,R-abs(a)):
            yield (a,)+b

def band_missing(pts,N):
    return sum(1<<j for j,x in enumerate(pts) if not 1-N<=x[0]-x[1]<=N)

def constraints(w,N,R,pts):
    starts=range(1-R,R-N+2);mask={};zero=pts.index((0,)*w)
    for i,j in permutations(range(w),2):
      for a,b in product(starts,repeat=2):
        mask[i,j,a,b]=sum(1<<p for p,x in enumerate(pts) if x[i]<a and x[j]>=b+N-1)
    clauses=set()
    for a in product(starts,repeat=w):
        opts=set(mask[i,j,a[i],a[j]] for i,j in permutations(range(w),2))
        if 0 in opts:continue
        opts={s for s in opts if not(s>>zero&1)}
        assert opts
        opts={s for s in opts if not any(t!=s and t&s==t for t in opts)}
        clauses.add(tuple(sorted(opts)))
    clauses=sorted(clauses,key=lambda c:(len(c),sum(s.bit_count() for s in c)))
    reduced=[]
    for C in clauses:
        if any(all(any(t&s==t for t in C) for s in D) for D in reduced):continue
        reduced.append(C)
    return reduced

def optimize(w,N,R,seconds=300):
    pts=list(diamond_points(w,R));cs=constraints(w,N,R,pts)
    incumbent=band_missing(pts,N);best=incumbent.bit_count();nodes=0;seen=set();start=monotonic();complete=True
    assert all(any(s&incumbent==s for s in C) for C in cs)
    lookup={p:i for i,p in enumerate(pts)}
    maps=[[1<<lookup[tuple(sign*p[i] for i in perm)] for p in pts]
          for perm in permutations(range(w)) for sign in (-1,1)]
    def canonical(X):
        ids=[];m=X
        while m:
            low=m&-m;ids.append(low.bit_length()-1);m-=low
        return min(sum(row[j] for j in ids) for row in maps)
    def dfs(X):
        nonlocal incumbent,best,nodes,complete
        nodes+=1
        if nodes%10000==0 and monotonic()-start>seconds:complete=False;return
        n=X.bit_count()
        if n>=best:return
        keyX=canonical(X)
        if keyX in seen:return
        seen.add(keyX)
        picked=None;key=None
        lower=[];forced=0
        for C in cs:
            opts=[s&~X for s in C]
            if 0 in opts:continue
            opts=list({s for s in opts if n+s.bit_count()<best})
            if not opts:return
            opts=[s for s in opts if not any(t!=s and t&s==t for t in opts)]
            common=opts[0]
            for s in opts[1:]:common&=s
            forced|=common
            mn=min(s.bit_count() for s in opts);u=0
            for s in opts:u|=s
            lower.append((mn,u))
            k=(len(opts),-mn,sum(s.bit_count() for s in opts))
            if key is None or k<key:key=k;picked=opts
        if picked is None:
            best=n;incumbent=X;return
        if forced:
            dfs(X|forced);return
        lower.sort(key=lambda t:(-t[0],t[1].bit_count()))
        s=0;u=0
        for m,v in lower:
            if not(u&v):s+=m;u|=v
        if n+s>=best:return
        for s in sorted(picked,key=int.bit_count):
            if not complete:return
            dfs(X|s)
    print('case',w,N,R,'points',len(pts),'clauses',len(cs),'candidate',len(pts)-best,flush=True)
    dfs(0)
    print('complete',complete,'maximum' if complete else 'incumbent',len(pts)-best,'nodes',nodes,'time',monotonic()-start,flush=True)
    return complete,len(pts)-best,nodes

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('N',type=int);p.add_argument('R',type=int);p.add_argument('--seconds',type=int,default=300)
    a=p.parse_args()
    if a.w<2 or a.N<2 or a.R<0:p.error('require w>=2,N>=2,R>=0')
    optimize(a.w,a.N,a.R,a.seconds)
