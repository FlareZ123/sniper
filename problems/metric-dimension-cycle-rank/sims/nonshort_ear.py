#!/usr/bin/env python3
"""Exact regression of the one-mark nonshort-ear DRS theorem.
Enumerate connected unlabelled simple H of order <=5 (NetworkX graph atlas),
all distinct endpoint pairs, all DRS subsets, and every ear length max(2,D)..D+5.
Distances are recomputed by BFS; no approximation. Also sample connected graphs
and DRS on 6..14 vertices with deterministic seeds.
"""
from itertools import combinations
from random import Random
import networkx as nx

def drs(dist,S):
    s0,*rest=S
    return len({tuple(dist[x][s]-dist[x][s0] for s in rest) for x in dist})==len(dist)

def check(H,dist,S,u,v,L):
    D=dist[u][v]
    delta=[dist[s][v]-dist[s][u] for s in S]
    lo,hi=min(delta),max(delta)
    assert lo<hi and -D<=lo<=hi<=D
    k=max(1,min(L-1,(L+lo+1)//2))
    assert (L-D)<=2*k<=(L+D)
    assert (L+lo)//2<=k<=(L+hi+1)//2
    # Ear vertices are n..n+L-2; x_i=n+i-1
    n=len(H)
    path=[u,*range(n,n+L-1),v]
    G=H.copy(); G.add_edges_from(zip(path,path[1:]))
    dg=dict(nx.all_pairs_shortest_path_length(G))
    for x in H:
        assert all(dg[x][y]==dist[x][y] for y in H)
    for i,x in enumerate(path):
        assert all(dg[x][s]==min(dist[u][s]+i,dist[v][s]+L-i) for s in H)
    assert drs(dg,[*S,path[k]]),(H.edges(),S,u,v,L,k,lo,hi)
    return len(G)

def run():
    stats=[0,0,0,0]
    for H in nx.graph_atlas_g():
        n=len(H)
        if not (2<=n<=5) or not nx.is_connected(H): continue
        d=dict(nx.all_pairs_shortest_path_length(H));stats[0]+=1
        for m in range(2,n+1):
            for S in combinations(range(n),m):
                if not drs(d,S): continue
                stats[1]+=1
                for u,v in combinations(range(n),2):
                    for L in range(max(2,d[u][v]),d[u][v]+6):
                        stats[2]+=1;stats[3]+=check(H,d,S,u,v,L)
    print('atlas connected graphs, DRS sets, ears, vertices checked',stats,flush=True)
    rng=Random(93); stats=[0,0]
    for trial in range(2500):
        n=rng.randrange(6,15)
        H=nx.gnp_random_graph(n,rng.uniform(.15,.75),seed=rng.randrange(2**32))
        # force connected via a random spanning path only if needed
        if not nx.is_connected(H):
            cc=list(nx.connected_components(H));H.add_edges_from((min(a),min(b)) for a,b in zip(cc,cc[1:]))
        d=dict(nx.all_pairs_shortest_path_length(H));S=list(H);rng.shuffle(S)
        for s in S.copy():
            T=[x for x in S if x!=s]
            if len(T)>=2 and drs(d,T): S=T
        u,v=rng.sample(list(H),2);L=max(2,d[u][v])+rng.randrange(10)
        stats[0]+=1;stats[1]+=check(H,d,S,u,v,L)
    print('seeded ears, vertices checked',stats,flush=True)

if __name__=='__main__':run()
