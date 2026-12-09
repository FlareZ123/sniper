#!/usr/bin/env python3
"""All-orders cover-seven exclusions for h>=6; exact arithmetic."""
import gc,itertools
from functools import lru_cache
from math import comb as C
import importlib.util
from pathlib import Path

@lru_cache(None)
def low_configs(ds,h):
    m=len(ds);N=1<<m
    es=list(itertools.combinations(range(m),2))
    em=[sum(1<<j for j,(u,v) in enumerate(es) if S>>u&1 and S>>v&1) for S in range(N)]
    fs=[(F,tuple(S for S in range(1,N) if F&em[S]==em[S])) for F in range(1<<len(es))]
    unions=set()
    def walk(i,parts):
        if i==m:
            unions.add(tuple(sum(c for T,c in parts if T&S) for S in range(N)));return
        def rec(j,left,nxt):
            if j==len(parts):
                walk(i+1,tuple(nxt+([(1<<i,left)] if left else [])));return
            T,c=parts[j]
            for k in range(min(c,left)+1):
                rec(j+1,left-k,nxt+([(T,c-k)] if c>k else [])+([(T|1<<i,k)] if k else []))
        rec(0,ds[i],[])
    walk(0,())
    result=set()
    for U in unions:
      for F,cl in fs:
        if any(U[S]<S.bit_count() for S in cl):continue
        c0=1+sum(U[S]==S.bit_count() for S in cl)
        if c0%h:continue
        Q=[1]+[0]*sum(ds)
        for S in cl:
            s=S.bit_count();a=U[S]
            for j in range(s+1):Q[a-s+j]+=(-1)**j*C(s,j)
        result.add((F,U,tuple(Q)))
    return sorted(result)

def check(d,h,m,conf):
    F,U,Q=conf;L=(1<<m)-1
    es=list(itertools.combinations(range(m),2))
    em=[sum(1<<j for j,(u,v) in enumerate(es) if S>>u&1 and S>>v&1) for S in range(1<<m)]
    ranges=[]
    for S in range(1,128):
      if not S&~L or F&em[S&L]!=em[S&L]:continue
      s=S.bit_count()
      lo=max(s+1,U[S&L],max(d[i] for i in range(7) if S>>i&1))
      hi=U[S&L]+sum(d[i] for i in range(m,7) if S>>i&1)
      if lo<=hi:ranges.append((s,lo-s,hi-s))
    J=min(lo for s,lo,hi in ranges)-1
    p=q=0
    for j in range(J+1):
      x=(Q[j] if j<len(Q) else 0)+2*h*p-(h+1)*q
      if x%h:return False
      p,q=x//h,p
    # At first possible high term its lowest coefficient is +1.
    j=J+1
    n=sum(lo<=j<=hi for s,lo,hi in ranges)
    x=(Q[j] if j<len(Q) else 0)+2*h*p-(h+1)*q
    return (-x)%h<=n

def main():
    path=Path(__file__).with_name('cover6-residue-agent20.py')
    spec=importlib.util.spec_from_file_location('degree_boxes',path)
    mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
    mod.K=7
    mod.SUBSETS=[tuple(i for i in range(7) if S>>i&1) for S in range(1,128)]
    for h in range(6,129):
        g=mod.projection_table(h);t=mod.interval_table(g);nodes,ds=mod.degrees(h,t)
        del g,t;gc.collect()
        survivors=[]
        for d in ds:
            assert max(d)<=mod.D
            L=max(s for s in range(1,8) if d[s-1]<=s);m=sum(x<=L for x in d)
            assert m<=4
            for conf in low_configs(d[:m],h):
                if check(d,h,m,conf):survivors.append((d,conf))
        print(h,nodes,len(ds),len(survivors),flush=True)
        if h==6:
            assert len(survivors)==12 and len({d for d,c in survivors})==6
            for d,(F,U,Q) in survivors:
                assert d[:4]==(1,1,2,5) and min(d[4:])>=11
                assert F==7 and Q[:3]==(6,-7,2) and not any(Q[3:])
                near=[S for S in range(1,128) if S&120 and max(d[i] for i in range(7) if S>>i&1)<=S.bit_count()+1]
                assert near==[15]
            # q1 forces S={0,1,2,3} to be a clique of union size 5.
            # Its degree-5 row contains all first-three neighborhoods, so total added polynomial z(1-z).
            p=q=0
            for j,c in enumerate([6,-6,1,0]):
                x=c+12*p-7*q
                if j<3:assert x%6==0;p,q=x//6,p
                else:assert x%6!=0
        else:assert not survivors
    print('PASS: all-order cover-seven exclusion for h>=6')
if __name__=='__main__':main()
