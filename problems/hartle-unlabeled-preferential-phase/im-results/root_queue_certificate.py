#!/usr/bin/env python3
"""Exact rational certificate for the root-only finite-type upper queue proxy.
Compile: c++ -O3 -std=c++17 root_queue_dp.cpp -o root_queue_dp
Replay: python3 root_queue_certificate.py
Optional: python3 root_queue_certificate.py m K a_lo_micro a_hi_micro
All comparisons use integers/Fraction; decimals displayed are diagnostic only.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import subprocess, sys
C=10**6; G=10**12; B=999999
LEAF=(); BUD=(LEAF,)

def add_orbits(tree):
    yield tuple(sorted((*tree,LEAF))),len(tree)
    for child in sorted(set(tree)):
        i=tree.index(child)
        for new,c in add_orbits(child):
            yield tuple(sorted((*tree[:i],*tree[i+1:],new))),c

@lru_cache(None)
def routes(tree):
    d=defaultdict(lambda:[0,0])
    for new,c in add_orbits(tree):
        d[new][0]+=1;d[new][1]+=c
    return {k:tuple(v) for k,v in sorted(d.items())}

def params(tree):
    return tuple(sum(v[i] for v in routes(tree).values()) for i in range(2))

def rate(pair,A):return pair[0]*A+pair[1]*C

def prob(tree,new,A):return F(rate(routes(tree)[new],A),rate(params(tree),A))

@lru_cache(None)
def size(t):return 1+sum(map(size,t))

def DAGs(m):
    paths=[(BUD,)]
    for _ in range(2,m-1):
        paths=[(*p,new) for p in paths for new in routes(p[-1])]
    ends=sorted(set(p[-1] for p in paths))
    dags=[sorted(set(t for p in paths if p[-1]==end for t in p),key=lambda t:(size(t),t)) for end in ends]
    return ends,dags

def solve_positive(M):
    n=len(M); T=[[F(i==j)-M[i][j] for j in range(n)]+[F(1)] for i in range(n)]
    for i in range(n):
        j=next((k for k in range(i,n) if T[k][i]),None)
        if j is None:return None
        T[i],T[j]=T[j],T[i];p=T[i][i];T[i]=[x/p for x in T[i]]
        for j in range(n):
            if i==j:continue
            p=T[j][i];T[j]=[x-p*y for x,y in zip(T[j],T[i])]
    v=[r[-1] for r in T]
    if not all(x>0 for x in v):return None
    for scale in [10**6,10**9,10**12]:
        q=[F(int(x/max(v)*scale),scale) for x in v]
        if all(x>0 for x in q) and all(sum(x*y for x,y in zip(r,q))<z for r,z in zip(M,q)):return q
    assert all(sum(x*y for x,y in zip(r,v))<z for r,z in zip(M,v));return v

def interval(m,K,L,A,exe):
    assert 0<L<=A<=2*C and 3<=m<=7 and 1<=K<=32
    ends,dags=DAGs(m);ts=sorted(set(new for end in ends for new in routes(end)))
    data=[]
    for typ in ts:
        d=len(typ)+1;j=typ.count(LEAF)
        for dag in dags:
            vals=[K,len(dag),d,j,A,B,C,G]
            vals.extend(typ.count(t) for t in dag)
            for i,t in enumerate(dag):
                vals.extend((rate(params(t),A),rate(params(t),L),rate(params(t),A)))
                for new in dag[i+1:]:
                    pair=routes(t).get(new,(0,0)); vals.extend((rate(pair,L),rate(pair,A)))
            data.append(' '.join(map(str,vals)))
    raw=subprocess.run([exe],input='\n'.join(data)+'\n',text=True,check=True,capture_output=True).stdout.splitlines()
    assert len(raw)==len(data)
    err=F(A,B)*F(A,A+B)**K
    V=[[F(int(raw[i*len(ends)+j]),G)+err for j in range(len(ends))] for i in range(len(ts))]
    R=[[max(prob(end,typ,L),prob(end,typ,A)) if typ in routes(end) else F(0) for typ in ts] for end in ends]
    M=[[sum(V[i][r]*R[r][j] for r in range(len(ends))) for j in range(len(ts))] for i in range(len(ts))]
    return M,len(ends),max(map(len,dags))

CASES=[(4,24,1181020,1190000),(5,24,1190000,1198000),(5,24,1198000,1200000),(5,24,1200000,1201000),(5,24,1201000,1201800),(5,24,1201800,1202000),(6,18,1202000,1203000),(6,18,1203000,1203500)]

def main():
    exe=str(Path(__file__).with_name('root_queue_dp'))
    for m,K,L,A in ([tuple(map(int,sys.argv[1:]))] if len(sys.argv)>1 else CASES):
        M,nends,nd=interval(m,K,L,A,exe);v=solve_positive(M)
        assert v is not None, (m,K,L,A,'no positive witness')
        slack=min(z-sum(x*y for x,y in zip(r,v)) for r,z in zip(M,v))
        assert slack>0 and all(z>0 for z in v)
        print(m,K,L,A,'types',len(M),'ends',nends,'maxDAG',nd,'slack>',float(slack),'v',','.join(str(x) for x in v),flush=True)
if __name__=='__main__':main()
