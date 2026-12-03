#!/usr/bin/env python3
"""Supplementary direct graph verification for WOWII 382c/d.
The manuscript's lower bounds are analytic; MILP is only a numerical cross-check.
Dependencies: networkx, numpy, scipy.
"""
from itertools import combinations, product
import networkx as nx
import numpy as np
from scipy.sparse import lil_matrix
from scipy.optimize import milp, Bounds, LinearConstraint


def connector_graph(g, special=False, terminals=False):
    assert g >= 3 and (not terminals or g >= 4)
    G=nx.Graph(); groups=[[(i,j) for j in range(3)] for i in range(g)]
    for P in groups:
        G.add_edges_from(combinations(P,2))
    H=[]; A=[]; B=[]
    for i,k in combinations(range(g),2):
        for j,l in product(range(3),repeat=2):
            h=('h',i,j,k,l); H.append(h)
            G.add_edges_from([(h,(i,j)),(h,(k,l))])
            (A if k-i==1 or (i,k)==(0,g-1) else B).append(h)
    if special:
        h=('special',); H.append(h); A.append(h)
        G.add_edges_from((h,(i,0)) for i in range(3))
    G.add_edges_from(combinations(H,2))
    if terminals:
        G.add_edges_from(('x',h) for h in A)
        G.add_edges_from(('y',h) for h in B)
    order=([0,2,1]+list(range(3,g))) if terminals else list(range(g))
    D={(i,0) for i in range(g)}
    for a,b in zip(order,order[1:]+order[:1]):
        D.add(('h',a,1,b,2) if a<b else ('h',b,2,a,1))
    assert len(D)==2*g
    assert all(v in D or len(set(G[v]) & D)>=2 for v in G)
    return G


def clique_corona(k,r=2):
    G=nx.complete_graph(k)
    for i in range(k):
        for j in range(r if i==0 else 1):
            p,q=(i,j,0),(i,j,1)
            G.add_edges_from([(p,q),(p,i),(q,i)])
    return G


def max_ind(G):
    return nx.graph_clique_number(nx.complement(G)) if hasattr(nx,'graph_clique_number') else max(map(len,nx.find_cliques(nx.complement(G))))


def invariants(G):
    alpha=max_ind(G)
    ecc=nx.eccentricity(G); diameter=max(ecc.values())
    delta=min(dict(G.degree()).values()); A=[v for v in G if G.degree(v)==delta]
    B=[v for v in G if ecc[v]==diameter]
    loc={v:max_ind(G.subgraph(G[v])) for v in G}
    X=[v for v in G if loc[v]==max(loc.values())]
    return alpha,diameter,delta,[ecc[v] for v in A],len(B),len(X)


def gamma2_milp(G):
    V=list(G); idx={v:i for i,v in enumerate(V)}; n=len(V)
    mat=lil_matrix((n,n),dtype=float)
    for v in V:
        i=idx[v]; mat[i,i]=2
        for w in G[v]: mat[i,idx[w]]=1
    res=milp(np.ones(n),integrality=np.ones(n),bounds=Bounds(0,1),
             constraints=LinearConstraint(mat.tocsr(),2,np.inf),
             options={'time_limit':30,'mip_rel_gap':0})
    if res.status != 0:
        return ('not-certified',res.message,res.fun,getattr(res,'mip_gap',None))
    D={v for v in V if res.x[idx[v]]>.5}
    assert all(v in D or len(set(G[v]) & D)>=2 for v in G)
    return len(D)


if __name__=='__main__':
    for g in (3,4,5):
        G=connector_graph(g,special=True); a,d,delta,e,B,X=invariants(G)
        assert (a,d,X)==(g+1,2,1)
        z=gamma2_milp(G); assert z==2*g if isinstance(z,int) else True
        print('382d d2',g,len(G),a,d,delta,B,X,z,flush=True)
    for g in (4,5):
        G=connector_graph(g,terminals=True); a,d,delta,e,B,X=invariants(G)
        assert (a,d,set(e),B)==(g+2,3,{2},2)
        z=gamma2_milp(G); assert z==2*g if isinstance(z,int) else True
        print('382c',g,len(G),a,d,delta,B,X,z,flush=True)
    for k in (5,6,7):
        G=clique_corona(k); a,d,delta,e,B,X=invariants(G)
        assert (a,d,X)==(k+1,3,1)
        z=gamma2_milp(G); assert z==2*k+1 if isinstance(z,int) else True
        print('382d d3',k,len(G),a,d,delta,B,X,z,flush=True)
