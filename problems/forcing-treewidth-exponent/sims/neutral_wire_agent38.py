#!/usr/bin/env python3
"""Diagnostics for the stretchable neutral wire. Exact rank and separate structural checks."""
from collections import defaultdict, deque
from itertools import combinations
from random import Random
import sys
from neutral_bottleneck_agent38 import rank, closure


def realize(rows, cols, rnd):
    a=[i for i,d in rows for _ in range(d)]
    b=[j for j,d in cols for _ in range(d)]
    assert len(a)==len(b)>=3
    rnd.shuffle(b)
    edges=list(zip(a,b))
    while len(set(edges))!=len(edges):
        seen=set()
        for t,e in enumerate(edges):
            if e in seen: break
            seen.add(e)
        u,v=edges[t]
        j=next(j for j,(x,y) in enumerate(edges) if x!=u and y!=v)
        x,y=edges[j]
        edges[t]=(u,y); edges[j]=(x,v)
    return edges


def build(w,L,strip,p=None,root=None):
    assert w%3==0 and L>=2
    k=2*w//3
    widths=[w]*(strip+1)+[w-1]*L+[w]*(strip+1)
    layers=[]; m=0
    for s in widths:
        layers.append(list(range(m,m+s))); m+=s
    n=m+k; end=strip+L+1
    rp=layers[strip][0]; cp=layers[end][0]
    A=[{} for _ in range(n)]; groups=[]
    rnd=Random(38+w+L)
    def add(i,j,x=1):
        assert j not in A[i] and x
        A[i][j]=x
    def group(edges):
        groups.append(set(edges))
        for i,j in edges: add(i,j)
    for i in range(m): add(i,i)
    for t in range(len(layers)-1):
        if t<strip or t>=end:
            h=t if t<strip else t-end
            for i,r in enumerate(layers[t]):
                add(r,layers[t+1][i],p-1 if p else 1)
                add(r,layers[t+1][(i+1)%w],pow(root,h,p) if p else 1)
    skipout={}; skipin={}
    for t in range(strip,end-1):
        u=layers[t][-1]; v=layers[t+2][-1]
        add(u,v); skipout[u]=1; skipin[v]=1
    for t in range(strip,end):
        rows=[(i,2-(i==rp)-skipout.get(i,0)) for i in layers[t]]
        cols=[(j,2-(j==cp)-skipin.get(j,0)) for j in layers[t+1]]
        group(realize(rows,cols,rnd))
    edges=[(i,(i+1)%k) for i in range(k)]+[(i,i+k//2) for i in range(k//2)]
    group([(m+u,layers[0][j]) for j,e in enumerate(edges) for u in e])
    group([(layers[-1][j],m+u) for j,e in enumerate(edges) for u in e])
    assert all(len(A[i])==3-(i==rp) for i in range(n))
    deg=[0]*n
    for row in A:
        for j in row: deg[j]+=1
    assert all(deg[j]==3-(j==cp) for j in range(n))
    return A,m,k,rp,cp,groups


def dense(A):
    n=len(A)
    return [[row.get(j,0) for j in range(n)] for row in A]


def adjacency(A):
    n=len(A); adj=[set() for _ in range(2*n)]
    for i,row in enumerate(A):
        for j in row: adj[i].add(n+j); adj[n+j].add(i)
    return adj


def dist(adj,s,limit=None):
    d={s:0}; q=deque([s])
    while q:
        u=q.popleft()
        if limit is not None and d[u]>=limit: continue
        for v in adj[u]:
            if v not in d: d[v]=d[u]+1; q.append(v)
    return d


def check_port_connectivity(adj,rp,cp):
    # Add the port edge. This graph is 2-connected iff every vertex-deleted
    # component of the original contains a surviving port.
    assert cp in dist(adj,rp)
    adj[rp].add(cp); adj[cp].add(rp)
    sys.setrecursionlimit(max(10000,len(adj)+100))
    d=[-1]*len(adj); low=[-1]*len(adj); count=0
    def dfs(u,parent):
        nonlocal count
        d[u]=low[u]=count; count+=1; children=0
        for v in adj[u]:
            if v==parent: continue
            if d[v]>=0: low[u]=min(low[u],d[v]); continue
            children+=1; dfs(v,u); low[u]=min(low[u],low[v])
            assert parent is None or low[v]<d[u], (u,v)
        if parent is None: assert children<=1
    dfs(rp,None); assert count==len(adj)
    adj[rp].remove(cp); adj[cp].remove(rp)


def check_rank(w,L,p,root):
    A,m,k,rp,cp,_=build(w,L,w,p,root); B=dense(A); n=len(B)
    assert rank(B,p)==m
    for x in (False,True):
        for y in (False,True):
            C=[[B[i][j] for j in range(n) if not(x and j==cp)] for i in range(n) if not(y and i==rp)]
            assert rank(C,p)==m-int(x)-int(y)
    assert closure(B,range(m,n))==(1<<n)-1
    assert closure(B,range(m,n),[rp])>>cp&1
    T=list(zip(*B)); assert closure(T,range(m,n),[cp])>>rp&1
    adj=adjacency(A); assert dist(adj,rp)[n+cp]>=(L+1)//2
    check_port_connectivity(adj,rp,n+cp)
    if w==3:
        # Attach K_3,3 minus its (0,0) edge at its two deficient vertices.
        N=n+3; C=[row+[0]*3 for row in B]+[[0]*N for _ in range(3)]
        for i in range(3):
            for j in range(3):
                if i or j: C[n+i][n+j]=1
        C[rp][n]=C[n][cp]=1
        assert closure(C,list(range(m,n))+[n+1])==(1<<N)-1
        assert all(closure(C,S)!=(1<<N)-1 for S in combinations(range(N),k))


def four_cycle(adj,n):
    seen={}
    for r in range(n):
        for x,y in combinations(sorted(adj[r]),2):
            if (x,y) in seen:
                s=seen[x,y]; return [(r,x-n),(r,y-n),(s,x-n),(s,y-n)]
            seen[x,y]=r
    return None


def structural(L):
    # g=6, W exceeds the conservative switch threshold. Frozen strips of
    # two full-cycle stages have no 4-cycles, but are not rank certificates.
    w=387; A,m,k,rp,cp,groups=build(w,L,2); n=len(A); adj=adjacency(A)
    index={e:i for i,G in enumerate(groups) for e in G}; switches=0
    while (cyc:=four_cycle(adj,n)):
        u,v=next(e for e in cyc if e in index); i=index[u,v]
        far=set(dist(adj,u,5))|set(dist(adj,n+v,5))
        x,y=next((x,y) for x,y in sorted(groups[i]) if x not in far and n+y not in far)
        for r,c in ((u,v),(x,y)):
            adj[r].remove(n+c); adj[n+c].remove(r); groups[i].remove((r,c)); del index[r,c]
        for r,c in ((u,y),(x,v)):
            assert n+c not in adj[r]
            adj[r].add(n+c); adj[n+c].add(r); groups[i].add((r,c)); index[r,c]=i
        switches+=1
    assert all(len(adj[i])==3-(i in (rp,n+cp)) for i in range(2*n))
    assert dist(adj,rp)[n+cp]>=5
    check_port_connectivity(adj,rp,n+cp)
    return switches,2*n

if __name__=='__main__':
    count=0
    for w,p,r in [(3,7,2),(6,13,4)]:
        for L in (2,3,7,16,31): check_rank(w,L,p,r); count+=1
    structural_results=[structural(L) for L in (12,24)]
    print(f'PASS {count} stretched-wire rank/port-connectivity checks, {4*count} exact deletion ranks, 5 literal lifts; g=6 structural switches/order {structural_results}')
