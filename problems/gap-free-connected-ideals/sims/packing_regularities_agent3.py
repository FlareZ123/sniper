#!/usr/bin/env python3
"""Finite diagnostics for the analytic anticomplete-component filtration theorem.
Dependency: NetworkX (graph atlas only). All homology ranks are exact over F_2.
The theorem and the C7/Wagner obstructions are integral arguments, not dependent on this test.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


def neighbors(G):
    assert set(G) == set(range(len(G)))
    return tuple(sum(1 << v for v in G[u]) for u in range(len(G)))


def components(adj, W):
    while W:
        C = W & -W
        frontier = C
        while frontier:
            v = frontier & -frontier
            frontier ^= v
            add = adj[v.bit_length()-1] & W & ~C
            C |= add
            frontier |= add
        W ^= C
        yield C


def submasks(W):
    V=W
    while True:
        yield V
        if not V:
            break
        V = (V-1) & W


def rank2(columns):
    basis = {}
    for x in columns:
        while x:
            k = x.bit_length()-1
            if k in basis:
                x ^= basis[k]
            else:
                basis[k] = x
                break
    return len(basis)


def bettis(adj, W, s):
    """Entry k is reduced H_(k-1) of D_s(G[W]), including k=0."""
    faces = [[] for _ in range(W.bit_count()+1)]
    for V in submasks(W):
        if all(c.bit_count() <= s for c in components(adj, V)):
            faces[V.bit_count()].append(V)
    ranks = [0]
    for k in range(1, len(faces)):
        ix = {v: i for i,v in enumerate(faces[k-1])}
        cols = []
        for V in faces[k]:
            c,m=0,V
            while m:
                u=m&-m
                m^=u
                c |= 1 << ix[V^u]
            cols.append(c)
        ranks.append(rank2(cols))
    ranks.append(0)
    return tuple(len(faces[k])-ranks[k]-ranks[k+1] for k in range(len(faces)))


def R(adj, W, t):
    return max((k for V in submasks(W) for k,b in enumerate(bettis(adj,V,t-1)) if b),default=0)


def pack(adj, W, s):
    @lru_cache(None)
    def f(U):
        if U.bit_count()<s:
            return 0
        best=0
        for L in combinations([i for i in range(len(adj)) if U>>i&1],s):
            C=sum(1<<i for i in L)
            if len(tuple(components(adj,C)))==1:
                A=U&~C
                for i in L:
                    A &= ~adj[i]
                best=max(best,1+f(A))
        return best
    return f(W)


def check(G):
    adj=neighbors(G)
    W=(1<<len(G))-1
    old=R(adj,W,2)
    checks=0
    for s in range(2,len(G)):
        nu=pack(adj,W,s)
        new=R(adj,W,s+1)
        if nu==0:
            assert new==0
        else:
            assert new<=max(s*nu,old+nu-1),(G.edges(),s,old,nu,new)
            if nu==1 and new:
                assert new==max(s,old)
        old=new
        checks+=1
    return checks


def main():
    graphs=[g for g in nx.graph_atlas_g() if len(g)<=6]
    rng=random.Random(310)
    for n in (7,8):
        for _ in range(30):
            G=nx.empty_graph(n)
            p=rng.choice((.15,.3,.5,.7,.85))
            G.add_edges_from((i,j) for i,j in combinations(range(n),2) if rng.random()<p)
            graphs.append(G)
    checks=sum(check(G) for G in graphs)
    C7=nx.cycle_graph(7)
    a=neighbors(C7)
    assert R(a,127,2)==2 and R(a,127,3)==4 and pack(a,127,3)==1
    assert [R(a,127,t) for t in range(2,8)]==[2,4,4,4,5,6]
    W=nx.cycle_graph(8)
    W.add_edges_from((i,i+4) for i in range(4))
    a=neighbors(W)
    assert not any(nx.triangles(W).values())
    assert pack(a,255,3)==1
    for k in (6,7):
        assert not any(nx.is_isomorphic(W.subgraph(L),nx.cycle_graph(k)) for L in combinations(range(8),k))
    assert R(a,255,3)==3
    assert all(R(a,255^(1<<i),3)==2 for i in range(8))
    assert bettis(a,255,2)==(0,0,0,1,0,0,0,0,0)
    print(f'{len(graphs)} graphs; {checks} exact regularity-step checks; C7 and Wagner obstructions PASS')


if __name__=='__main__':
    main()
