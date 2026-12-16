"""Finite diagnostics for the diameter-four bipartite comparison lemma."""
from collections import Counter
from itertools import combinations
from math import sqrt
from random import Random
import networkx as nx


def test(G, rng, counts):
    n = len(G)
    D = dict(nx.all_pairs_shortest_path_length(G))
    W = sum(D[x][y] for x,y in combinations(G,2))
    color = nx.bipartite.color(G)
    mu = G.number_of_edges()-n+1
    for col in (0,1):
        A = {x for x in G if color[x]==col}
        B = set(G)-A
        a,b = len(A),len(B)
        pa = sum(D[x][y]==2 for x,y in combinations(A,2))
        pb = sum(D[x][y]==2 for x,y in combinations(B,2))
        far_b = b*(b-1)//2-pb
        assert 4*n*(n-1)//2-W == a*b+2*G.number_of_edges()+2*(pa+pb)
        t = sum(G.degree(x)>=2 for x in A)
        assert 2*pa+a+1e-8 >= (a+(sqrt(2)-1)*t)**2/b
        for x in A:
            M=set(G[x])
            f={y:rng.choice(sorted((set(G[y])&M) or set(G[y]))) for y in A-{x}}
            C=nx.Graph()
            C.add_nodes_from(G)
            C.add_edges_from((x,z) for z in B)
            C.add_edges_from(f.items())
            assert nx.is_tree(C) and nx.diameter(C)<=4
            E=dict(nx.all_pairs_shortest_path_length(C))
            V=sum(E[y][z] for y,z in combinations(G,2))
            far_a=sum(D[x][y]==4 for y in A-{x})
            split=sum(D[y][z]==2 and f[y]!=f[z] for y,z in combinations(A-{x},2))
            assert split>=far_a
            assert V-W == 2*(mu+split-far_a-far_b)
            assert V-W >= 2*(mu-far_b)
            counts['center_assignments']+=1
            counts['cyclic_strict_guarantees']+=mu>far_b
        counts['oriented_bipartitions']+=1


def main():
    rng=Random(20261202)
    counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>1 and nx.is_connected(G) and nx.is_bipartite(G) and nx.diameter(G)<=4:
            test(G,rng,counts)
            counts['atlas_graphs']+=1
    for _ in range(1500):
        a=rng.randrange(2,20); b=rng.randrange(2,12)
        G=nx.bipartite.random_graph(a,b,rng.uniform(.15,.8),seed=rng.randrange(2**32))
        if nx.is_connected(G) and nx.diameter(G)<=4:
            test(G,rng,counts)
            counts['random_graphs']+=1
    print(dict(counts))


if __name__=='__main__':
    main()
