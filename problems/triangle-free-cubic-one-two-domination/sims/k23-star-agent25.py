#!/usr/bin/env python3
"""Replay local K2,3 table, star partition DP and cubic host checks.
Python 3, networkx, scipy; no -O. MILP is a diagnostic only."""
from itertools import product,combinations
from functools import lru_cache
import random,networkx as nx

def local_table():
    E=[(i,j) for i in range(2) for j in range(2,5)]
    adj=[[] for _ in range(5)]
    for i,j in E:adj[i].append(j);adj[j].append(i)
    for p,e in product(range(8),repeat=2):
        q=[]
        for x in range(4):
            t=x|(p<<2)
            if all(sum(t>>w&1 for w in adj[v])+(e>>(v-2)&1 if v>=2 else 0)<=1+(t>>v&1) for v in range(5)):q.append(t)
        z=max((t.bit_count() for t in q),default=-1)
        assert z<=2
        assert (z==2)==(p.bit_count()==1 and e&~p==0)
        if p.bit_count()==1:assert z>=1
        if p==0:assert z==(1 if e==0 else 0)

def sigma(N,E):
    adj=[set()for _ in range(N)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    opts=[set([(1<<v,1)])for v in range(N)]
    for v in range(N):
        for d in range(1,len(adj[v])+1):
            for ls in combinations(adj[v],d):
                s=(1<<v)|sum(1<<w for w in ls)
                for w in (v,*ls):opts[w].add((s,int(d!=1)))
    @lru_cache(None)
    def dp(m):
        if not m:return 0
        v=(m&-m).bit_length()-1
        return min(c+dp(m^s) for s,c in opts[v] if m&s==s)
    return dp((1<<N)-1)

def expand(N,E):
    ports=[iter(range(5*v+2,5*v+5)) for v in range(N)]
    G=nx.Graph();G.add_nodes_from(range(5*N))
    for v in range(N):G.add_edges_from((5*v+a,5*v+b) for a in range(2) for b in range(2,5))
    G.add_edges_from((next(ports[u]),next(ports[v])) for u,v in E)
    assert all(d==3 for _,d in G.degree())
    assert sum(nx.triangles(G).values())==0
    return G

def milp_gamma(G):
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    from scipy.sparse import lil_matrix
    N=len(G); A=lil_matrix((N,N))
    for v in G:
        A[v,v]=-1
        for w in G[v]:A[v,w]=1
    r=milp(-np.ones(N),integrality=np.ones(N),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),-np.inf,1))
    assert r.success,r.message
    t=[int(round(x)) for x in r.x];assert all(sum(t[w] for w in G[v])<=1+t[v] for v in G)
    return N-sum(t)

def lobe(E,center,N,simple=False):
    if simple:
        E.extend([(N+i,N+j)for i,j in combinations(range(4),2) if (i,j)!=(0,1)])
        E.extend([(N,N+4),(N+1,N+4),(center,N+4)])
        return N+5
    E.extend([(center,N),(N,N+1),(N,N+2),(N+1,N+2),(N+1,N+2)])
    return N+3

def two_centers(simple=False):
    E=[(0,1)];N=2
    for v in (0,0,1,1):N=lobe(E,v,N,simple)
    return N,E

def random_cubic(N,rng):
    stubs=[v for v in range(N) for _ in range(3)]
    while True:
        rng.shuffle(stubs);E=list(zip(stubs[::2],stubs[1::2]))
        if all(u!=v for u,v in E):return E

def verify_assignment(N,E):
    G=nx.Graph();G.add_nodes_from(range(N));G.add_edges_from(E)
    def matching(H):return len(nx.max_weight_matching(H,maxcardinality=True))
    nu=matching(G)
    D=set(v for v in G if matching(G.subgraph(set(G)-{v}))==nu)
    A=set(w for v in D for w in G[v])-D
    comps=list(nx.connected_components(G.subgraph(D)));idx={v:i for i,C in enumerate(comps)for v in C}
    B=[[]for _ in comps]
    for u,v in E:
        if v in A:u,v=v,u
        if u in A and v in D:B[idx[v]].append(u)
    assert all(len(C)%2 for C in comps) and all(len(b)%2 for b in B)
    assert len(comps)-len(A)==N-2*nu
    A=sorted(A);best=None
    for f in product(*(set(b)for b in B)):
        ls=[f.count(a)for a in A]
        if 0 in ls:continue
        cost=sum(x>=2 for x in ls)
        if best is None or cost<best[0]:best=(cost,f,ls)
    assert best is not None
    cost,f,ls=best;k1,k2,k3=(ls.count(i)for i in (1,2,3));z=3*len(A)-sum(map(len,B));q=sum((len(b)-3)//2 for b in B if len(b)>=3)
    assert k2<=z+2*k1+2*k3+2*q,(N,E,cost,k1,k2,k3,z,q)
    assert 7*cost<=N
    if len(set(map(frozenset,E)))==len(E):assert 10*cost<=N
    return cost

if __name__=='__main__':
    local_table()
    print('PASS 64 local boundary conditions')
    for simple in (False,True):
        N,E=two_centers(simple);s=sigma(N,E);g=milp_gamma(expand(N,E))
        print('two-centers',simple,'host N',N,'sigma',s,'gamma',g,'assignment',verify_assignment(N,E),flush=True)
        assert s==2 and g==3*N+s
    rng=random.Random(582233)
    for N in (2,4,6,8,10,12,14,16,18,20):
        for rep in range(30):
            E=random_cubic(N,rng);s=sigma(N,E);cost=verify_assignment(N,E)
            assert s<=cost and 7*s<=N
            if N<=10 and rep<4:assert milp_gamma(expand(N,E))==3*N+s
    print('PASS 300 random multigraphs and 20 independent MILP optima (plus two examples)')
