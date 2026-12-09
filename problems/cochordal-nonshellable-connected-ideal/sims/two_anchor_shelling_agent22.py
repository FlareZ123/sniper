#!/usr/bin/env python3
"""Deterministic diagnostic for the two-anchor shelling theorem.
Run with Python 3; graph diagnostics use NetworkX (3.6.1 tested).
The theorem is analytic; these tests check the construction, not exhaustiveness.
"""
from collections import Counter
from itertools import combinations
import random


def fs(*xs):
    return frozenset(xs)


def pairs(F):
    return set(map(frozenset, combinations(F, 2)))


def triples(K):
    return set(map(frozenset, combinations(sorted(K), 3)))


def edge_order(E, vertices, seed):
    """Connected edge growth; seed may be one vertex (not yet an edge)."""
    from heapq import heappush, heappop
    V = set(seed)
    E = set(E)
    adj = {v: [] for v in vertices}
    for e in E:
        for v in e:
            adj[v].append(tuple(sorted(e)))
    heap = []
    for v in V:
        for e in adj[v]: heappush(heap,e)
    out = []
    while heap:
        e = frozenset(heappop(heap))
        if e not in E: continue
        out.append(e)
        E.remove(e)
        for v in e-V:
            for f in adj[v]: heappush(heap,f)
        V.update(e)
    assert not E and V == set(vertices)
    return out


def connected(E, V):
    if not V:
        return False
    S = {min(V)}
    while True:
        T = S | set().union(*(e for e in E if e & S))
        if T == S:
            return S == set(V)
        S = T


def check_shelling(order, expected):
    assert len(order) == len(expected) and set(order) == expected
    seen_vertices, seen_edges = set(), set()
    for i, F in enumerate(order):
        R = pairs(F) & seen_edges
        if i:
            assert R, ('no shared ridge', F)
            assert F & seen_vertices <= set().union(*R), ('uncovered shared vertex', F, R)
        seen_vertices.update(F)
        seen_edges.update(pairs(F))
    return seen_edges


def anchor_shelling(K, P, H):
    """Return a shelling using the first valid pair of P-isolated anchors."""
    K, P, H = set(K), set(P), set(H)
    family = {F for F in triples(K) if not pairs(F) & P and F not in H}
    support = set().union(*P)
    for a, b in combinations(sorted(K-support), 2):
        U = K - {a, b}
        E = set(map(frozenset, combinations(sorted(U), 2))) - P
        Ja = {e for e in E if e | {a} in H}
        Jb = {e for e in E if e | {b} in H}
        if Ja & Jb:
            continue
        D0 = E - Ja - Jb
        seeds = {x for x in U if fs(a,b,x) in family}
        if not seeds or not connected(D0, U):
            continue
        x = min(seeds)
        Da = E - Ja
        Db = E - Jb
        La = Da | {fs(b,y) for y in seeds}
        first = [e | {a} for e in edge_order(La, K-{a}, {b})]
        second = [e | {b} for e in edge_order(D0, U, {x})]
        third = [e | {b} for e in sorted(Db-D0, key=lambda x: tuple(sorted(x)))]
        last = sorted((F for F in family if not F & {a,b}), key=lambda x: tuple(sorted(x)))
        order = first+second+third+last
        actual = check_shelling(order, family)
        assert actual == set(map(frozenset, combinations(sorted(K),2)))-P
        return order, (a,b)
    return None


def sufficient(K, P, H0, H1):
    N, p, t = len(K), len(P), len(H1)
    m = len(set(K)-set().union(*P))
    deg = Counter(v for T in H0 for v in T)
    codeg = Counter(e for T in H0 for e in pairs(T))
    assert not (H0 & H1)
    assert max(deg.values(),default=0)<=4 and max(codeg.values(),default=0)<=3
    return (m*(m-1)//2 > 4*m + 9*t + t*(t-1)//2
            and p+8+t <= N-4 and 3+t < N-2)


def abstract_tests():
    rng = random.Random(20261204)
    good = 0
    for _ in range(80):
        N = rng.randrange(16, 43)
        K = set(range(N))
        all_pairs = sorted(map(frozenset, combinations(range(N),2)), key=lambda e: tuple(sorted(e)))
        P = set(rng.sample(all_pairs,rng.randrange(7)))
        # Construct arbitrary H0 with maximum vertex degree 4, pair codegree 3.
        H0=set(); dv=Counter(); de=Counter()
        for _ in range(3*N):
            F=fs(*rng.sample(range(N),3))
            if F in H0 or any(dv[v]>=4 for v in F) or any(de[e]>=3 for e in pairs(F)):
                continue
            H0.add(F);dv.update(F);de.update(pairs(F))
        H1=set()
        m=len(K-set().union(*P))
        target=max(0,m-rng.randrange(10,21))
        # Concentrating extra missing triples around a common pair stresses the conflict count.
        pair=rng.sample(range(N),2)
        for x in rng.sample(sorted(K-set(pair)),len(K)-2):
            F=fs(*pair,x)
            if len(H1)>=target:break
            if F not in H0:H1.add(F)
        if sufficient(K,P,H0,H1):
            assert anchor_shelling(K,P,H0|H1) is not None
            good+=1
    assert good>0
    return good


def graph_case(G,Q):
    import networkx as nx
    K=set(G)-set(Q); A=set(Q)
    neigh={x:set(G[x]) for x in G}
    P,H0=set(),set()
    # root forbidden sets and isolating neighborhoods
    for x in Q:
        T=frozenset(neigh[x]-A)
        (P if len(T)==2 else H0).add(T)
    for x in K:
        T=frozenset(neigh[x]-A)
        if len(T)==2:P.add(T)
        elif len(T)==3:H0.add(T)
    # with minimum degree 3, at most one neighbor in Q, these are all possibilities
    H1, M, M0=set(),set(),set()
    for F in triples(K):
        S=K-F
        good=all(neigh[q]&S for q in Q)
        con=nx.is_connected(G.subgraph(S))
        if good and con:M.add(F)
        if not pairs(F)&P and F not in H0:
            if not con:
                assert min(G.subgraph(S).degree(x) for x in S)>=1
                H1.add(F)
            else:
                assert good
                M0.add(F)
    assert M0=={F for F in triples(K) if not pairs(F)&P and F not in H0|H1}
    if not sufficient(K,P,H0,H1):return 0, len(H1)
    res=anchor_shelling(K,P,H0|H1)
    assert res is not None
    order,_=res
    for F in M-M0:
        assert any(F==frozenset((neigh[x]-A)|{x}) for x in F)
        assert sum(G.has_edge(*tuple(e)) and e not in P for e in pairs(F))>=2
    order+=sorted(M-M0,key=lambda F:tuple(sorted(F)))
    check_shelling(order,M)
    return 1,len(H1)


def graph_tests():
    import networkx as nx
    rng=random.Random(9217)
    graphs=passed=four=0
    max_t=0
    # Unions of three/four matchings produce bipartite cubic/mixed/4-regular graphs.
    for n in (24,26,28,30):
        for rep in range(4):
            h=n//2
            G=nx.Graph();G.add_nodes_from(range(n))
            for k in range(4):
                # Sample a new matching disjoint from all existing matchings.
                while True:
                    perm=list(range(h));rng.shuffle(perm)
                    if all(not G.has_edge(i,h+perm[i]) for i in range(h)):break
                G.add_edges_from((i,h+perm[i]) for i in range(h) if k<3 or rng.random()<0.65)
            if not nx.is_connected(G) or min(dict(G.degree()).values())<3:continue
            neigh=[set(G[x]) for x in G]
            if any(neigh[i]<=neigh[j] for i in range(n) for j in range(n) if i!=j):continue
            graphs+=1
            four+=any(len(neigh[i]&neigh[j])>=2 for i in range(n) for j in range(i))
            for Q in rng.sample(sorted(G.edges),min(2,len(G.edges))):
                ok,t=graph_case(G,Q);passed+=ok;max_t=max(max_t,t)
    # Deliberately sample regular graphs as well, including abundant 4-cycles.
    for n in (24,28,32):
        for d in (3,4):
            for rep in range(3):
                G=nx.random_regular_graph(d,n,seed=rng.randrange(1<<32))
                if sum(nx.triangles(G).values()) or not nx.is_connected(G):continue
                neigh=[set(G[x]) for x in range(n)]
                if any(neigh[i]<=neigh[j] for i in range(n) for j in range(n) if i!=j):continue
                graphs+=1
                four+=any(len(neigh[i]&neigh[j])>=2 for i in range(n) for j in range(i))
                for Q in rng.sample(sorted(G.edges),min(2,len(G.edges))):
                    ok,t=graph_case(G,Q);passed+=ok;max_t=max(max_t,t)
    print('graph raw counters',graphs,passed,four,max_t,flush=True)
    assert graphs>0 and passed>0 and four>0
    return graphs,passed,four,max_t

if __name__=='__main__':
    print('abstract sufficient instances PASS:',abstract_tests(),flush=True)
    print('graph tests (graphs, successful edge shellings, graphs with 4-cycles, maximum essential missing triples):',graph_tests(),flush=True)
