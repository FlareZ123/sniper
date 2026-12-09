import itertools
from collections import deque
import networkx as nx

def flood(adj, S):
    messages = {(s,v) for s in S for v in adj[s]}
    t=0
    seen=set()
    while messages:
        f=frozenset(messages)
        assert f not in seen, 'nontermination'
        seen.add(f); t+=1
        receiving={v for _,v in messages}
        messages={(v,w) for v in receiving for w in adj[v] if (w,v) not in messages}
    return t

def cover(adj, S):
    n=len(adj); dist=[-1]*(2*n); q=deque(2*v for v in S)
    for u in q: dist[u]=0
    while q:
        x=q.popleft(); v,p=divmod(x,2)
        for w in adj[v]:
            y=2*w+1-p
            if dist[y]<0: dist[y]=dist[x]+1; q.append(y)
    return max(dist)

def blowup(adj):
    n=len(adj)
    return [tuple([2*v+1-p]+[2*w+i for w in adj[v] for i in range(2)]) for v in range(n) for p in range(2)]

def radius(adj,S):
    q=deque(S); d=[-1]*len(adj)
    for s in S: d[s]=0
    while q:
        v=q.popleft()
        for w in adj[v]:
            if d[w]<0: d[w]=d[v]+1; q.append(w)
    assert min(d)>=0
    return max(d)

def greedy_restricted(adj, A, B, r):
    D=[len(adj)+1]*len(adj); S=[]
    def add(s):
        ds=[len(adj)+1]*len(adj); ds[s]=0; q=deque([s])
        while q:
            u=q.popleft()
            for v in adj[u]:
                if ds[v]>ds[u]+1: ds[v]=ds[u]+1; q.append(v)
        for v in range(len(adj)): D[v]=min(D[v],ds[v])
        S.append(s)
    if r%2==0:
        for b in B:
            if D[b]>2*r: add(adj[b][0])
        for a in A:
            if D[a]>2*r: add(a)
    else:
        for a in A:
            if D[a]>2*(r-1): add(a)
    assert max(D)<=2*r-(r%2)
    return S

count=clone_count=approx_count=0
for G in nx.graph_atlas_g():
    n=len(G)
    if n==0 or n>6 or not nx.is_connected(G): continue
    adj=[tuple(G[v]) for v in range(n)]
    for mask in range(1,1<<n):
        S=[v for v in range(n) if mask>>v&1]
        assert flood(adj,S)==cover(adj,S)
        count+=1
    if n>=2 and n<=5:
        X=blowup(adj)
        for mask in range(1,1<<len(X)):
            S=[v for v in range(len(X)) if mask>>v&1]
            P=sorted(set(v//2 for v in S)); r=radius(adj,P)
            F=flood(X,S)
            assert r+1<=F<=max(r+1,3)
            assert F==cover(X,S)
            assert F==(1 if len(S)==len(X) else max(r+1,2 if all(any(v in S for v in X[s]) for s in S) else 3))
            clone_count+=1
    if n>=2 and nx.is_bipartite(G):
        col=nx.bipartite.color(G); A=[v for v in range(n) if col[v]==0]; B=[v for v in range(n) if col[v]==1]
        for C,D in [(A,B),(B,A)]:
            for k in range(1,len(C)+1):
                r=min(radius(adj,S) for S in itertools.combinations(C,k))
                ans=greedy_restricted(adj,C,D,r)
                assert len(ans)<=k
                approx_count+=1
    elif n>=2:
        X=[tuple(2*w+1-p for w in adj[v]) for v in range(n) for p in range(2)]
        A=list(range(0,2*n,2)); B=list(range(1,2*n,2))
        for k in range(1,n+1):
            r=min(cover(adj,S) for S in itertools.combinations(range(n),k))
            ans=greedy_restricted(X,A,B,r)
            assert len(ans)<=k
            approx_count+=1
print('direct flooding vs parity double cover:',count)
print('all two-clone source sets:',clone_count)
print('restricted greedy tests:',approx_count)
