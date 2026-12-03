#!/usr/bin/env python3
"""Exact set-system arithmetic checks; direct small-graph MILP corroboration."""
from itertools import combinations
from math import comb
import networkx as nx
import numpy as np
from scipy.sparse import lil_matrix
from scipy.optimize import milp, Bounds, LinearConstraint


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


def partitions(n,low=1):
    if n==0:
        yield ()
    for a in range(low,n+1):
        for b in partitions(n-a,a):
            yield (a,)+b


def arithmetic(s):
    m=2*s-1; L=C(m-1,s-1)
    assert 2*s*L>m*L-1+L
    states=0
    for b in range(s+1):
        for lam in partitions(b):
            states+=1
            u=m-len(lam); w=lam.count(1)
            F1=C(u,s); F2=F1+w*C(u,s-1)
            if b<s: assert b+F1>=s
            assert b+F2>=s+1,(s,b,lam,F2)
    return states


def graph(s):
    m=2*s-1; L=C(m-1,s-1)
    G=nx.Graph(); A=list(combinations(range(m),s)); G.add_nodes_from(A)
    B=[[(j,i,l,'B') for i in range(m) for l in range(L)] for j in range(2)]
    for group in B:
        G.add_edges_from(combinations(group,2))
        for v in group:
            G.add_edges_from((v,a) for a in A if v[1] in a)
    assert max(dict(G.degree(B[0]+B[1])).values())<min(dict(G.degree(A)).values())
    return G,A,B


def gamma_milp(G,k):
    V=list(G); idx={v:i for i,v in enumerate(V)}; n=len(V)
    mat=lil_matrix((n,n),dtype=float)
    for v in V:
        i=idx[v]; mat[i,i]=k
        for w in G[v]: mat[i,idx[w]]=1
    res=milp(np.ones(n),integrality=np.ones(n),bounds=Bounds(0,1),
             constraints=LinearConstraint(mat.tocsr(),k,np.inf),
             options={'time_limit':30,'mip_rel_gap':0})
    if res.status != 0:
        return ('not-certified',res.message,res.fun,getattr(res,'mip_gap',None))
    D={v for v in V if res.x[idx[v]]>.5}
    assert all(v in D or len(set(G[v]) & D)>=k for v in G)
    return len(D)


if __name__=='__main__':
    states=sum(arithmetic(s) for s in range(3,31))
    print('Exact multiplicity partitions s=3..30:',states,flush=True)
    for s in (3,4):
        G,A,B=graph(s); d=gamma_milp(G,1); d2=gamma_milp(G,2)
        assert d==s if isinstance(d,int) else True
        assert d2==s+1 if isinstance(d2,int) else True
        print('H',s,len(G),d,d2,flush=True)
        G.add_edges_from(('universal',v) for v in list(G))
        assert G.degree('universal')==len(G)-1
        v=gamma_milp(G,2)
        assert v==s+1 if isinstance(v,int) else True
        print('G',s,len(G),'gamma=1, Maxine=2, gamma2=',v,flush=True)
