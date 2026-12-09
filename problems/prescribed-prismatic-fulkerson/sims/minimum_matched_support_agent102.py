"""Exact polynomial minimum nonempty common matched support via weighted matching.
Requires NetworkX (tested with 3.6.1). Costs count layer edges, hence support size.
"""
from itertools import combinations
from random import Random
import networkx as nx

def minimum_support(R,B):
    n=len(R);assert n>=3 and set(R)==set(B)==set(range(n))
    G=nx.Graph();G.add_nodes_from(range(2*n))
    for i,W in enumerate((R,B)):
        G.add_weighted_edges_from((i*n+u,i*n+v,1) for u,v in zip(W,W[1:]+W[:1]))
    G.add_weighted_edges_from((u,n+u,0) for u in R)
    best=None
    for u in R:
        G.remove_edge(u,n+u)
        N=nx.min_weight_matching(G)
        if len(N)==n:
            used={min(a,b) for a,b in N if abs(a-b)==n}
            W=set(R)-used
            assert u in W and len(W)==sum(G[a][b]['weight'] for a,b in N)
            if best is None or len(W)<len(best):best=W
        G.add_edge(u,n+u,weight=0)
        if best is not None and len(best)==2:break
    return best

def matchable(C,W):
    if not W:return True
    if len(W)==len(C):return len(W)%2==0
    start=next(i for i,u in enumerate(C) if u not in W)
    run=0
    for i in range(1,len(C)+1):
        if C[(start+i)%len(C)] in W:run+=1
        else:
            if run%2:return False
            run=0
    return True

def brute(R,B):
    for k in range(2,len(R)+1,2):
        for U in combinations(R,k):
            W=set(U)
            if matchable(R,W) and matchable(B,W):return W
    return None

if __name__=='__main__':
    rng=Random(102)
    for n in (5,7,9,11):
        R=list(range(n))
        for i in range(100):
            B=R[:];rng.shuffle(B)
            W=minimum_support(R,B);V=brute(R,B)
            assert (None if W is None else len(W))==(None if V is None else len(V))
            assert W is None or (matchable(R,W) and matchable(B,W))
    print('400 literal minimum support comparisons PASS')
