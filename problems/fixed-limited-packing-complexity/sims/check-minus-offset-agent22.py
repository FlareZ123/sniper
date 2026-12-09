#!/usr/bin/env python3
"""Independent graph-level checks of the diameter-three minus-domination gap.
Requires numpy, scipy >=1.9, networkx for the optional MILP regression.
All exact bounds are proved in the companion manuscript, not inferred from MILP.
"""
import argparse
from itertools import product, combinations
from random import Random
import numpy as np
import networkx as nx
from scipy.optimize import milp, Bounds, LinearConstraint
from scipy.sparse import lil_matrix

def min_cover(sets,m):
    U=set(range(m));n=len(sets)
    for t in range(n+1):
        for c in combinations(range(n),t):
            if set().union(*(sets[i] for i in c))==U:return c
    raise ValueError('uncovered element')

def graph_offset(sets,m,k):
    n=len(sets);assert 0<=k<=n and n>=1 and m>=1
    p=n+m-k
    h=0;xs=list(range(1,n+1));ps=list(range(n+1,n+p+1));K=[h]+xs+ps
    ys=list(range(len(K),len(K)+n));zs=list(range(len(K)+n,len(K)+n+m));L=list(range(len(K)+n+m,len(K)+n+m+p+1))
    H=nx.Graph();H.add_nodes_from(range(len(K)+n+m+p+1));H.add_edges_from(combinations(K,2))
    H.add_edges_from((y,v) for y,x in zip(ys,xs) for v in (h,ps[0],x))
    H.add_edges_from((z,h) for z in zs)
    H.add_edges_from((xs[i],zs[e]) for i,S in enumerate(sets) for e in S)
    H.add_edges_from(zip([h]+ps,L))
    return H,(h,xs,ps,ys,zs,L)

def graph_agent51(sets,m):
    n=len(sets);H=nx.Graph();h=n+m;r=h+1;H.add_nodes_from(range(r+1));H.add_edges_from(combinations(range(n),2));H.add_edges_from((h,v) for v in range(h));H.add_edge(h,r)
    H.add_edges_from((i,n+e) for i,S in enumerate(sets) for e in S)
    P=0
    for root,num in [(i,max(1,len(S))) for i,S in enumerate(sets)]+[(h,m)]:
        for j in range(num):
            a=len(H);b=a+1;H.add_edges_from([(root,a),(a,b)]);P+=1
    return H,P+1-m

def graph_affine(G,L=1,extra=0,leaves=1):
    n=len(G);p=n*L+n+extra;h=0;xs=list(range(1,n+1));ps=list(range(n+1,n+p+1));K=[h]+xs+ps
    H=nx.Graph();H.add_nodes_from(K);H.add_edges_from(combinations(K,2));E=[]
    for v in range(n):
        for j in range(L):
            q=len(H);E.append(q);H.add_edge(q,h);H.add_edges_from((q,xs[w]) for w in set(G[v])|{v})
    for v in [h]+ps:
        for j in range(leaves):H.add_edge(v,len(H))
    return H,p+1-n*L

def max_neighborhood_order(G):
    H=G.copy()
    while H:
        N={v:set(H[v])|{v} for v in H}
        v=next((v for v in H if any(all(N[w]<=N[u] for w in N[v]) for u in N[v])),None)
        if v is None:return False
        H.remove_node(v)
    return True

def optimize(G):
    n=len(G);assert set(G)==set(range(n));A=lil_matrix((n,n),dtype=float)
    for v in G:
        A[v,v]=1
        for w in G[v]:A[v,w]=1
    res=milp(np.ones(n),integrality=np.ones(n),bounds=Bounds(-np.ones(n),np.ones(n)),constraints=LinearConstraint(A.tocsc(),np.ones(n),np.full(n,np.inf)),options={'mip_rel_gap':0.0,'time_limit':15})
    if res.status!=0:raise RuntimeError(('MILP not optimal',res.status,res.message))
    f=np.rint(res.x).astype(int);assert all(-1<=x<=1 for x in f);assert all(f[v]+sum(f[w] for w in G[v])>=1 for v in G);assert abs(sum(f)-res.fun)<1e-5
    return int(sum(f)),f

def brute(G):
    return min(sum(f) for f in product((-1,0,1),repeat=len(G)) if all(f[v]+sum(f[w] for w in G[v])>=1 for v in G))

def check(seed=2201,samples=60):
    rng=Random(seed);cnt=0;orig=0
    for i in range(samples):
        n=rng.randrange(1,6);m=rng.randrange(1,7);S=[{e for e in range(m) if rng.random()<0.45} for j in range(n)]
        for e in range(m):
            if not any(e in A for A in S):S[rng.randrange(n)].add(e)
        tau=len(min_cover(S,m))
        for k in sorted({0,tau-1,tau,min(n,tau+1),n}):
            H,parts=graph_offset(S,m,k);assert nx.is_chordal(H) and nx.diameter(H)==3 and max_neighborhood_order(H)
            opt,f=optimize(H);assert opt==1+max(0,tau-k),(S,m,k,opt,tau)
            h,xs,ps,ys,zs,L=parts;C={i for i,x in enumerate(xs) if f[x]==1};U=set(range(m))-set().union(*(S[j] for j in C));C.update(next(i for i,A in enumerate(S) if e in A) for e in U)
            assert len(C)<=opt-1+k and set().union(*(S[j] for j in C))==set(range(m));cnt+=1
        if i<20:
            G,B=graph_agent51(S,m);assert nx.is_chordal(G) and nx.diameter(G)<=5 and max_neighborhood_order(G)
            opt,_=optimize(G);assert opt==B+tau;orig+=1
    # Arbitrary input graph: compare small exact ternary enumeration to two
    # constructions, including Director's original L=2n+1, P=nL+n+1, two leaves.
    cnt2=0
    for i in range(25):
        n=rng.randrange(1,6);G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32));a=brute(G)
        for L,extra,leaves in [(1,0,1),(2*n+1,1,2)] if i<5 else [(1,0,1)]:
            H,B=graph_affine(G,L,extra,leaves);assert nx.is_chordal(H) and nx.diameter(H)==3 and max_neighborhood_order(H)
            b,_=optimize(H);assert b==a+B,(list(G.edges()),L,a,b,B);cnt2+=1
    print('PASS offset graph MILP checks',cnt,'Agent51 Set Cover checks',orig,'affine graph checks',cnt2,'seed',seed,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=2201);ap.add_argument('--samples',type=int,default=60);a=ap.parse_args();check(a.seed,a.samples)
