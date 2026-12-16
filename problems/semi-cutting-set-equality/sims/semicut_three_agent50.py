#!/usr/bin/env python3
"""Independent exact enumeration for equidistant-three terminal reductions."""
from itertools import combinations
from random import Random
from collections import deque

def vc(n,es):
    masks=[(1<<u)|(1<<v) for u,v in es]
    for r in range(n+1):
        for S in combinations(range(n),r):
            b=sum(1<<v for v in S)
            if all(b&e for e in masks):return r

def check(parts,es):
    k=max(parts)+1;n=len(parts);N=n+k
    edges=[(v,n+p) for v,p in enumerate(parts)]+es
    A=[[] for _ in range(N)]
    for i,(u,v) in enumerate(edges):A[u].append((v,i));A[v].append((u,i))
    masks=[]
    for t,u in combinations(range(n,N),2):
        d=[N+1]*N;d[t]=0;Q=deque([t])
        while Q:
            x=Q.popleft()
            for y,i in A[x]:
                if d[y]>d[x]+1:d[y]=d[x]+1;Q.append(y)
        assert d[u]==3
        def rec(x,mask):
            if x==t:masks.append(mask);return
            for y,i in A[x]:
                if d[y]==d[x]-1:rec(y,mask|(1<<i))
        rec(u,0)
    target=vc(n,es);best=None;tight=[]
    for r in range(k-1,target+1):
        found=False
        for S in combinations(range(len(edges)),r):
            b=sum(1<<i for i in S)
            if all(b&e for e in masks):
                found=True
                if r==k-1:tight.append(frozenset(S))
                else:break
        if found:best=r;break
    assert best==target
    expected=set()
    for h in (1,2):
        for omitted in combinations(range(k),h):
            R=set(omitted);chosen=set();ok=True
            mid=[j for j,(u,v) in enumerate(es) if parts[u] in R and parts[v] in R]
            if h==2 and len(mid)!=1:continue
            for p in set(range(k))-R:
                endpoints={u if parts[u]==p else v for u,v in es if (parts[u]==p and parts[v] in R) or (parts[v]==p and parts[u] in R)}
                if len(endpoints)!=1:ok=False;break
                chosen.update(endpoints)
            if not ok:continue
            if any(u not in chosen and v not in chosen and j not in mid for j,(u,v) in enumerate(es)):continue
            expected.add(frozenset(chosen|{n+j for j in mid}))
    assert set(tight)==expected,(parts,es,tight,expected)
    return len(tight)

def run():
    rng=Random(882);cases=0;ntight=0
    for parts in ([0,0,1,1,2,2],[0,0,1,1,2,3]):
        possible=[(u,v) for u,v in combinations(range(len(parts)),2) if parts[u]!=parts[v]]
        k=max(parts)+1; required=set(combinations(range(k),2))
        for b in range(1<<len(possible)):
            es=[e for i,e in enumerate(possible) if b>>i&1]
            if {tuple(sorted((parts[u],parts[v]))) for u,v in es}!=required:continue
            ntight+=check(parts,es);cases+=1
    print('exhaustive cases and tight sets',cases,ntight,flush=True)
    rcase=rtight=0
    for _ in range(3000):
        k=rng.randrange(3,6);parts=[p for p in range(k) for _ in range(rng.randrange(1,3))];n=len(parts)
        es=[(u,v) for u,v in combinations(range(n),2) if parts[u]!=parts[v] and rng.random()<.4]
        if {tuple(sorted((parts[u],parts[v]))) for u,v in es}!=set(combinations(range(k),2)):continue
        if n+len(es)>24:continue
        rtight+=check(parts,es);rcase+=1
    print('random cases and tight sets',rcase,rtight,flush=True)
    count=0
    for n in range(2,5):
        possible=list(combinations(range(n),2))
        for b in range(1,1<<len(possible)):
            es=[e for i,e in enumerate(possible) if b>>i&1];J=[]
            for j,(u,v) in enumerate(es):
                a=n+2*j;z=a+1;J.extend([(u,a),(a,z),(z,v)])
            assert vc(n+2*len(es),J)==len(es)+vc(n,es);count+=1
    print('subdivision identity',count,flush=True)
if __name__=='__main__':run()
