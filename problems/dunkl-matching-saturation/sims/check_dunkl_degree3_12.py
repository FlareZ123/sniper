"""Finite diagnostics for the degree-three characterization and contraction lemma."""
from itertools import combinations
from math import comb
import random
import networkx as nx
from check_dunkl_join12 import rank

PRISM=nx.circular_ladder_graph(3)

def contract(G,u,v):
    H=nx.contracted_nodes(G,u,v,self_loops=False)
    return nx.Graph(H)

def good_graph(G,u,v):
    R=G.copy();R.remove_nodes_from([u,v]);A=set(G[u])-{v};B=set(G[v])-{u}
    good=R.copy()
    for x,y in R.edges():
        if not any(a!=b for a in A-{x,y} for b in B-{x,y}):
            good.remove_edge(x,y)
    return R,good

def kconn(G,k):
    return len(G)>k and all(nx.is_connected(G.subgraph(set(G)-set(S))) for S in combinations(G,k-1))

def main():
    ranks=graphs=edges=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n not in (6,7):continue
        three=kconn(G,3)
        prism=n==6 and nx.is_isomorphic(G,PRISM)
        if not three:continue
        graphs+=1
        E={tuple(sorted(e)) for e in G.edges()}
        want=comb(n,3)-comb(n,2)-(1 if prism else 0)
        for p in (2,3,5,7):
            got=rank(n,3,E,p)
            assert got==want,(n,list(E),p,want,got)
            ranks+=1
        eligible=[]
        for u,v in G.edges():
            H=contract(G,u,v)
            if not kconn(H,3):continue
            R,Q=good_graph(G,u,v)
            assert kconn(R,2)
            assert nx.is_connected(Q) or prism,(n,list(E),u,v)
            edges+=1
            eligible.append(H)
        assert eligible
        if n==7:assert any(not nx.is_isomorphic(H,PRISM) for H in eligible)
    print('atlas 3-connected graphs',graphs,'rank checks',ranks,'contractible edges',edges)
    rng=random.Random(12); count=0
    for n in range(8,15):
        for _ in range(80):
            G=nx.gnp_random_graph(n,rng.uniform(.25,.9),seed=rng.randrange(1<<32))
            if not kconn(G,3):continue
            for u,v in G.edges():
                R,Q=good_graph(G,u,v)
                if kconn(R,2):
                    assert nx.is_connected(Q),(n,list(G.edges()),u,v)
                    count+=1
    print('random contractible edges',count)

if __name__=='__main__':main()
