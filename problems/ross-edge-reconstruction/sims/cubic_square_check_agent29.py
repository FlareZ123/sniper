#!/usr/bin/env python3
"""Finite diagnostics for the analytic cubic-square theorem; not proof by enumeration."""
import itertools as it
import random
from collections import Counter
import networkx as nx

def squares(G):
    F = {frozenset(e): 0 for e in G.edges}
    d = dict.fromkeys(G,0)
    for a,b in it.combinations(G,2):
        for c,e in it.combinations(set(G[a])&set(G[b]),2):
            if a+b > c+e or (a+b==c+e and tuple(sorted((a,b)))>tuple(sorted((c,e)))): continue
            for u,v in [(a,c),(c,b),(b,e),(e,a)]: F[frozenset((u,v))]+=1
            for u in (a,b,c,e): d[u]+=1
    return F,d

def twins(G):
    return len({frozenset(G[u]) for u in G}) != len(G)

def card(G,e):
    H=G.copy();H.remove_edge(*e);return H

def triple_ambiguous(G, triple):
    D=card(G,triple[0]); cards=[card(G,e) for e in triple[1:]]
    a,b=tuple(triple[0])
    for x,y in [(a,b),(b,a)]:
        for z in G:
            if z in (x,y) or G.has_edge(x,z): continue
            H=D.copy();H.add_edge(x,z)
            types=[]
            for t in H[z]:
                if t in (x,y) or H.has_edge(y,t): continue
                C=card(H,(z,t)); R=C.copy();R.add_edge(y,t)
                if not nx.is_isomorphic(G,R): continue
                types.append([nx.is_isomorphic(C,B) for B in cards])
            if any(p[0] and q[1] for i,p in enumerate(types) for j,q in enumerate(types) if i!=j): return True
    return False

def main():
    patterns=Counter();edges=list(it.combinations(range(4),2))
    for mask in range(64):
        F=nx.Graph();F.add_nodes_from(range(4));F.add_edges_from(e for i,e in enumerate(edges) if mask>>i&1)
        for t in it.permutations(range(4),3):
            deg=[F.degree(x) for x in t]
            if deg[0]-deg[1]==2 and deg[1]==deg[2]:
                assert nx.is_isomorphic(F,nx.star_graph(3));patterns['200-star']+=1
            if deg[0]==deg[1] and deg[0]-deg[2]==2:
                assert sorted(dict(F.degree()).values())==[0,2,2,2];patterns['220-triangle']+=1
    rng=random.Random(301829);stats=Counter();checked=0
    graphs=[nx.cubical_graph(),nx.circular_ladder_graph(5),nx.circular_ladder_graph(6)]
    for n in range(8,33,2):
        graphs.extend(nx.random_regular_graph(3,n,seed=rng.randrange(2**32)) for _ in range(400))
    for G in graphs:
        if not nx.is_connected(G) or any(nx.triangles(G).values()) or twins(G):continue
        c,d=squares(G)
        if not max(c.values()):continue
        assert all(v<=3 for v in d.values()) and all(v<=2 for v in c.values())
        assert all(sum(c[frozenset((u,v))] for v in G[u])==2*d[u] for u in G)
        e0=[e for e,v in c.items() if v==0];e2=[e for e,v in c.items() if v==2]
        assert len(e0)!=1
        if max(d.values())==3 and not nx.is_isomorphic(G,nx.cubical_graph()):
            assert len(e0)>=2
            stats['noncube-d3']+=1
        if not e2:stats['disjoint']+=1;continue
        if not e0:
            if max(d.values())==3:assert nx.is_isomorphic(G,nx.cubical_graph());stats['cube']+=1
            else:assert set(d.values())=={2};stats['all-d2']+=1
            continue
        triple=[e2[0],*e0[:2]];stats['200']+=1
        if checked<80 and len(G)<=20:
            assert not triple_ambiguous(G,triple);checked+=1
    print('four-neighbor pattern checks:',dict(patterns))
    print('sampled structural cases:',dict(stats))
    print('direct arbitrary-rival triple checks:',checked,'PASS')
if __name__=='__main__': main()
