"""Three-type defect solver for a core with connected subdivided-edge subgraph.
Edges (u,v,L), L>=1. All replacement interiors are disjoint. The output uses
original labels 0..n-1 followed by interior labels in edge order. The marked
replacement paths must have acyclic simple support. No external dependencies.
"""
from collections import defaultdict
from itertools import combinations
import random

class DSU:
    def __init__(self,n):self.p=list(range(n))
    def root(self,v):
        while self.p[v]!=v:self.p[v]=self.p[self.p[v]];v=self.p[v]
        return v
    def join(self,u,v):
        a,b=self.root(u),self.root(v)
        if a==b:return False
        self.p[a]=b;return True

def paths(n,edges):
    P=[];N=n
    for u,v,L in edges:
        assert 0<=u<n and 0<=v<n and u!=v and L>=1
        P.append([u,*range(N,N+L-1),v]);N+=L-1
    return P,N

def solve(n,edges,T):
    P,N=paths(n,edges);T=set(T);assert len(T)%2==0 and T<=set(range(N))
    S=[i for i,p in enumerate(P) if len(p)>=3]
    M=[i for i in S if any(v in T for v in P[i][1:-1])]
    rep={tuple(sorted((P[i][0],P[i][-1]))):i for i in M};R=set(rep.values())
    D=DSU(n);tree=[]
    for i in R:
        u,v=P[i][0],P[i][-1]
        if not D.join(u,v):return None
        tree.append(i)
    for i in S:
        if D.join(P[i][0],P[i][-1]):tree.append(i)
    if len(tree)!=n-1:return None
    D=DSU(n)
    for i in tree:
        if i not in R:D.join(P[i][0],P[i][-1])
    groups={D.root(v) for v in range(n)};G=[D.root(v) for v in range(n)]
    A=defaultdict(list)
    for i in R:
        a,b=G[P[i][0]],G[P[i][-1]];A[a].append((b,i));A[b].append((a,i))
    root=min(groups);Q=[root];gcol={root:0};parent={}
    for a in Q:
        for b,i in A[a]:
            if b not in gcol:gcol[b]=1-gcol[a];parent[b]=(a,i);Q.append(b)
    assert len(Q)==len(groups)
    C=[gcol[G[v]] for v in range(n)]+[None]*(N-n)
    k=[sum(v in T for v in p[1:-1])%2 for p in P];M=set(M)
    d=[0 if i in M else int(C[p[0]]!=C[p[-1]]) for i,p in enumerate(P)]
    def residual():
        z=[int(v in T) for v in range(n)]
        for i,p in enumerate(P):z[p[0]]^=d[i];z[p[-1]]^=d[i]^k[i]
        return z
    z=residual();h={a:0 for a in groups}
    for v in range(n):h[G[v]]^=z[v]
    for b in reversed(Q[1:]):
        a,i=parent[b];d[i]^=h[b];h[a]^=h[b]
    assert h[root]==0
    z=residual();A=defaultdict(list)
    for i in tree:
        if i not in R:
            u,v=P[i][0],P[i][-1];A[u].append((v,i));A[v].append((u,i))
    seen=set()
    for root in range(n):
        if root in seen:continue
        Q=[root];seen.add(root);parent={}
        for a in Q:
            for b,i in A[a]:
                if b not in seen:seen.add(b);parent[b]=(a,i);Q.append(b)
        for b in reversed(Q[1:]):
            a,i=parent[b];d[i]^=z[b];z[a]^=z[b]
        assert z[root]==0
    assert residual()==[0]*n
    for i,p in enumerate(P):
        bits=[d[i]]
        for v in p[1:-1]:bits.append(bits[-1]^(v in T))
        assert bits[-1]==(d[i]^k[i]);x,y=C[p[0]],C[p[-1]]
        m=sum(bits);avail=[{y}]
        for _ in range(m):avail.append({c for c in range(3) if any(c!=q for q in avail[-1])})
        assert x in avail[m];walk=[x]
        for j in reversed(range(m)):walk.append(next(c for c in avail[j] if c!=walk[-1]))
        j=0
        for v,b in zip(p[1:],bits):
            j+=b;assert C[v] in (None,walk[j]);C[v]=walk[j]
    odd=[0]*N
    for p in P:
        for u,v in zip(p,p[1:]):
            if C[u]!=C[v]:odd[u]^=1;odd[v]^=1
    assert {v for v in range(N) if odd[v]}==T
    return C

def tests():
    # K4 with just three spanning-tree edges subdivided: width three, not full subdivision.
    E=[(u,v,2 if u==0 else 1) for u,v in combinations(range(4),2)];P,N=paths(4,E)
    for p,q in combinations(range(N),2):assert solve(4,E,{p,q}) is not None
    rng=random.Random(434344);checks=0
    for _ in range(500):
        n=rng.randrange(2,30);E=[(rng.randrange(v),v,rng.randrange(2,7)) for v in range(1,n)]
        E.extend((u,v,rng.randrange(2,7)) for u,v in (sorted(rng.sample(range(n),2)) for _ in range(n)))
        old=set()
        for u,v in combinations(range(n),2):
            if rng.randrange(5)==0:E.append((u,v,1))
        P,N=paths(n,E);T=set(rng.sample(range(N),2));assert solve(n,E,T) is not None;checks+=1
        # Any number of marked internal vertices, restricted to first spanning-tree edges.
        choices=list(range(n))+[v for p in P[:n-1] for v in p[1:-1]]
        T=set(rng.sample(choices,2*rng.randrange(len(choices)//2+1)));assert solve(n,E,T) is not None;checks+=1
    print('PASS 21 K4 pair cases and',checks,'seeded general-core witnesses')
if __name__=='__main__':tests()
