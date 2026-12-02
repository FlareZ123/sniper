#!/usr/bin/env python3
"""Exact cover encoding and balanced endpoint pads: independent MILP replay."""
from itertools import combinations
import networkx as nx
import pathlib, sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[2]/"certified-domination-critical"/"sims"))
from extremal_stable_gap_agent35 import optimum

def tau(G):
    V=list(G)
    for k in range(len(V)+1):
        for X in combinations(V,k):
            X=set(X)
            if all(u in X or v in X for u,v in G.edges()):return k

def encode(Q,girth=3):
    assert nx.is_connected(Q) and len(Q)>=2
    planar,embedding=nx.check_planarity(Q);assert planar
    H=nx.Graph(); color={}; ports={}; tails=[];K=0
    for v in Q:
        nbr=list(embedding.neighbors_cw_order(v));d=len(nbr)
        path=list(range(len(H),len(H)+3*(d+1)))
        H.add_nodes_from(path);H.add_edges_from(zip(path,path[1:]))
        color.update({w:i%2 for i,w in enumerate(path)})
        ports.update({(v,w):path[3*i] for i,w in enumerate(nbr)})
        tails.append(path[-2]);K+=d+1
    for u,v in Q.edges():
        x,y=ports[u,v],ports[v,u]
        h=max(0,(girth-2+2)//3)
        while h%2 != (color[x]^color[y]):h+=1
        K+=h
        path=[x]+list(range(len(H),len(H)+3*h+1))+[y]
        H.add_nodes_from(path);H.add_edges_from(zip(path,path[1:]))
        for i,w in enumerate(path[1:-1],1):color[w]=color[x]^(i%2)
    assert all(color[u]!=color[v] for u,v in H.edges())
    return H,color,K,tails[0]

def forced_chain(r):
    assert r>=1
    H=nx.path_graph(r)
    H.add_edges_from((v,r+v) for v in range(r))
    return H

def calibrate(H,color,port,target):
    a=min(sum(c==0 for c in color.values()),sum(c==1 for c in color.values()))
    r=a-target
    assert r>=0
    J=H.copy()
    if r:
        Q=forced_chain(r)
        offset=len(J);J=nx.disjoint_union(J,Q);J.add_edge(port,offset)
    C=nx.bipartite.color(J)
    assert min(sum(v==0 for v in C.values()),sum(v==1 for v in C.values()))==a+r
    return J,r

def main():
    for r in range(1,7):
        H=forced_chain(r);assert nx.is_tree(H) and nx.is_bipartite(H)
        assert optimum(H)==2*r and max(dict(H.degree()).values())<=3
    cases=0;padded=0
    for Q in nx.graph_atlas_g():
        if not (2<=len(Q)<=4) or not nx.is_connected(Q) or not nx.check_planarity(Q)[0]:continue
        H,color,K,port=encode(Q,3 if cases%2 else 8)
        t=tau(Q)
        assert nx.check_planarity(H)[0] and nx.is_bipartite(H) and max(dict(H.degree()).values())<=3
        assert optimum(H,False)==K+t and optimum(H)==K+t
        for k in {t,max(0,t-1),t+1}:
            G,shift=calibrate(H,color,port,K+k)
            assert nx.check_planarity(G)[0] and nx.is_bipartite(G) and max(dict(G.degree()).values())<=3
            a=min(len(S) for S in nx.bipartite.sets(G))
            c=optimum(G)
            assert c-a==t-k,(len(Q),K,k,t,c,a,shift)
            padded+=1
        cases+=1
        print('source',len(Q),len(H),'PASS',flush=True)
    print('PASS',cases,'cover encodings,',padded,'calibrated endpoints, six forced-chain pads')

if __name__=='__main__':main()
