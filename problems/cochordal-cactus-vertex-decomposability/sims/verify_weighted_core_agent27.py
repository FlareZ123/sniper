#!/usr/bin/env python3
"""Independent exact elimination/weighted-core replay for clique blowups.
Requires Python 3 and NetworkX (graph atlas and graph operations).
No numerical approximations or solver outputs are used.
"""
from itertools import combinations, product
from random import Random
import networkx as nx


def blowup(B, w):
    groups = [tuple(range(sum(w[:i]), sum(w[:i+1]))) for i in range(len(w))]
    H = nx.Graph()
    H.add_nodes_from(range(sum(w)))
    for A in groups:
        H.add_edges_from(combinations(A, 2))
    for i, j in B.edges:
        H.add_edges_from(product(groups[i], groups[j]))
    return H, groups


def subsets(A, k):
    return (frozenset(s) for s in combinations(sorted(A), k))


def actual_reducer(G, v, r):
    return all(len(c) < r for c in nx.connected_components(G.subgraph(set(G) - {v} - set(G[v]))))


def core_formula(B, w, r):
    C = B.copy()
    while True:
        v = next((v for v in C if sum(w[j] for j in C[v]) < r or
                  nx.number_connected_components(C.subgraph(C[v])) < 2), None)
        if v is None:
            return set(C)
        C.remove_node(v)


def exact_check(B, w, r):
    H, groups = blowup(B, w)
    G = nx.complement(H)
    for v in B:
        nbr = B.subgraph(B[v]); components = nx.number_connected_components(nbr)
        want = components < 2 or sum(w[j] for j in B[v]) < r
        assert all(actual_reducer(G, x, r) == want for x in groups[v])
    # Greedy remove individual vertices, then compare full induced core.
    P = G.copy()
    while True:
        v = next((v for v in P if actual_reducer(P, v, r)), None)
        if v is None:
            break
        P.remove_node(v)
    expected = set().union(*(set(groups[v]) for v in core_formula(B,w,r)))
    assert set(P) == expected

    # Replay every proposed subcircuit on the actual remaining disconnected sets.
    V = set(G)
    D = {c for c in subsets(V,r) if not nx.is_connected(G.subgraph(c))}
    deleted = 0
    def erase(e):
        nonlocal deleted
        C = {c for c in D if e <= c}
        if not C:
            return
        N = set().union(*C)
        assert all(c in D for c in subsets(N, r)), (e, N, w, r, B.edges)
        D.difference_update(C)
        deleted += 1
    for s in range(r-1, 1, -1):
        for S in subsets(V,s):
            if not nx.is_connected(G.subgraph(S)):
                continue
            A = V - S - set().union(*(set(G[v]) for v in S))
            for T in subsets(A, r-1-s):
                erase(S | T)
    assert D == {c for c in subsets(V,r) if H.subgraph(c).number_of_edges() == r*(r-1)//2}
    # Each mixed pair belongs to a unique maximal base clique. Order *all* mixed pairs
    # inside it lexicographically, then eliminate the remaining pure layer cliques.
    for K in nx.find_cliques(B):
        U = set().union(*(set(groups[v]) for v in K))
        mixed = sorted((a,b) for a,b in combinations(sorted(U),2) if not any(a in A and b in A for A in groups))
        for a,b in mixed:
            # Vertex lex order: a surviving circuit containing a,b has no earlier mixed pair.
            for T in subsets(U-{a,b},r-3):
                erase(frozenset((a,b)) | T)
    for A in groups:
        for e in subsets(A,r-1):
            erase(e)
    assert not D
    return deleted


def no_c4_diamond(B):
    for S in combinations(B,4):
        Q = B.subgraph(S)
        if Q.number_of_edges() == 5 or (Q.number_of_edges()==4 and all(Q.degree(v)==2 for v in Q)):
            return False
    return True


def girth5(B):
    return no_c4_diamond(B) and not any(nx.triangles(B).values())


def compositions(n,k):
    if k==1:
        if n>=1:
            yield (n,)
        return
    for a in range(1,n-k+2):
        for tail in compositions(n-a,k-1):
            yield (a,)+tail


def check_block(H, u, v, r):
    G=nx.complement(H)
    W=set(H)-{u,v}
    if not W or any(actual_reducer(G,x,r) for x in W):
        return False
    assert len(H)>=2*r
    if len(H)==2*r:
        A=set(H[u]); B=set(H[v]);
        assert len(A)==len(B)==r-1 and A|B==W and not A&B
        assert H.subgraph(W).number_of_edges()==len(W)*(len(W)-1)//2
        assert not H.has_edge(u,v)
    return True


def main():
    rng=Random(2712)
    atlas=[B for B in nx.graph_atlas_g() if 1<=len(B)<=7 and no_c4_diamond(B)]
    tests=deletions=0
    for B in atlas:
        for _ in range(2):
            w=[1]*len(B)
            for i in range(min(11-len(B),rng.randrange(6))):
                w[rng.randrange(len(B))]+=1
            for r in range(3,min(5,sum(w))+1):
                deletions += exact_check(B,w,r)
                tests+=1
    # All order-eligible bases on <=7 vertices; n=8,r=3 at order8 is all unit,
    # impossible by min degree 3 and the ordinary Moore bound n>=10.
    cases=0; minima={}
    for r in range(3,10):
        N=(5*r+1)//2
        for B in atlas:
            if min(dict(B.degree()).values())<2 or not girth5(B):
                continue
            n=len(B)
            for m in range(n,N+1):
                for w in compositions(m,n):
                    if not all(sum(w[j] for j in B[i])>=r for i in B):
                        continue
                    cases+=1
                    assert m==N and n==5 and nx.is_isomorphic(B,nx.cycle_graph(5))
                    minima[r]=minima.get(r,0)+1
    print('exact full-elimination and core tests', tests, 'simplicial deletions',deletions)
    print('minimum-order weight vectors on atlas', minima, 'total',cases)
    # Broader induced-(C4, diamond)-free equality classification, Section 7.
    E=nx.cycle_graph(5); E.add_edges_from([(5,2),(5,3),(6,0),(6,5)])
    ew=(2,1,1,1,1,1,1)
    assert no_c4_diamond(E) and core_formula(E,ew,3)==set(E)
    exact_check(E,ew,3)
    broad={}
    for r in range(3,10):
        N=(5*r+1)//2
        for B in atlas:
            if any(nx.number_connected_components(B.subgraph(B[v]))<2 for v in B):
                continue
            n=len(B)
            for m in range(n,N+1):
                for w in compositions(m,n):
                    if not all(sum(w[j] for j in B[i])>=r for i in B):
                        continue
                    assert m==N
                    if n==5:
                        assert nx.is_isomorphic(B,nx.cycle_graph(5))
                    else:
                        assert r==3 and n==7
                        Q=B.copy(); nx.set_node_attributes(Q,dict(enumerate(w)),"w")
                        T=E.copy(); nx.set_node_attributes(T,dict(enumerate(ew)),"w")
                        assert nx.is_isomorphic(Q,T,node_match=lambda a,b:a["w"]==b["w"])
                    broad[r]=broad.get(r,0)+1
    print('full (C4,diamond)-free equality on atlas',broad)
    for r in range(3,15):
        # All-r strict endpoint-glued witness on C7; verify core and order directly.
        w=(1,r-1,r-1,1,r-1,r-1,1)
        assert all(w[(i-1)%7]+w[(i+1)%7]>=r for i in range(7))
        assert sum(w)==4*r-1
    print('C7 endpoint witness arithmetic PASS for r=3,...,14')
    checked=accepted=equal=0
    for H in nx.graph_atlas_g():
        if len(H)<3 or not nx.is_connected(H) or not nx.is_chordal(H):
            continue
        for u,v in combinations(H,2):
            if H.has_edge(u,v): continue
            if not all(H.subgraph(H[x]).number_of_edges()==H.degree(x)*(H.degree(x)-1)//2 for x in (u,v)):
                continue
            checked+=1
            if check_block(H,u,v,3):
                accepted+=1
                equal+=len(H)==6
    print('chordal atlas endpoint tests',checked,'no-shedding',accepted,'equality',equal)
    for r in range(3,15):
        H,_=blowup(nx.path_graph(4),(1,r-1,r-1,1))
        assert check_block(H,0,len(H)-1,r)
    print('all equality-block fixtures r=3,...,14 PASS')

if __name__=='__main__':
    main()
