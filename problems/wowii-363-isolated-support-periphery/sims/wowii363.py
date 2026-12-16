#!/usr/bin/env python3
"""Exact witnesses and reduced-tree scan for WOWII 363."""
from collections import deque
INF=10**9

def distances(adj, roots):
    ds=[-1]*len(adj); q=deque(roots)
    for r in roots: ds[r]=0
    while q:
        v=q.popleft()
        for w in adj[v]:
            if ds[w]<0:
                ds[w]=ds[v]+1; q.append(w)
    return ds

def total_dom(adj):
    n=len(adj); par=[-2]*n; par[0]=-1; order=[0]
    for v in order:
        for w in adj[v]:
            if w!=par[v]: par[w]=v; order.append(w)
    dp=[None]*n
    for v in reversed(order):
        ch=[w for w in adj[v] if par[w]==v]
        d=[[0,0],[0,0]]
        for a in range(2):
            pairs=[(dp[w][0][a],dp[w][1][a]) for w in ch]
            base=sum(min(x,y) for x,y in pairs)
            d[a][1]=a+base
            d[a][0]=a+base+min((y-min(x,y) for x,y in pairs),default=INF)
        dp[v]=d
    return min(dp[0][0][0],dp[0][1][0])

def stats(adj):
    n=len(adj); L=[v for v in range(n) if len(adj[v])==1]
    S={adj[v][0] for v in L}; I={v for v in S if not S.intersection(adj[v])}
    a=max(range(n),key=distances(adj,[0]).__getitem__)
    da=distances(adj,[a]); b=max(range(n),key=da.__getitem__); db=distances(adj,[b]); D=da[b]
    B=[v for v in range(n) if max(da[v],db[v])==D]
    ds=distances(adj,B); gamma=total_dom(adj); k=gamma-len(I)
    return gamma,len(I),k,B,ds,L

def adjlist(edges):
    n=1+max(max(e) for e in edges); a=[[] for _ in range(n)]
    for u,v in edges: a[u].append(v);a[v].append(u)
    return a

def add_leaves(a,v,m):
    for _ in range(m):
        a[v].append(len(a));a.append([v])

def reduced_opt(a):
    g,i,k,B,ds,L=stats(a); n=len(a); d=max(ds); assert d<=10*k//3
    D=sum(ds)-2*k*(n-len(B))
    if D>0:return n,None,0,(g,i,k,d,D)
    leaf=max(L,key=ds.__getitem__)
    if ds[leaf]<=2*k:return None
    M=(-D)//(ds[leaf]-2*k)+1
    return n+M,a[leaf][0],M,(g,i,k,d,D)

def scan(N=18):
    import networkx as nx
    best=10**9
    for n in range(3,N+1):
        count=0
        for G in nx.nonisomorphic_trees(n):
            L=[v for v in range(n) if G.degree[v]==1]
            if len({next(iter(G[v])) for v in L})!=len(L):continue
            a=[list(G[v]) for v in range(n)];count+=1
            r=reduced_opt(a)
            if r and r[0]<best:
                best=r[0];print('BEST',n,r, list(G.edges()),flush=True)
        print('DONE',n,count,best,flush=True)

if __name__=='__main__':
    import sys
    scan(int(sys.argv[1]) if len(sys.argv)>1 else 18)

def make_witness(L=10):
    # Two length-5 arms, one length-4 arm; center 0.
    edges=[]; j=1; arms=[]
    for length in (5,5,4):
        arm=list(range(j,j+length)); j+=length; arms.append(arm)
        edges.extend(zip([0]+arm[:-1],arm))
    a=adjlist(edges)
    for arm,i in zip(arms,(1,1,0)):add_leaves(a,arm[i],1)
    add_leaves(a,arms[2][2],L-1)
    return a

def make_extremal(k,extra=0):
    # I=isolated support, R=remaining selected, .=unselected.
    if k==1:return adjlist([(0,1),(1,2),(2,3),(3,4)])
    m,r=divmod(k,3)
    block='.IRI.'
    if r==0:
        center='R'; arms=['I.'+block*m,'I.'+block*m,'I.'+block*(m-1)]
    elif r==1:
        center='R'; arms=['I.'+block*m,'I.'+block*m,'I.'+block[1:]+block*(m-1)]
    else:
        center='I'; arms=['RI.'+block*m,'.'+block*(m+1),'.'+block*m]
    a=[[]]; labels=[center]; ends=[]
    for arm in arms:
        last=0
        for label in arm:
            j=len(a);a[last].append(j);a.append([last]);labels.append(label);last=j
        ends.append(last)
    # Every I without a private leaf gets one.
    for v,label in enumerate(labels):
        if label=='I' and not any(len(a[w])==1 for w in a[v]): add_leaves(a,v,1)
    if extra:add_leaves(a,a[ends[2]][0],extra)
    return a

def check():
    for L in range(1,51):
        a=make_witness(L);g,i,k,B,ds,_=stats(a)
        assert (len(a),g,i,k,len(B),sum(ds))==(L+17,9,6,3,2,61+9*L)
        assert (sum(ds)>2*k*(len(a)-len(B)))==(L>=10)
    for k in range(1,61):
        a=make_extremal(k);g,i,kk,B,ds,_=stats(a)
        m,r=divmod(k,3)
        expected=2 if k==1 else (10*m-1,10*m+3,10*m+4)[r]
        assert (kk,max(ds))==(k,expected),(k,kk,max(ds),expected)
    print('50 witness families and 60 exact maximum-distance constructions PASS')
