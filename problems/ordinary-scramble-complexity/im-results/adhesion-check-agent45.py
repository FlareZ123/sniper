#!/usr/bin/env python3
"""Exact small-graph test of the adhesion-localized scramble certificate.

Uses only integer masks for cuts, components and hitting decisions. NetworkX
supplies the graph atlas and a valid min-fill elimination decomposition; it is
not used for the scramble oracle. The oracle solves a finite compatibility CSP
exactly, without greedy assumptions. The decomposition is checked separately.
"""
import argparse
import itertools as it
import random
from functools import lru_cache
from collections import Counter
import networkx as nx


def components(mask, adj):
    out=[]
    while mask:
        start=mask & -mask; comp=0; frontier=start
        while frontier:
            v=frontier & -frontier; frontier ^= v
            if comp & v: continue
            comp |= v; frontier |= adj[v.bit_length()-1] & mask & ~comp
        out.append(comp); mask ^= comp
    return tuple(out)


def bitmask(S):
    return sum(1<<v for v in S)


def bonds(n, weighted, adj):
    full=(1<<n)-1
    ans=[]
    for S in range(1,full):
        if not (S&1): continue
        T=full^S
        if len(components(S,adj))!=1 or len(components(T,adj))!=1: continue
        c=sum(w for u,v,w in weighted if bool(S>>u&1)!=bool(S>>v&1))
        ans.append((S,T,c))
    return ans


def csp(n, k, cheap, adj, anchor=0, hitter=0, forced=()):
    """Return a compatible cheap-bond orientation, or None.

    One bit pair (left,right) per cheap bond records requirements. A witness
    component disjoint from a deletion set must meet every chosen shore;
    it therefore forces precisely those orientations on bonds where it is
    wholly on one side. Branch on a deletion set with the fewest compatible
    witness components, propagating singleton clauses. All arithmetic exact.
    Optional anchor: every chosen shore meets anchor.
    Optional hitter: every witness component meets hitter.
    """
    full=(1<<n)-1
    if k>n: return None
    forceL=forceR=0
    for i,(S,T,c) in enumerate(cheap):
        if anchor and not anchor&S: forceR |= 1<<i
        if anchor and not anchor&T: forceL |= 1<<i
        if hitter:
            if (hitter&S).bit_count()>c: forceL |= 1<<i
            if (hitter&T).bit_count()>c: forceR |= 1<<i
    for S in forced:
        for i,(A,B,c) in enumerate(cheap):
            if S==A: forceL |= 1<<i; break
            if S==B: forceR |= 1<<i; break
        else: raise ValueError(f"forced shore {S} missing")
    if forceL&forceR: return None
    @lru_cache(None)
    def requirements(C):
        L=R=0
        for i,(S,T,c) in enumerate(cheap):
            if not C&T: L|=1<<i
            if not C&S: R|=1<<i
        return L,R
    constraints=[]
    for hs in it.combinations(range(n),k-1):
        H=bitmask(hs)
        opts=tuple(dict.fromkeys(requirements(C) for C in components(full^H,adj)
                                 if not hitter or C&hitter))
        if not opts: return None
        constraints.append(opts)
    clauses=tuple(dict.fromkeys(constraints))
    @lru_cache(None)
    def solve(L,R):
        while True:
            pending=[]; nl=L; nr=R
            for clause in clauses:
                compatible=[(a,b) for a,b in clause if not(a&R or b&L)]
                if not compatible: return None
                if any((a&~L)==0 and (b&~R)==0 for a,b in compatible): continue
                if len(compatible)==1:
                    a,b=compatible[0]; nl|=a; nr|=b
                else: pending.append(compatible)
            if nl&nr: return None
            if (nl,nr)==(L,R): break
            L,R=nl,nr
        if not pending: return L,R
        for a,b in min(pending,key=len):
            z=solve(L|a,R|b)
            if z is not None: return z
        return None
    z=solve(forceL,forceR)
    if z is None: return None
    L,R=z
    L |= ((1<<len(cheap))-1) & ~R
    assert not L&R
    for opts in constraints:
        assert any(not(a&R or b&L) for a,b in opts)
    if anchor:
        assert all(anchor & (T if R>>i&1 else S) for i,(S,T,c) in enumerate(cheap))
    return L,R


def elimination_decomposition(n, weighted, rng=None):
    G=nx.Graph(); G.add_nodes_from(range(n)); G.add_edges_from((u,v) for u,v,w in weighted)
    bags=[]; order=[]; neighbor_sets=[]
    H=G.copy()
    while H:
        def score(v):
            N=list(H[v]); return (sum(not H.has_edge(a,b) for a,b in it.combinations(N,2)),len(N))
        v=min(H,key=lambda v:(score(v), v)) if rng is None else min(H,key=lambda v:(score(v),rng.random()))
        N=set(H[v]); bags.append(bitmask(N|{v})); order.append(v); neighbor_sets.append(N)
        H.add_edges_from(it.combinations(N,2)); H.remove_node(v)
    pos={v:i for i,v in enumerate(order)}
    edges=[]
    for i,N in enumerate(neighbor_sets):
        if N: edges.append((i,min(pos[v] for v in N)))
    D=nx.Graph(); D.add_nodes_from(range(n)); D.add_edges_from(edges)
    assert nx.is_tree(D)
    assert all(any(B>>v&1 for B in bags) for v in range(n))
    for u,v,w in weighted: assert any(B>>u&1 and B>>v&1 for B in bags)
    for v in range(n): assert nx.is_connected(D.subgraph([i for i,B in enumerate(bags) if B>>v&1]))
    return bags,D


def adhesion_sides(bags,D):
    for u,v in D.edges():
        du=D.copy(); du.remove_edge(u,v)
        left=0; right=0
        for i in nx.node_connected_component(du,u): left|=bags[i]
        for i in nx.node_connected_component(du,v): right|=bags[i]
        X=bags[u]&bags[v]
        assert left&right==X
        L=left&~X; R=right&~X
        yield L,X,R


def capacity(L,X,R,weighted):
    assert all(not ((L>>u&1 and R>>v&1) or (L>>v&1 and R>>u&1)) for u,v,w in weighted)
    z=X; best=10**100
    while True:
        S=L|z
        best=min(best,sum(w for u,v,w in weighted if bool(S>>u&1)!=bool(S>>v&1)))
        if not z: break
        z=(z-1)&X
    return best


def anchor_candidates(bags,D,k,weighted):
    anchors={B for B in bags if B.bit_count()==k}
    for L,X,R in adhesion_sides(bags,D):
        if L and X and R and capacity(L,X,R,weighted)>=k: anchors.add(X)
    return anchors


def check_graph(n, weighted, rng, stats, alternate=False):
    adj=[0]*n
    for u,v,w in weighted: adj[u]|=1<<v;adj[v]|=1<<u
    if len(components((1<<n)-1,adj))!=1:return
    all_bonds=bonds(n,weighted,adj)
    bags,D=elimination_decomposition(n,weighted,rng if alternate else None)
    width=max(B.bit_count() for B in bags)
    adhesion_bound=max((capacity(L,X,R,weighted) for L,X,R in adhesion_sides(bags,D) if L and R),default=0)
    upper=max(width,adhesion_bound)
    stats['graphs']+=1
    for k in range(1,n+1):
        cheap=[B for B in all_bonds if B[2]<k]
        truth=csp(n,k,cheap,adj) is not None
        stats['thresholds']+=1
        if truth: assert k<=upper
        if width>k: continue
        anchors=anchor_candidates(bags,D,k,weighted)
        found=any(csp(n,k,cheap,adj,anchor=X) is not None for X in anchors)
        assert found==truth, (n,weighted,k,width,anchors,truth)
        stats['anchored_equivalence']+=1;stats['eligible_anchors']+=len(anchors)
        stats['yes']+=truth
        if not anchors: stats['empty_candidate_NO']+=1
        if n<=5 or alternate:
            directed=any(csp(n,k,cheap,adj,hitter=bitmask(H)) is not None
                         for H in it.combinations(range(n),k))
            assert directed==truth
            stats['hitter_equivalence']+=1


def main():
    p=argparse.ArgumentParser();p.add_argument('--atlas-max',type=int,default=7)
    p.add_argument('--random',type=int,default=500);p.add_argument('--seed',type=int,default=45012026)
    a=p.parse_args(); rng=random.Random(a.seed); stats=Counter()
    for G in nx.graph_atlas_g():
        n=G.number_of_nodes()
        if 1<=n<=a.atlas_max and nx.is_connected(G):
            check_graph(n,[(u,v,1) for u,v in G.edges()],rng,stats)
    for i in range(a.random):
        n=rng.randrange(2,8); w=[]
        for u,v in it.combinations(range(n),2):
            if rng.random()<.45:w.append((u,v,rng.randrange(1,5)))
        check_graph(n,w,rng,stats,True)
    print('PASS',dict(stats))
    print('seed',a.seed,'atlas_max',a.atlas_max,'random_attempts',a.random)

if __name__=='__main__':main()
