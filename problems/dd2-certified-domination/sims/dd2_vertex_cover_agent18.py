#!/usr/bin/env python3
"""Independent exact certified domination via one reusable residual cover table.
Python 3, networkx only for test graph generation. Graphs are lists of sets.
"""
from itertools import combinations
import random


def brute(g):
    n = len(g)
    for k in range(n+1):
        for tup in combinations(range(n), k):
            d = set(tup)
            if all(g[v] & d for v in range(n) if v not in d) and all(len(g[v]-d) != 1 for v in d):
                return k
    raise AssertionError('all vertices are certified')


def cert_vc(g, cover):
    """Return exact gamma_cer; cover is any vertex cover (not necessarily minimum)."""
    n = len(g)
    cover = set(cover)
    assert all(v in cover or g[v] <= cover for v in range(n))
    unseen = set(range(n)); ans = 0
    while unseen:
        v = unseen.pop(); comp = {v}; stack = [v]
        while stack:
            for w in g[stack.pop()] & unseen:
                unseen.remove(w); comp.add(w); stack.append(w)
        if len(comp) <= 2:
            ans += len(comp)
            continue
        ans += component(g, comp, cover & comp)
    return ans


def component(g, comp, C):
    leaves = {v for v in comp if len(g[v]) == 1}
    supports = set().union(*(g[v] for v in leaves)) if leaves else set()
    weak = {v for v in supports if len(g[v] & leaves) == 1}
    residual = comp - leaves - supports
    U = {v for v in residual if not (g[v] & supports)}
    RC, RB = residual & C, residual-C
    UC, UB = U & C, U-C
    WC, WB = weak & C, weak-C
    wc = sorted(WC); uc = sorted(UC); rc = sorted(RC)
    # Bits describe satisfied coverage and weak-support witness requirements.
    demands = uc + wc
    coverbits = len(uc)
    size = 1 << len(demands)
    inf = n_inf = 2*len(comp)+1
    table = [inf]*size; table[0] = 0
    for v in sorted(RB):
        sel = sum(1<<j for j,u in enumerate(uc) if u in g[v])
        omit = sum(1<<(coverbits+j) for j,w in enumerate(wc) if w in g[v])
        nxt = [inf]*size
        for m,cost in enumerate(table):
            if cost == inf: continue
            nxt[m|sel] = min(nxt[m|sel], cost+1)
            nxt[m|omit] = min(nxt[m|omit], cost)
        table = nxt
    # Transform exact masks to arbitrary requirements. For coverage an unsatisfied
    # demanded bit is impossible; for a demanded witness it incurs one penalty.
    for j in range(len(demands)):
        step=1<<j
        for lo in range(size):
            if lo & step: continue
            hi=lo|step; x,y=table[lo],table[hi]
            table[lo] = min(x,y)
            table[hi] = y if j < coverbits else min(y, min(inf,x+1))
    best = inf
    for xmask in range(1<<len(rc)):
        X={v for j,v in enumerate(rc) if xmask>>j&1}
        F={v for v in UB if not (g[v] & X)}
        required_cov=sum(1<<j for j,v in enumerate(uc) if v not in X and not(g[v]&X) and not(g[v]&F))
        required_wit=sum(1<<(coverbits+j) for j,w in enumerate(wc) if not(g[w] & (RC-X)))
        pen_out=sum(not(g[w] & (RC-X)) for w in WB)
        best=min(best,len(supports)+len(X)+len(F)+pen_out+table[required_cov|required_wit])
    return best


def verify():
    import networkx as nx
    def adj(G):
        return [set(G[v]) for v in range(len(G))]
    def test(G,C):
        g=adj(G); expected=brute(g); got=cert_vc(g,C)
        assert expected==got,(g,C,expected,got)
    atlas=0; covers=0; rng=random.Random(18)
    for G in nx.graph_atlas_g():
        n=len(G); atlas+=1
        # All vertex covers on all atlas graphs (including nonminimal covers).
        expected=brute(adj(G)); g=adj(G)
        for mask in range(1<<n):
            C={v for v in range(n) if mask>>v&1}
            if any(not (u in C or v in C) for u,v in G.edges): continue
            got=cert_vc(g,C); covers+=1
            assert got==expected,(G.edges,C,expected,got)
    print('atlas graphs',atlas,'vertex-cover instances',covers,flush=True)
    bip=0
    for a in range(4):
        for b in range(a,5):
            for mask in range(1<<(a*b)):
                G=nx.Graph(); G.add_nodes_from(range(a+b))
                G.add_edges_from((i,a+j) for i in range(a) for j in range(b) if mask>>(i*b+j)&1)
                test(G,set(range(a))); bip+=1
    print('all bipartite labeled instances',bip,flush=True)
    for j in range(400):
        n=rng.randrange(8,13); k=rng.randrange(2,n+1); C=set(range(k))
        G=nx.Graph(); G.add_nodes_from(range(n)); p=rng.random()
        G.add_edges_from((u,v) for u in C for v in range(u+1,n) if rng.random()<p)
        test(G,C)
    print('random general graphs',400,'PASS',flush=True)


if __name__ == '__main__':
    verify()
