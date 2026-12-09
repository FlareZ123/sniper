#!/usr/bin/env python3
"""Independent exact cap census and 3-connectivity diagnostics.
No external dependencies. The general construction is proved analytically.
"""
from itertools import combinations
from collections import Counter
import random


def cap_checks():
    edges = list(combinations(range(4), 2))
    pairs = [(i,j) for i,j in combinations(range(6),2)
             if set(edges[i]).isdisjoint(edges[j])]
    core = [tuple(i for i,e in enumerate(edges) if v in e)
            for v in range(4)] + [(6+t,i,j) for t,(i,j) in enumerate(pairs)]
    return (core + [(18,6,7),(19,7,8),(20,8,6)]
            + [tuple(x+9 for x in e) for e in core]
            + [(18,15,16),(19,16,17),(20,17,15)])


def minstop(n, checks):
    masks = [sum(1<<v for v in A) for A in checks]
    minima = []
    for S in range(1,1<<n):
        if any(S&T==T for T in minima):
            continue
        if all((S&A).bit_count()!=1 for A in masks):
            minima.append(S)
    return minima


def tanner(n, checks):
    return n+len(checks), [(v,n+i) for i,A in enumerate(checks) for v in A]


def connected(N, E, skip=()):
    A = [[] for _ in range(N)]
    for i,(u,v) in enumerate(E):
        if i not in skip:
            A[u].append(v); A[v].append(u)
    Q=[0]; seen={0}
    for u in Q:
        for v in A[u]:
            if v not in seen:
                seen.add(v); Q.append(v)
    return len(seen)==N


def three_edge_connected(N,E):
    assert len(set(tuple(sorted(e)) for e in E))==len(E)
    A=[[] for _ in range(N)]
    for i,(u,v) in enumerate(E):
        A[u].append((v,i)); A[v].append((u,i))
    assert all(len(a)==3 for a in A)
    # Delete one edge and test connectedness plus absence of bridges.
    for skip in range(len(E)):
        tin=[-1]*N; low=[0]*N; tick=0; bridge=False
        def dfs(u,parent):
            nonlocal tick,bridge
            tin[u]=low[u]=tick; tick+=1
            for v,i in A[u]:
                if i==skip or i==parent: continue
                if tin[v]>=0: low[u]=min(low[u],tin[v]); continue
                dfs(v,i); low[u]=min(low[u],low[v])
                if low[v]>tin[u]: bridge=True
        dfs(0,-1)
        assert tick==N and not bridge,(skip,tick,N)


def split(n,edges):
    counts=[sum(v in A for A in edges) for v in range(n)]
    checks=[]; occurrence=[[] for _ in range(n)]; N=0
    for v,d in enumerate(counts):
        if d>=3:
            occurrence[v]=list(range(N,N+d))
            checks.extend((N+i,N+(i+1)%d) for i in range(d)); N+=d
        else:
            K=list(combinations(range(N,N+4),2)); N+=4
            for i in range(d):
                a,b=K.pop(0); K.extend(((a,N),(N,b)))
                occurrence[v].append(N); N+=1
            checks.extend(K)
    cur=[iter(q) for q in occurrence]
    checks.extend(tuple(next(cur[v]) for v in A) for A in edges)
    return N, checks


def strengthen(n,source):
    N, real=split(n,source)
    twos=[i for i,A in enumerate(real) if len(A)==2]; m=len(twos)
    assert m and m%3==0
    k=2*m//3; B=N
    if k==2:
        backbone=list(combinations(range(B,B+4),2))
    else:
        backbone=[(B+j*k+i,B+j*k+(i+1)%k) for j in range(2) for i in range(k)]
        backbone += [(B+i,B+k+i) for i in range(k)]
    assert len(backbone)==2*m
    N+=2*k
    checks=list(real)+backbone
    for i,j in enumerate(twos):
        checks[j]+= (N+18,)
        checks[len(real)+2*i]+=(N+19,)
        checks[len(real)+2*i+1]+=(N+20,)
        checks.extend(tuple(N+x for x in A) for A in cap_checks())
        N+=21
    assert all(len(A)==3 for A in checks)
    assert Counter(x for A in checks for x in A)==Counter({v:3 for v in range(N)})
    assert len({tuple(sorted(p)) for A in checks for p in combinations(A,2)})==3*len(checks)
    return tanner(N,checks)


def main():
    checks=cap_checks(); assert len(checks)==20
    mins=minstop(21,checks)
    assert len(mins)==14 and all(S>>18==0 for S in mins)
    assert Counter(S.bit_count() for S in mins)=={4:6,6:8}
    print('cap: 2097151 masks, 14 minima, all port-free')
    N,E=tanner(21,checks+[(18,19,20)])
    assert (N,len(E))==(42,63)
    for i,j in combinations(range(len(E)),2):
        assert connected(N,E,{i,j}),(i,j)
    print('closed cap: 1953 edge pairs PASS')
    sources=[(1,[]),(2,[(0,1)]),(3,[(0,1,2)]),
             (4,[(0,1),(2,3)]),(4,[(0,1,2),(0,1,3),(0,2,3)])]
    rng=random.Random(743)
    for n in range(2,7):
        P=list(combinations(range(n),2))+list(combinations(range(n),3))
        sources.append((n,rng.sample(P,min(len(P),n+1))))
    import sys
    sys.setrecursionlimit(10000)
    for n,H in sources:
        N,E=strengthen(n,H)
        three_edge_connected(N,E)
    print('3-connected reduction:',len(sources),'sources PASS')

if __name__=='__main__':main()
