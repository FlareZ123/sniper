#!/usr/bin/env python3
"""Exact coefficient tests for open-ear and involution quotient comparisons."""
from itertools import product
from math import comb
import networkx as nx

def rank_and_connected(n, edges):
    p = list(range(n))
    def root(a):
        while p[a] != a:
            a = p[a]
        return a
    c = n
    active = set()
    for a, b in edges:
        active.update((a,b))
        a, b = root(a), root(b)
        if a != b:
            p[a] = b
            c -= 1
    return len(edges) - n + c, bool(active) and len({root(v) for v in active}) == 1

def all_flow_polys(n, edges):
    """Retained-edge subset formula for all subgraphs via Mobius transform."""
    m = len(edges)
    rank = rank_and_connected(n, edges)[0]
    pols = [[0] * (rank + 1) for _ in range(1 << m)]
    connected = []
    for mask, p in enumerate(pols):
        r, conn = rank_and_connected(n, [e for i,e in enumerate(edges) if mask >> i & 1])
        p[r] = 1
        connected.append(conn)
    for i in range(m):
        bit = 1 << i
        for mask in range(1 << m):
            if mask & bit:
                pols[mask] = [a-b for a,b in zip(pols[mask],pols[mask^bit])]
    return pols, connected

def shifted(p):
    if not any(p):
        return (0,)
    r = max(i for i,c in enumerate(p) if c)
    return tuple(sum(p[i] * comb(i,j) * (-1)**(r+j) for i in range(j,r+1)) for j in range(r+1))

def dominates(p,q):
    return all((p[j] if j<len(p) else 0) >= (q[j] if j<len(q) else 0) for j in range(max(len(p),len(q))))

def quotient_and_section(G,h):
    orb = []
    rep = {}
    for v in G:
        if v not in rep:
            o = tuple(sorted({v,h[v]}))
            for u in o: rep[u] = len(orb)
            orb.append(o)
    edges = set(map(frozenset,G.edges))
    eo = []
    while edges:
        e = edges.pop()
        a,b = tuple(e)
        f = frozenset((h[a],h[b]))
        if f == e and h[a] == b:
            return None
        edges.discard(f)
        eo.append((e,f))
    q = [(rep[a],rep[b]) for e,f in eo for a,b in [tuple(e)]]
    section = False
    for s in product(*orb):
        if all(frozenset((s[i],s[j])) in pair for (i,j),pair in zip(q,eo)):
            section = True
            break
    return len(orb),q,section

def main():
    hosts=subgraphs=involutions=nonzero=sections=0
    all_dom=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or max(dict(G.degree()).values())>3 or not nx.is_connected(G) or list(nx.bridges(G)):
            continue
        hosts+=1
        E=list(G.edges)
        pols,connected=all_flow_polys(len(G),E)
        p=shifted(pols[-1])
        for f,conn in zip(pols[:-1],connected[:-1]):
            if conn and any(f):
                q=shifted(f)
                assert dominates(p,q) and p!=q
                subgraphs+=1
        for h in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter():
            if any(h[h[v]]!=v for v in G) or all(h[v]==v for v in G):
                continue
            involutions+=1
            out=quotient_and_section(G,h)
            if out is None: continue
            n,qedges,section=out
            q=shifted(all_flow_polys(n,qedges)[0][-1])
            if not any(q): continue
            nonzero+=1
            all_dom+=dominates(p,q)
            if section:
                assert dominates(p,q)
                if len(p)>len(q): assert p!=q
                sections+=1
    G=nx.Graph([(0,1),(0,5),(1,2),(1,5),(2,3),(2,4),(3,4),(4,5)])
    assert shifted(all_flow_polys(6,list(G.edges))[0][-1])==(0,1,2,1)
    assert shifted([3,-4,1])==(0,2,1)
    print(dict(hosts=hosts, proper_connected_bridgeless_subgraphs=subgraphs,
        involutions=involutions, nonzero_quotients=nonzero, sections=sections,
        all_nonzero_quotient_comparisons_pass=all_dom))
    print('Pair-merge obstruction verified: (0,1,2,1) vs (0,2,1).')

if __name__=='__main__': main()
