#!/usr/bin/env python3
"""Finite diagnostics for the buffered cut-skeleton lifting theorem."""
from functools import lru_cache
from random import Random
import networkx as nx

rng = Random(7203)
counts = dict(instances=0, recursive_checks=0, proper_buffers=0, windows=0,
              chunks=0, threshold_windows=0)


def ranker(G, star):
    V = sorted(G)
    ind = {v: i for i, v in enumerate(V)}
    N = [sum(1 << ind[w] for w in G[v]) for v in V]
    def bits(s):
        while s:
            b = s & -s
            yield b.bit_length() - 1
            s ^= b
    def comp(s):
        f = s & -s
        a = 0
        while f:
            a |= f
            f = union(N[i] for i in bits(f)) & s & ~a
        return a
    @lru_cache(None)
    def rank(s):
        if not s:
            return 0
        a = comp(s)
        if a != s:
            return max(rank(a), rank(s ^ a))
        if star and all((s & ~(1 << i)) & ~N[i] == 0 for i in bits(s)):
            return 0
        return 1 + min(rank(s ^ (1 << i)) for i in bits(s))
    def evalrank(S):
        return rank(sum(1 << ind[v] for v in S))
    return evalrank


def union(xs):
    ans = 0
    for x in xs:
        ans |= x
    return ans


def components(G, S):
    return [set(C) for C in nx.connected_components(G.subgraph(S))]


def diameter_bound(s, star):
    return (3 * 2**s - 2) if star else (2**s - 2)


def depth_cut(G, S, rounds, rank):
    """All deletions of the first rounds of an optimal depth strategy."""
    if not rounds or rank(S) == 0:
        return set()
    out = set()
    for C in components(G, S):
        if rank(C) == 0:
            continue
        v = min(C, key=lambda x: (rank(C - {x}), x))
        out.add(v)
        out |= depth_cut(G, C - {v}, rounds - 1, rank)
    return out


def audit_lift(G, bags, H, L, r, c, star, rank):
    X = set(G)
    shared = {v for v in X if sum(v in B for B in bags) >= 2}
    assert shared <= H and nx.is_connected(G.subgraph(H))
    for B in bags:
        assert B & H and nx.is_connected(G.subgraph(B & H))
        assert rank(B) <= r
        for x in B & shared:
            assert set(nx.single_source_shortest_path_length(G.subgraph(B), x, cutoff=L-1)) <= H
    h = rank(H)
    assert rank(X) <= r + (c+1)*h
    counts['recursive_checks'] += 1
    if len(bags) == 1 or h == 0:
        if h == 0 and star:
            assert len(bags) == 1
        return
    v = min(H, key=lambda x: (rank(H - {x}), x))
    I = [B for B in bags if v in B]
    U = [B for B in bags if v not in B]
    Cgraph = nx.Graph()
    Cgraph.add_nodes_from(range(len(U)))
    Cgraph.add_edges_from((i,j) for i in range(len(U)) for j in range(i) if U[i] & U[j])
    collections = [[U[i] for i in C] for C in nx.connected_components(Cgraph)]
    D = {v}
    for B in I:
        D |= depth_cut(G, B - {v}, c, rank)
    Hcomps = components(G, H - {v})
    for Y in components(G, X-D):
        P = [B & Y for B in I if B & Y]
        assert len(P) <= 1
        cs = [C for C in collections if Y & set().union(*C)]
        if not cs:
            assert rank(Y) <= r
            continue
        newbags = [B for C in cs for B in C]
        if P:
            p = P[0]
            # A singleton cut can already occur in an untouched bag.
            assert p <= H
            if len(p) > 1:
                newbags.append(p)
        X1 = set().union(*newbags)
        assert Y <= X1
        H1 = X1 & H
        assert any(H1 <= A for A in Hcomps)
        assert rank(H1) <= h-1
        # Any edge between X1 vertices is supplied by its retained bag.
        assert all(any(a in B and b in B for B in newbags) for a,b in G.subgraph(X1).edges)
        audit_lift(G.subgraph(X1).copy(), newbags, H1, L, r, c, star, rank)


def make_graph(n):
    G = nx.Graph()
    G.add_node(0)
    bags = []
    while len(G) < n:
        a = rng.choice(list(G))
        k = min(n-len(G), rng.randint(1,5))
        W = [a]+list(range(len(G),len(G)+k))
        B = set(W)
        edges = [(W[j],W[rng.randrange(j)]) for j in range(1,len(W))]
        edges += [(x,y) for x in W for y in W if x<y and rng.random()<0.20]
        G.add_edges_from(edges)
        bags.append(B)
    return G,bags


def buffer(G,bags,L):
    cuts = {v for v in G if sum(v in B for B in bags)>=2}
    H = set()
    for B in bags:
        A = B & cuts
        if not A:
            A = {min(B)}
        first = min(A)
        for a in A:
            H.update(nx.shortest_path(G.subgraph(B), first, a))
            H.update(nx.single_source_shortest_path_length(G.subgraph(B),a,cutoff=L-1))
    return H


def check_windows(G):
    # True graph blocks, not the arbitrary generated bags.
    blocks = [set(B) for B in nx.biconnected_components(G)]
    orig = nx.Graph()
    orig.add_nodes_from(('b',i) for i in range(len(blocks)))
    cuts = {v for v in G if sum(v in B for B in blocks)>1}
    orig.add_edges_from((('b',i),('v',v)) for i,B in enumerate(blocks) for v in B&cuts)
    for root in rng.sample(list(G),min(3,len(G))):
        d = nx.single_source_shortest_path_length(G,root)
        lam = nx.single_source_shortest_path_length(G,rng.choice(list(G)))
        origroot = ('v',root) if root in cuts else ('b',next(i for i,B in enumerate(blocks) if root in B))
        origdepth = nx.single_source_shortest_path_length(orig,origroot)
        ranks={star:ranker(G,star) for star in (False,True)}
        for m in range(3,8):
            t = (m+1)//3
            w = (m-1)//2
            L = w-t+2
            assert L >= 2
            admissible=[]
            for star,rank in ranks.items():
                if star and m<4:continue
                def pathrank(n):
                    q=0
                    while (3*2**q-1 if star else 2**q-1)<n:q+=1
                    return q
                r=pathrank(m)
                if pathrank(m-1)!=r:continue
                if any(rank(A)>r for A in blocks):continue
                if any(rank({v for v in G if b<=lam[v]<b+m})>r for b in range(max(lam.values())+1)):continue
                admissible.append((star,rank,r))
            for a in range(max(d.values())+1):
                for X in components(G,{v for v in G if a<=d[v]<a+m}):
                    if len(X)<2:continue
                    pieces=[(i,C) for i,A in enumerate(blocks) for C in components(G,X&A) if len(C)>1]
                    B=[C for i,C in pieces]
                    scuts={v for v in X if sum(v in C for C in B)>1}
                    inc=nx.Graph();inc.add_nodes_from(('b',j) for j in range(len(B)))
                    inc.add_edges_from((('b',j),('v',v)) for j,C in enumerate(B) for v in C&scuts)
                    assert nx.is_tree(inc)
                    top=min(inc,key=lambda q:origdepth[('b',pieces[q[1]][0]) if q[0]=='b' else q])
                    parent={v:u for u,v in nx.bfs_edges(inc,top)}
                    ent={j:parent[('b',j)][1] for j in range(len(B)) if ('b',j)!=top}
                    aux=nx.Graph();aux.add_nodes_from(ent)
                    for j,q in ent.items():
                        assert a<=d[q]<=a+m-2
                        cut=('v',q)
                        if cut==top:continue
                        i=parent[cut][1]
                        if i in ent:
                            assert d[ent[i]]<d[q]
                            if (d[ent[i]]-a)//t==(d[q]-a)//t:aux.add_edge(i,j)
                    for I in nx.connected_components(aux):
                        P=[B[i] for i in I]; Z=set().union(*P)
                        p=min((ent[i] for i in I),key=lambda v:d[v])
                        H=set()
                        for i in I:
                            A={v for v in B[i] if abs(lam[v]-lam[p])<=w}
                            cs=[C for C in components(G,A) if ent[i] in C]
                            assert len(cs)==1
                            H |= cs[0]
                        assert nx.is_connected(G.subgraph(H))
                        for Q in P:
                            for v in Q:
                                if sum(v in Q1 for Q1 in P)>1:
                                    assert abs(lam[v]-lam[p])<=t-1
                                    assert set(nx.single_source_shortest_path_length(G.subgraph(Q),v,cutoff=L-1)) <= H
                        for star,rank,r in admissible:
                            assert rank(H)<=r
                            audit_lift(G.subgraph(Z).copy(),P,H,L,r,min(r,4),star,rank)
                        counts['chunks']+=1
                    counts['windows']+=1
                    for star,rank,r in admissible:
                        assert diameter_bound(r-min(r,4),star)<L
                        assert rank(X) <= (23*r+4 if star else 19*r)
                        counts['threshold_windows']+=1


for trial in range(120):
    G,bags=make_graph(rng.randint(6,13))
    for L in (2,3):
        H=buffer(G,bags,L)
        for star in (False,True):
            rank=ranker(G,star)
            r=max(rank(B) for B in bags)
            c=next(c for c in range(r+1) if diameter_bound(r-c,star)<L)
            counts['instances']+=1
            counts['proper_buffers']+=int(H!=set(G))
            audit_lift(G,bags,H,L,r,c,star,rank)
    if trial<30: check_windows(G)
print('PASS',counts)
