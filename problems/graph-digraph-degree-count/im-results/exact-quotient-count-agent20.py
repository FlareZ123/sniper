#!/usr/bin/env python3
"""Exact labeled graph/digraph counts with quotient DP. Standard library only."""
from functools import lru_cache
from itertools import groupby, combinations_with_replacement
from math import comb
from fractions import Fraction
import sys,time

def choices(groups,total):
    if total<0 or total>sum(g[2] for g in groups) or total<sum(g[3] for g in groups): return
    if not groups:
        if not total: yield (),1
        return
    _,m,upper,lower=groups[0]
    for k in range(max(lower,total-sum(g[2] for g in groups[1:])),min(upper,total-sum(g[3] for g in groups[1:]))+1):
        for tail,w in choices(groups[1:],total-k): yield (k,)+tail,comb(m,k)*w

@lru_cache(None)
def G(d):
    if not d or not d[-1]: return 1
    k=d[-1]; rem=d[:-1]
    if k>len(rem) or k>sum(x>0 for x in rem): return 0
    groups=[(a,len(list(b))) for a,b in groupby(rem)]
    cfg=[(a,m,m if a else 0,m if a==len(rem) and a else 0) for a,m in groups]
    ans=0
    for ks,mult in choices(cfg,k):
        nxt=[]
        for (a,m),l in zip(groups,ks): nxt.extend([a]*(m-l)); nxt.extend([a-1]*l)
        ans+=mult*G(tuple(sorted(nxt)))
    return ans

@lru_cache(None)
def D(done,todo):
    m=len(todo)
    if not m:return int(not any(done))
    if sum(done)+sum(c for r,c in todo)!=sum(r for r,c in todo):return 0
    if any(c>m for c in done) or any(c>m-1 for r,c in todo):return 0
    r,c=todo[-1]; remaining=todo[:-1]
    # After processing this row, done columns have cap m-1, todo columns cap m-2.
    groups=[((-1,a),len(list(b))) for a,b in groupby(done)]+[(a,len(list(b))) for a,b in groupby(remaining)]
    cfg=[]
    for (rr,cc),cnt in groups:
        cap=m-1 if rr==-1 else m-2
        cfg.append(((rr,cc),cnt,cnt if cc else 0,cnt if cc>cap else 0))
    ans=0
    for ks,mult in choices(cfg,r):
        nd=[c];nt=[]
        for ((rr,cc),cnt),k in zip(groups,ks):
            if rr==-1:nd.extend([cc]*(cnt-k));nd.extend([cc-1]*k)
            else:nt.extend([(rr,cc)]*(cnt-k));nt.extend([(rr,cc-1)]*k)
        ans+=mult*D(tuple(sorted(nd)),tuple(sorted(nt)))
    return ans

def run(n):
    t=time.time();best=Fraction(0);bratio=Fraction(0);bnontrivial=Fraction(0);witness=None;ratw=None;nontrivw=None;count=0
    for d in combinations_with_replacement(range(n),n):
        N=sum(d)
        if N%2:continue
        g=G(d)
        if not g:continue
        q=D((),tuple((x,x) for x in d));assert q>=g*g,(d,g,q)
        norm=Fraction(q*comb(N,N//2),g*g*2**N)
        ratio=Fraction(q,g*g)
        if norm>best:best=norm;witness=(d,g,q)
        if N and norm>bnontrivial:bnontrivial=norm;nontrivw=(d,g,q)
        if ratio>bratio:bratio=ratio;ratw=(d,g,q)
        assert norm<=1,(d,g,q,norm)
        count+=1
    print(n,count,'max normalized',best,witness,'nonzero',bnontrivial,nontrivw,'max raw',bratio,ratw,'seconds',round(time.time()-t,3),'cache',G.cache_info(),D.cache_info(),flush=True)

if __name__=='__main__':
    for n in range(1,int(sys.argv[1])+1):run(n)
