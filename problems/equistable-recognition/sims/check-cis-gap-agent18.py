#!/usr/bin/env python3
"""Finite regression of the Tao–Yang–Zang CIS/triangle gap extension."""
from itertools import product, combinations
import random
import networkx as nx

def construct(n, clauses):
    G = nx.Graph()
    G.add_nodes_from((0,i) for i in range(-n,n+1) if i)
    G.add_edges_from(((0,i),(0,-i)) for i in range(1,n+1))
    blocks=[]
    for j,c in enumerate(clauses,1):
        Z=set(range(1,n+1))-{abs(x) for x in c}
        H=[(j,0)]+[(j,s*i) for i in sorted(Z) for s in (-1,1)]
        G.add_nodes_from(H)
        G.add_edges_from(((j,i),(j,-i)) for i in Z)
        G.add_edges_from(((0,l),v) for l in c for v in H)
        G.add_edges_from(((0,s*i),(j,s*i)) for i in Z for s in (-1,1))
        for K in blocks: G.add_edges_from(product(H,K))
        blocks.append(H)
    return G

def check(n, clauses):
    clauses=list(clauses)+[(n+1,), (n+2,)]
    n+=2
    G=construct(n,clauses)
    assignments=[frozenset(s*i for i,s in enumerate(signs,1)) for signs in product((-1,1),repeat=n)]
    sat=[I for I in assignments if all(not I.isdisjoint(c) for c in clauses)]
    M={frozenset(S) for S in nx.find_cliques(nx.complement(G))}
    expected={frozenset((0,l) for l in I) for I in sat}
    for I in assignments:
        for j,c in enumerate(clauses,1):
            if I.isdisjoint(c):
                Z=set(range(1,n+1))-{abs(x) for x in c}
                expected.add(frozenset({(0,l) for l in I}|{(j,0)}|{(j,-l) for l in I if abs(l) in Z}))
    assert M==expected
    cliques=[frozenset(K) for K in nx.find_cliques(G)]
    for S in M:
        if any(j for j,l in S): assert all(S&K for K in cliques)
    assert all(S&K for S in M for K in cliques)==(not sat)
    for I in sat:
        S=frozenset((0,l) for l in I)
        c,d=(len(clauses)-1,0),(len(clauses),0)
        assert G.has_edge(c,d) and c not in S and d not in S
        assert not (set(G[c])&set(G[d])&S)
    return len(G),len(M),len(cliques),bool(sat)

def main():
    unit=[(1,),(-1,),(2,),(-2,)]
    tests=[(2,C) for k in range(len(unit)+1) for C in combinations(unit,k)]
    rng=random.Random(18)
    pool=unit+list(product((1,-1),(2,-2)))
    for _ in range(30): tests.append((2,rng.sample(pool,rng.randint(1,5))))
    results=[check(n,C) for n,C in tests]
    print('cases',len(results),'SAT',sum(r[3] for r in results),'UNSAT',sum(not r[3] for r in results))
    print('total MIS',sum(r[1] for r in results),'total max cliques',sum(r[2] for r in results),'largest graph',max(r[0] for r in results))
    print('PASS')
if __name__=='__main__': main()
