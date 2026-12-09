#!/usr/bin/env python3
"""Exact 8-mark shared-pentagon two-separator family. NetworkX 3.6.1.
Replay with surplus_eta2_joint_absorption_agent51.cpp, n=8 separator mode.
"""
import itertools as I
import networkx as nx

def independent_mask(m):
    return not any((m>>i)&1 and (m>>((i+1)%5))&1 for i in range(5))

def generate():
    out=[]
    for m in range(1,32):
        if not independent_mask(m):continue
        for q in range(1,32):
            if not independent_mask(q):continue
            G=nx.cycle_graph(5)
            G.add_nodes_from(range(5,8))
            G.add_edges_from([(5,7),(6,7)]+[(i,5) for i in range(5) if (m>>i)&1]+[(i,6) for i in range(5) if (q>>i)&1])
            if not nx.check_planarity(G)[0]:continue
            if any(all(not G.has_edge(a,b) for a,b in I.combinations(s,2)) for s in I.combinations(G,4)):continue
            # The base C5 plus isolate has an independent triple.
            if len(nx.max_weight_matching(G,maxcardinality=True))!=4:continue
            if not any(nx.is_isomorphic(G,F) for F in out):out.append(G)
    assert len(out)==1
    return out

if __name__=="__main__":
    for i,G in enumerate(generate()):
        print(i,G.number_of_edges(),*(v for e in G.edges() for v in e))
