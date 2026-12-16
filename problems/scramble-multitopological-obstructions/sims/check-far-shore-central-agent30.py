#!/usr/bin/env python3
"""Finite diagnostics of the three-root central reduction; not the proof.
Enumerate small edge-connected multigraph torsos with three marked vertex/edge
objects, subdividing marked edge occurrences into degree-two arm vertices.
Check the central articulation / triangle SDR / two-gate Hall-failure split.
"""
from itertools import product, combinations
from random import Random
from collections import Counter
import networkx as nx


def cut(G, S):
    return sum((u in S) != (v in S) for u, v in G.edges())


def edge_connected(G, k):
    V = sorted(G)
    return all(cut(G, {V[0]} | set(t)) >= k
               for i in range(len(V)-1)
               for t in combinations(V[1:], i))


def check(T, marks):
    n = len(T)
    H = T.copy()
    root = []
    arm = {}
    for mark in marks:
        if isinstance(mark, int):
            root.append(mark)
        else:
            a,b,k = mark
            H.remove_edge(a,b,k)
            z = n+len(arm)
            arm[z] = (a,b)
            root.append(z)
            H.add_edge(a,z)
            H.add_edge(z,b)
    H.remove_edges_from(list(nx.selfloop_edges(H,keys=True)))
    S = nx.Graph(H)
    assert nx.is_connected(S)
    assert edge_connected(H,2)
    V=sorted(H)
    for i in range(len(V)-1):
        for t in combinations(V[1:],i):
            A={V[0]}|set(t)
            if cut(H,A)==2:
                assert any(A=={z} or set(V)-A=={z} for z in arm)
    for z in arm:
        assert nx.is_connected(nx.Graph(H.subgraph(set(H)-{z})))
    for y in range(n):
        comps=list(nx.connected_components(S.subgraph(set(S)-{y})))
        if all(len(C & set(root))<=1 for C in comps):
            for C in comps:
                if C & set(root) and cut(H,C)==2:
                    assert len(C)==1 and next(iter(C)) in arm
            return 'articulation'
    for D0 in nx.biconnected_components(S):
        D=set(D0)
        if len(D)<3: continue
        z=[]
        comps=list(nx.connected_components(S.subgraph(set(S)-D)))
        for r in root:
            if r in D: z.append(r)
            else:
                C=next(C for C in comps if r in C)
                N={v for u in C for v in S[u] if v in D}
                assert len(N)==1
                z.append(next(iter(N)))
        if len(set(z))!=3: continue
        allowed=[set(arm[r]) if r in arm and r in D else {z[i]}
                 for i,r in enumerate(root)]
        assert all(A <= D & set(range(n)) for A in allowed)
        assert all(len(set(arm[r]))==2 for r in arm if r in D)
        reps=[a for a in product(*[sorted(A) for A in allowed]) if len(set(a))==3]
        if reps:
            found=False
            for colors in product(range(3),repeat=n):
                if any(r<n and colors[r]!=i for i,r in enumerate(root)):continue
                lab=dict(enumerate(colors))|{r:i for i,r in enumerate(root) if r in arm}
                if any(not any(lab[u]==i for u in range(n)) for i in range(3)):continue
                if any(not nx.is_connected(S.subgraph([u for u in S if lab[u]==i])) for i in range(3)):continue
                pairs={tuple(sorted((lab[u],lab[v]))) for u,v in S.edges if lab[u]!=lab[v]}
                if len(pairs)==3:
                    found=True;break
            assert found,(T.edges(),marks,D,allowed)
            return 'triangle'
        X=set.union(*allowed)
        assert len(X)==2
        k=sum(r in arm and r in D for r in root)
        assert k>=1
        Q=H.subgraph(D & set(range(n)))
        x,y=sorted(X)
        assert all(set(arm[r])==X for r in arm if r in D)
        for C in comps:
            if C & set(root):
                assert len(C & set(root))==1
                assert {v for u in C for v in S[u] if v in D}<=X
        others=sorted(set(Q)-X)
        lam=min(cut(Q,{x}|set(a)) for i in range(len(others)+1) for a in combinations(others,i))
        assert lam+k>=3
        assert min(lam,2)+k>=3
        return 'two-gate'
    raise AssertionError(('no central case',list(H.edges()),root))


def run():
    rng=Random(30122026)
    counts=Counter()
    for n in (1,2,3):
        pairs=list(combinations(range(n),2))
        for caps in product(range(4),repeat=len(pairs)):
            T=nx.MultiGraph();T.add_nodes_from(range(n))
            for (a,b),c in zip(pairs,caps):
                for _ in range(c):T.add_edge(a,b)
            if not edge_connected(T,3):continue
            for u in T:T.add_edge(u,u)
            if n==1: T.add_edge(0,0);T.add_edge(0,0)
            objects=list(T)+list(T.edges(keys=True))
            for marks in combinations(objects,3):
                counts[check(T,marks)]+=1
    for _ in range(360):
        n=rng.randrange(2,7)
        T=nx.MultiGraph();T.add_nodes_from(range(n))
        for v in range(1,n):
            u=rng.randrange(v)
            for _ in range(3):T.add_edge(u,v)
        for _ in range(rng.randrange(0,n+2)):
            T.add_edge(rng.randrange(n),rng.randrange(n))
        for _ in range(4):
            objects=list(T)+list(T.edges(keys=True))
            counts[check(T,rng.sample(objects,3))]+=1
    print(dict(sorted(counts.items())), 'total',sum(counts.values()))


if __name__=='__main__':run()
