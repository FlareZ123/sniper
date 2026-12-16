#!/usr/bin/env python3
"""Planted tree-of-sectors shield checks; exact PSD closure, no finite-test inference."""
import argparse
import random
from itertools import combinations
import networkx as nx

def closure(g, seeds):
    blue=set(seeds)
    while True:
        targets=set()
        for Q in nx.connected_components(g.subgraph(set(g)-blue)):
            for b in blue:
                ns=set(g[b])&Q
                if len(ns)==1:targets.update(ns)
        if not targets:return blue
        blue.update(targets)

def instance(rng, cyclic=False):
    u=rng.randrange(3 if cyclic else 1,7); r=rng.randrange(2,6)
    H=list(range(u+r)); roots=set(range(u)); G=nx.complete_graph(H)
    sectors={v:{v} for v in H}
    for v in H:
        for j in range(rng.randrange(4)):
            w=len(G); G.add_edge(w,rng.choice(sorted(sectors[v]))); sectors[v].add(w)
            for x in sorted(sectors[v]-{w}):
                if rng.random()<.25:G.add_edge(w,x)
    C=set(G); U=set.union(*(sectors[v] for v in roots)); R=C-U
    edges=[(v,rng.randrange(v)) for v in range(1,u)]
    if cyclic:
        e=rng.choice([e for e in combinations(range(u),2) if e not in edges and e[::-1] not in edges]);edges.append(e)
    for v,w in edges:
        b=len(G); G.add_edges_from([(b,rng.choice(sorted(sectors[v]))),(b,rng.choice(sorted(sectors[w])))])
    for _ in range(rng.randrange(1,5)):
        b=len(G); row=set(rng.sample(sorted(R),rng.randrange(2,min(len(R),4)+1)))
        row.update(rng.sample(sorted(U),rng.randrange(min(len(U),3)+1)))
        G.add_edges_from((b,x) for x in row)
    for _ in range(rng.randrange(4)):G.add_node(len(G))
    B=set(G)-C
    for a,b in combinations(sorted(B),2):
        if rng.random()<.35:G.add_edge(a,b)
    assert closure(G,B)==B
    return G,B,C,U,roots,sectors

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=418901);ap.add_argument('--trials',type=int,default=1000);a=ap.parse_args();rng=random.Random(a.seed)
    checks=nontrivial=hang=0
    for _ in range(a.trials):
        G,B,C,U,roots,sectors=instance(rng)
        hang+=any(len(sectors[v])>1 for v in roots)
        subsets=[set(rng.sample(sorted(B),rng.randrange(len(B)+1))) for _ in range(15)]+[set(),set(B)]
        for T in subsets:
            A=closure(G,T)
            assert A<=B
            for x in roots:
                F=closure(G,T|{x}); assert F-U==A,(G.edges(),T,x,F,A,U)
                checks+=1;nontrivial+=len(F-A)>1
    print('seed',a.seed,'instances',a.trials,'hanging',hang,'closure checks',checks,'nontrivial packets',nontrivial,'PASS')
    for _ in range(5000):
        G,B,C,U,roots,sectors=instance(rng,True)
        for T in (B-{b} for b in B):
            A=closure(G,T)
            for x in roots:
                F=closure(G,T|{x})
                if F-U!=A:
                    print('cyclic obstruction',len(G), 'edges',sorted(G.edges()),'B',sorted(B),'C',sorted(C),'U',sorted(U),'roots',sorted(roots),'sectors',{v:sorted(S) for v,S in sectors.items()},'T',sorted(T),'x',x,'added_outside',sorted((F-U)-A));return
    print('No cyclic obstruction in bounded search (not a proof)')

if __name__=='__main__':main()
