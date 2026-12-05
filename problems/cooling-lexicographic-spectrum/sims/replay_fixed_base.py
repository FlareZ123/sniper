#!/usr/bin/env python3
"""Independent finite replay; not a premise of the general theorem.
Dependency: NetworkX. Explicit lexicographic products, propagation bitmasks.
"""
import functools
import itertools
import networkx as nx

def cooling(G):
    G=nx.convert_node_labels_to_integers(G)
    allmask=(1<<len(G))-1
    nei=[(1<<i)|sum(1<<j for j in G[i]) for i in G]
    @functools.lru_cache(None)
    def propagate(U):
        x=U
        while U:
            b=U&-U;U-=b;x|=nei[b.bit_length()-1]
        return x
    @functools.lru_cache(None)
    def play(U):
        if U==allmask:return (0,0)
        V=propagate(U)
        if V==allmask:return (0,1)
        rest=allmask^V;m=c=0
        while rest:
            b=rest&-rest;rest-=b
            mm,cc=play(V|b);m=max(m,1+mm);c=max(c,1+cc)
        return m,c
    return play(0)

def base(n):
    assert n>=6
    word=[2,2]+[1]*(n-6)+[2,2]
    G=nx.Graph();q=len(word)
    for i,w in enumerate(word):
        vertices=[('t',i)]+([('v',i-1)] if i else [])+([('v',i)] if i<q-1 else [])
        if w==1:G.add_edges_from(itertools.combinations(vertices,2))
        else:G.add_edges_from((('c',i),x) for x in vertices)
    return G

if __name__=='__main__':
    inner=[nx.path_graph(i) for i in range(1,5)]
    for n in range(2,6):
        vals=[cooling(nx.lexicographic_product(nx.path_graph(2*n-1),H))[1] for H in inner]
        assert set(vals)==set(range(n,n+2+(n>=3))),(n,vals)
        print(n,vals,flush=True)
    for n in range(6,11):
        G=base(n)
        vals=[cooling(nx.lexicographic_product(G,H)) for H in inner]
        assert vals==[(n,n),(n,n+1),(n+2,n+2),(n+2,n+3)],(n,vals)
        print(n,len(G),nx.diameter(G),vals,flush=True)
    # Compare every inner graph on <=4 vertices, including disconnected ones,
    # for every connected atlas base on 2..5 vertices. Four-class prediction.
    atlas=nx.graph_atlas_g();check=0
    for G in atlas:
        if not (2<=len(G)<=5 and nx.is_connected(G)):continue
        refs=[cooling(nx.lexicographic_product(G,H)) for H in inner]
        for H in atlas:
            if not (1<=len(H)<=4):continue
            md=max(len(H)-1-H.degree(v) for v in H)
            typ=0 if len(H)==1 else 1 if md==0 else 2 if md==1 else 3
            actual=cooling(nx.lexicographic_product(G,H))
            assert actual==refs[typ],(G.edges(),H.edges(),actual,refs[typ]);check+=1
    print('atlas comparisons',check,flush=True)
