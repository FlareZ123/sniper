#!/usr/bin/env python3
"""Finite diagnostics for weighted clique blowups and the heavy-piece lemma.
Requires networkx. The theorems use analytic proofs, not this enumeration.
"""
from itertools import product, combinations
import networkx as nx


def good_base(F):
    return not any(len(set(F[x]) & set(F[y])) > (0 if F.has_edge(x,y) else 1)
                   for x,y in combinations(F,2))


def blowup(F,w):
    H=nx.Graph()
    layers={v:[(v,i) for i in range(w[v])] for v in F}
    for layer in layers.values():
        H.add_nodes_from(layer); H.add_edges_from(combinations(layer,2))
    for v,u in F.edges:
        H.add_edges_from(product(layers[v],layers[u]))
    return H


def sheds(H,x,r):
    return all(len(c)<r for c in nx.connected_components(nx.complement(H.subgraph(list(H[x])))))


def literal_core(H,r):
    H=H.copy()
    while True:
        x=next((x for x in H if sheds(H,x,r)),None)
        if x is None: return H
        H.remove_node(x)


def weighted_core(F,w,r):
    F=F.copy()
    while True:
        v=next((v for v in F if F.degree(v)<=1 or sum(w[u] for u in F[v])<r),None)
        if v is None: return set(F)
        F.remove_node(v)


def comps(n, bound):
    if n==0:
        yield ()
    elif n==1:
        for a in range(1,bound+1): yield (a,)
    else:
        for a in range(1,bound-n+2):
            for b in comps(n-1,bound-a): yield (a,)+b


def main():
    atlas=[F for F in nx.graph_atlas_g() if len(F)>0 and nx.is_connected(F)]
    cases=0; minima={r:None for r in range(3,7)}; minimizers={r:[] for r in minima}
    for F in atlas:
        if not good_base(F) or len(F)<3 or min(dict(F.degree()).values())<2: continue
        for w in comps(len(F),11):
            H=blowup(F,w)
            for r in range(3,7):
                C=weighted_core(F,w,r)
                L=literal_core(H,r)
                assert C=={v for v,i in L}
                assert set(L)=={(v,i) for v in C for i in range(w[v])}
                cases+=1
                if C:
                    assert sum(w)>= (5*r+1)//2
                    if minima[r] is None or sum(w)<minima[r]:
                        minima[r]=sum(w); minimizers[r]=[]
                    if sum(w)==minima[r]: minimizers[r].append((len(F),w))
    print('weighted atlas checks:',cases,'minimum observed',minima)
    print('minimizers for r=3,4:',minimizers[3],minimizers[4])
    for r in range(3,9):
        w=[r//2]*5
        if r%2: w[2:]=[r//2+1]*3
        H=blowup(nx.cycle_graph(5),w)
        assert len(H)==(5*r+1)//2 and len(literal_core(H,r))==len(H)
        K=blowup(nx.cycle_graph(7),[1,r-1,r-1,1,r-1,r-1,1])
        assert len(K)==4*r-1 and len(literal_core(K,r))==len(K)
    checked=0; equal=[]
    for F in atlas:
        if not nx.is_chordal(F): continue
        simplicials=[v for v in F if all(F.has_edge(a,b) for a,b in combinations(F[v],2))]
        if len(simplicials)!=2: continue
        interior=set(F)-set(simplicials)
        for r in range(3,5):
            if interior and all(not sheds(F,x,r) for x in interior):
                checked+=1
                assert len(F)>=2*r
                if len(F)==2*r:
                    ref=blowup(nx.path_graph(4),[1,r-1,r-1,1]); assert nx.is_isomorphic(F,ref)
                    equal.append((r,len(F)))
    print('heavy atlas survivors:',checked,'equality cases:',equal)


if __name__=='__main__': main()
