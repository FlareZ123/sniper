"""Exact PSD-closure regression for the true-twin inflation spectrum theorem.
Run with Python 3 and networkx (uses the built-in graph atlas).
"""
from collections import Counter
from functools import lru_cache
from math import comb
import networkx as nx


def bits(mask):
    while mask:
        l = mask & -mask
        yield l.bit_length() - 1
        mask ^= l


def families(G):
    n = len(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    full = (1 << n) - 1

    @lru_cache(None)
    def closure(B):
        while True:
            white = full ^ B
            todo = white
            add = 0
            while todo:
                C = todo & -todo
                frontier = C
                while frontier:
                    nxt = 0
                    for v in bits(frontier):
                        nxt |= adj[v]
                    frontier = nxt & white & ~C
                    C |= frontier
                todo &= ~C
                for v in bits(B):
                    q = adj[v] & C
                    if q and not (q & (q - 1)):
                        add |= q
            if not add:
                return B
            B |= add

    irr = set()
    forcing = set()
    for S in range(full + 1):
        if all(not ((closure(S ^ (1 << v)) >> v) & 1) for v in bits(S)):
            irr.add(S)
        if closure(S) == full:
            forcing.add(S)
    maximal = {S for S in irr if all((S | (1 << v)) not in irr for v in bits(full ^ S))}
    minimal = {S for S in forcing if all((S ^ (1 << v)) not in forcing for v in bits(S))}
    return maximal, minimal


def inflate(G, u, t):
    H = nx.convert_node_labels_to_integers(G.subgraph([v for v in G if v != u]), ordering='sorted')
    m = len(H)
    N = [i for i,v in enumerate(sorted(set(G)-{u})) if G.has_edge(u,v)]
    H.add_nodes_from(range(m,m+t))
    H.add_edges_from((m+i,m+j) for i in range(t) for j in range(i))
    H.add_edges_from((v,m+i) for v in N for i in range(t))
    return H


def profile(fam,m,t):
    return Counter((S & ((1<<m)-1),t-(S>>m).bit_count()) for S in fam)


def predicted(template,m,t,base_t):
    p = profile(template,m,base_t)
    return Counter({(A,j):comb(t,j) for A,j in p})


def main():
    tested = 0
    seeds = 0
    first_change = Counter()
    examples = {}
    for G in nx.graph_atlas_g():
        if not (1 <= len(G) <= 6):
            continue
        for u in G:
            m = len(G)-1
            f1 = families(inflate(G,u,1))
            f2 = families(inflate(G,u,2))
            f3 = families(inflate(G,u,3))
            for k in (0,1):
                assert profile(f3[k],m,3) == predicted(f2[k],m,3,2)
                if G.degree(u):
                    actual = profile(f2[k],m,2)
                    if k == 0:
                        actual = Counter({p:c for p,c in actual.items() if p[1]<=1})
                    assert actual == predicted(f1[k],m,2,1)
            if G.degree(u):
                dmin=min(s.bit_count() for s in f2[0])-min(s.bit_count() for s in f1[0])
                dmax=max(s.bit_count() for s in f2[0])-max(s.bit_count() for s in f1[0])
                first_change[dmin,dmax]+=1
                examples.setdefault((dmin,dmax),(nx.to_graph6_bytes(G,header=False).decode().strip(),u))
            if m and G.degree(u)==m:
                assert min(s.bit_count() for s in f2[0])==min(s.bit_count() for s in f1[0])+1
                if any(G.degree(v)<m for v in G):
                    assert max(s.bit_count() for s in f2[0])==m
                    assert max(s.bit_count() for s in f3[0])==m+1
            tested+=1
            seeds+=sum(1<<len(inflate(G,u,t)) for t in (1,2,3))
    print('PASS',tested,'rooted atlas graphs;',seeds,'seed sets; exact maximal/minimal templates at t=1,2,3')
    print('Nonisolated first-step (delta lower,delta upper):', sorted(first_change.items()))
    print('Witness graph6 and original root:',sorted(examples.items()))

if __name__=='__main__':
    main()
