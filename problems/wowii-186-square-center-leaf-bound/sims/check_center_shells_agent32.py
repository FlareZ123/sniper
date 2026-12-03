#!/usr/bin/env python3
"""Independent exact finite diagnostics for eccentricity sublevel shells.
Requires Python 3 and networkx. The general theorem is proved analytically.
"""
import itertools
import random
from collections import Counter
import networkx as nx

EDGES=[(0,1),(0,4),(0,6),(1,2),(1,3),(2,3),(2,10),(3,7),
       (4,6),(4,12),(5,7),(5,8),(5,11),(6,9),(8,11),(11,12)]

def bipartite_order(G):
    V=list(G)
    for k in range(len(V),0,-1):
        for U in itertools.combinations(V,k):
            if nx.is_bipartite(G.subgraph(U)):
                return k
    raise AssertionError

def gamma_c(G):
    V=set(G)
    for k in range(1,len(V)+1):
        for U in itertools.combinations(V,k):
            if nx.is_connected(G.subgraph(U)) and V==set(U).union(*(set(G[u]) for u in U)):
                return k
    raise AssertionError

def metric(G):
    dist=dict(nx.all_pairs_shortest_path_length(G))
    ecc={u:max(d.values()) for u,d in dist.items()}
    return dist,ecc

def shell(G,dist,S):
    depth={v:min(dist[v][s] for s in S) for v in G}
    e=max(depth.values())
    q=sum(i>=2 for i in depth.values())
    return depth,e,q

def check_sublevels(G, counts):
    dist,ecc=metric(G)
    for R in sorted(set(ecc.values())):
        S={u for u in G if ecc[u]<=R}
        depth,e,q=shell(G,dist,S)
        assert q>=max(0,2*e-3),(G.edges,R,S,depth)
        counts['sublevels']+=1
        counts['sharp nontrivial']+=e>=2 and q==2*e-3
    r=min(ecc.values())
    S={u for u in G if ecc[u]<=r+r%2}
    d,e,q=shell(G,dist,S)
    a=len(set().union(*(set(G[s]) for s in S)))+2*e
    H=nx.power(G,2)
    b=len(set().union(*(set(H[s]) for s in S)))+2*((e+1)//2)
    mix=len(set().union(*(set(G[s]) for s in S)))+2*((e+1)//2)
    assert a<=len(G)+3
    assert b<=len(G)+3
    assert mix<=len(G)+2
    if b==len(G)+3:
        assert e==3 and sum(i==3 for i in d.values())==1
        assert all(any(v!=u and dist[u][v]<=2 for v in S) for u in S)
    counts['graphs']+=1
    return a,b,mix

def main():
    counts=Counter()
    G=nx.Graph(EDGES)
    d,ec=metric(G)
    assert sorted(u for u in G if ec[u]<=4)==[0,1,2,3,4,6]
    assert bipartite_order(G)==10 and gamma_c(G)==8
    assert check_sublevels(G,counts)==(16,16,14)
    print('Independent n=13 witness: b=10, gamma_c=8, RHS_G=RHS_square=16, L+b=15')
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=2 and nx.is_connected(G)]
    for G in atlas:
        a,b,mix=check_sublevels(G,counts)
        lhs=len(G)-gamma_c(G)+bipartite_order(G) if len(G)>=3 else 4
        assert max(a,b)<=lhs+1 and mix<=lhs
    print('Exact connected atlas graphs with bipartite order and CDS:',len(atlas))
    rng=random.Random(186032)
    for n in range(8,41):
        for i in range(60):
            G=nx.random_labeled_tree(n,seed=rng.randrange(2**32))
            p=rng.choice([.0,.01,.03,.08,.2,.4])
            for u,v in itertools.combinations(G,2):
                if rng.random()<p: G.add_edge(u,v)
            check_sublevels(G,counts)
    for n in range(3,121):
        for G in (nx.path_graph(n),nx.cycle_graph(n)):
            check_sublevels(G,counts)
    for e in range(2,31):
        G=nx.cycle_graph(4*e+1)
        G.add_edges_from((i,4*e+1+i) for i in range(2*e-2))
        dist,ec=metric(G);R=min(ec.values());assert R==2*e
        S={u for u in G if ec[u]<=R}
        dep,actual,q=shell(G,dist,S)
        assert actual==e and q==2*e-3
        assert check_sublevels(G,counts)[0]==len(G)+3
    print('PASS:',dict(counts))
if __name__=='__main__': main()
