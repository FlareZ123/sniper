#!/usr/bin/env python3
"""One-sided BFS marks plus pure-sink correction (exact DRS certificate)."""
import itertools,random
import networkx as nx


def bfs_marks(G,root,A=(),rng=None):
    h=nx.single_source_shortest_path_length(G,root)
    assert len(h)==len(G) and min(dict(G.degree).values())>=2
    H=nx.Graph();H.add_nodes_from(G)
    H.add_edges_from((x,y) for x,y in G.edges if h[x]==h[y])
    A=set(A)|{root};P=set();R=set();B=set()
    choice=(lambda x:rng.choice(list(x))) if rng else (lambda x:min(x))
    excess=0
    for v in G:
        parents={u for u in G[v] if h[u]+1==h[v]}
        if v!=root:
            assert parents
            excess+=len(parents)-1
            P.update(parents-{choice(parents)})
        if all(h[u]<h[v] for u in G[v]):B.add(v)
    for C in nx.connected_components(H):
        R.update(C-{choice(C)})
    S=A|P|R|B
    c=G.number_of_edges()-len(G)+1
    assert excess+H.number_of_edges()==c
    assert len(S-A)<=c+len(B-(A|P|R))
    return S,(B,P,R,c)


def check(G,S,root):
    d=dict(nx.all_pairs_shortest_path_length(G));seen={}
    for x in G:
        v=tuple(d[x][s]-d[x][root] for s in S)
        assert v not in seen,(x,seen.get(v),S)
        seen[v]=x
        assert any(s!=root and d[root][x]+d[x][s]<=d[root][s]+1 for s in S)


def test():
    from thread_drs121 import Kernel,expand,V
    rng=random.Random(12120261214);atlas=0;good=0;cases=0;vcount=0;new=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or min(dict(G.degree).values())<2:continue
        for r in G:
            b=rng.choice([v for v in G if v!=r]);A={r,b}
            S,(B,P,R,c)=bfs_marks(G,r,A,rng)
            check(G,S,r);atlas+=1;good+=len(S-A)<=c
    # Rooted geodetic construction for arbitrary simple kernels and mixed lengths.
    kernels=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_biconnected(g) and min(dict(g.degree).values())>=3]
    kernels += [nx.random_regular_graph(3,n,seed=i) for n in (10,12,16,20) for i in range(50)]
    for G in kernels:
        if not nx.is_biconnected(G):continue
        r=rng.randrange(len(G));T=nx.bfs_tree(G,r);h=nx.single_source_shortest_path_length(G,r)
        L=rng.choice([3,5,7,9]);edges=[(u,v,L if (u,v) in T.edges or (v,u) in T.edges or h[u]==h[v] else L+1) for u,v in G.edges]
        K=Kernel(len(G),edges);H=expand(K)
        root=V(r);b=rng.choice([v for v in H if v!=root]);A={root,b}
        S,(B,P,R,c)=bfs_marks(H,root,A,rng);assert not B and not P and len(S-A)<=c
        check(H,S,root);cases+=1;vcount+=len(H)
        if nx.girth(G)<5:new+=1
    # Arbitrary mixed lengths: theorem still certifies with its actual budget.
    for _ in range(1000):
        G=rng.choice(kernels)
        if not nx.is_biconnected(G):continue
        K=Kernel(len(G),[(u,v,rng.randrange(1,9)) for u,v in G.edges]);H=expand(K)
        r,b=rng.sample(list(H),2);S,(B,P,R,c)=bfs_marks(H,r,{r,b},rng)
        check(H,S,r);cases+=1;vcount+=len(H)
    print('atlas roots',atlas,'within prescribed-pair budget',good,'subdivisions',cases,'subdivision vertices',vcount,'geodetic short-cycle kernels',new)


if __name__=='__main__':test()
