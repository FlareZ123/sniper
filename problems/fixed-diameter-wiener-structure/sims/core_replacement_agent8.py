"""Finite diagnostics for core replacement; not used by the analytic proof."""
import itertools
import random
from collections import Counter
import networkx as nx


def distances(B):
    return dict(nx.all_pairs_shortest_path_length(B))


def wd(B, weights):
    delta = distances(B)
    return sum(weights[i]*weights[j]*delta[i][j]
               for i,j in itertools.combinations(B,2))


def diameter(B, heights):
    # The attached trees are brooms (a stem followed by a leaf bunch).
    # The diameter is realized across distinct core roots.
    delta = distances(B)
    return max(heights[i]+heights[j]+delta[i][j]
               for i,j in itertools.combinations(B,2))


def star(B, u):
    C = nx.Graph()
    C.add_nodes_from(B)
    C.add_edges_from((u,v) for v in B if v != u)
    return C


def test():
    rng = random.Random(20261202)
    count = Counter()
    for B in nx.graph_atlas_g():
        if len(B)<3 or not nx.is_biconnected(B):
            continue
        delta = distances(B)
        db = nx.diameter(B)
        for trial in range(32):
            h = {v:rng.randrange(4) for v in B}
            w = {v:1 if not h[v] else h[v]+rng.randrange(1,8) for v in B}
            d = diameter(B,h)
            before = wd(B,w)
            v = max(h,key=h.get)
            if 2*h[v]>=d:
                C=nx.bfs_tree(B,v).to_undirected()
                assert diameter(C,h)==d and wd(C,w)>before
                count['high_attachment']+=1
                continue
            if db>2:
                continue
            u=min(w,key=w.get)
            if d%2==0:
                C=star(B,u)
                assert wd(C,w)>before and diameter(C,h)<=d
                count['even_core_diam2']+=1
                count['even_tree_diameter_repair']+=diameter(C,h)<d
                continue
            r=d//2
            T={v for v in B if h[v]==r}
            assert T and all(B.has_edge(i,j) for i,j in itertools.combinations(T,2))
            short=set(B)-T
            if all(any(B.has_edge(v,t) for t in T) for v in short):
                C=nx.Graph()
                C.add_nodes_from(B)
                C.add_edges_from(itertools.combinations(T,2))
                C.add_edges_from((v,min(t for t in T if B.has_edge(v,t))) for v in short)
                assert diameter(C,h)==d and wd(C,w)>=before
                count['odd_dominating_clique']+=1
            else:
                H=B.copy()
                H.remove_edges_from(itertools.combinations(T,2))
                assert nx.is_connected(H)
                C=star(B,u)
                C.add_edges_from(itertools.combinations(T,2))
                assert wd(C,w)>=before and diameter(C,h)<=d
                assert diameter(C,h)==d or len(T)==1
                count['odd_nondominating_clique']+=1
                count['odd_tree_diameter_repair']+=diameter(C,h)<d
        # All choices of the sole attachment-free root for diameter four.
        for u in B:
            h={v:int(v!=u) for v in B}
            if diameter(B,h)!=4:
                continue
            for _ in range(3):
                w={v:1 if v==u else rng.randrange(2,12) for v in B}
                C=star(B,u)
                assert wd(C,w)>wd(B,w) and diameter(C,h)<=4
                count['d4_one_bare_root']+=1
    print(dict(sorted(count.items())))


if __name__=='__main__':
    test()
