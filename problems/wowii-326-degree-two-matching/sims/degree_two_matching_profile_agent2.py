#!/usr/bin/env python3
"""Exact degree-two matching compression and well-total-domination extremizers."""
from itertools import combinations, combinations_with_replacement
import networkx as nx


def td_sizes(g):
    g=nx.convert_node_labels_to_integers(g)
    n=len(g)
    N=[sum(1<<v for v in g[u]) for u in g]
    result=set()
    for mask in range(1,1<<n):
        if all(x&mask for x in N):
            witnesses=0
            for x in N:
                s=x&mask
                if not s&(s-1):
                    witnesses|=s
            if witnesses==mask:
                result.add(mask.bit_count())
    return result


def matching(g):
    return len(nx.max_weight_matching(g,maxcardinality=True))


def compress(g):
    S={v for v in g if g.degree(v)==2}
    R=set(g)-S
    assert R
    F=nx.Graph(g.subgraph(R))
    M=e=0
    for i,P in enumerate(nx.connected_components(g.subgraph(S))):
        r=len(P)
        X=set().union(*(set(g[v])-S for v in P))
        assert 1<=len(X)<=2
        M+=r//2
        e+=1-r%2
        if r%2:
            F.add_edges_from((("p",i),v) for v in X)
        elif len(X)==2:
            F.add_edge(*X)
    assert nx.is_connected(F)
    return M,e,F,g.subgraph(S).number_of_edges()


def bouquet(cycles,leaves):
    G=nx.Graph()
    G.add_node(0)
    for c in cycles:
        V=[0]+list(range(len(G),len(G)+c-1))
        nx.add_cycle(G,V)
    for _ in range(leaves):
        G.add_edge(0,len(G))
    return G


def is_wtd_bouquet(cycles,leaves):
    if not cycles:
        return True
    if all(c%2==0 for c in cycles):
        return leaves>0 and (all(c==4 for c in cycles) or len(cycles)==1 and cycles[0] in (6,10))
    assert len(cycles)==2 and all(c%2 for c in cycles) and not leaves
    return tuple(cycles)==(5,5)


def classify_deficit_two(g):
    if max(dict(g.degree()).values())<=2:
        assert nx.is_isomorphic(g,nx.path_graph(len(g)))
        assert len(g)%2 or len(g)==2
        return len(g) in (2,3,7)
    R=[v for v in g if g.degree(v)>=3]
    assert len(R)==1
    root=R[0]
    H=g.copy();H.remove_node(root)
    cycles=[];leaves=0
    for C in nx.connected_components(H):
        if len(C)==1:
            leaves+=1
        else:
            assert len(set(g[root])&C)==2
            cycles.append(len(C)+1)
    return is_wtd_bouquet(sorted(cycles),leaves)


def main():
    graphs=near=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):
            continue
        if all(d==2 for _,d in g.degree()):
            continue
        m,e,F,m2=compress(g)
        mu=matching(g)
        assert mu==m+matching(F)
        assert 2*mu-m2==2*matching(F)+e>=2
        graphs+=1
        if 2*mu-m2==2:
            assert (len(td_sizes(g))==1)==classify_deficit_two(g)
            near+=1
    cycles=paths=flowers=0
    for n in range(2,19):
        assert (len(td_sizes(nx.path_graph(n)))==1)==(n in (2,3,4,6,7,10))
        paths+=1
        if n>=3:
            assert (len(td_sizes(nx.cycle_graph(n)))==1)==(n in (3,4,5,6,7,8,10,14))
            cycles+=1
    for a,b in combinations_with_replacement(range(1,5),2):
        g=bouquet([2*a+1,2*b+1],0)
        assert (len(td_sizes(g))==1)==(a==b==2)
        flowers+=1
    for r in range(1,4):
        for C in combinations_with_replacement((4,6,8,10),r):
            for L in range(3):
                g=bouquet(C,L)
                if len(g)>18 or r==1 and not L:
                    continue
                assert (len(td_sizes(g))==1)==is_wtd_bouquet(C,L)
                flowers+=1
    print(f'PASS: {graphs} compression identities, {near} deficit-two atlas classes, {paths} paths, {cycles} cycles, {flowers} bouquets')


if __name__=='__main__':
    main()
