#!/usr/bin/env python3
"""Exact local checks of protected-arm one-deletion transfer; NetworkX."""
import itertools as it
import random
import networkx as nx
from importlib.machinery import SourceFileLoader
from pathlib import Path
prior = SourceFileLoader('prior', str(Path(__file__).with_name('check-near-heavy-shores-agent23.py'))).load_module()


def gadget(B, stubs):
    ports = set(stubs)
    protected = set(ports)
    arms = {}
    for z in B:
        arms[z] = []
        for C in nx.connected_components(B.subgraph(set(B)-{z})):
            if sum(p in C for p in stubs) == 1:
                C = set(C)
                protected.update(C | {z})
                arms[z].append(C)
    H = prior.bridgeless_gadget(B, protected)
    for z, cs in arms.items():
        for C in cs:
            for u, v in B.subgraph(C | {z}).edges():
                while H.number_of_edges(u,v) < B.number_of_edges(u,v):
                    H.add_edge(u,v)
    return H, arms, protected


def cuts(H):
    vs = list(H)
    for bits in range(1,1 << (len(vs)-1)):
        S = {v for i,v in enumerate(vs) if bits >> i & 1}
        if sum((u in S) != (v in S) for u,v in H.edges()) == 2:
            yield S
            yield set(H)-S


def main():
    rng = random.Random(231203)
    graphs = [G for G in nx.graph_atlas_g() if len(G)>1 and nx.is_connected(G)]
    for _ in range(300):
        n = rng.randrange(3,13)
        G = nx.random_labeled_tree(n, seed=rng.randrange(1 << 30))
        for u,v in it.combinations(range(n),2):
            if rng.random()<.12: G.add_edge(u,v)
        graphs.append(G)
    cases = partitions = bad = lifts = safe = 0
    for G in graphs:
        B = nx.MultiGraph(G)
        for u,v in list(nx.bridges(G)):
            B.add_edge(u,v)
        for u,v in G.edges():
            if rng.random()<.15: B.add_edge(u,v)
        stubs = rng.choices(list(B), k=4)
        ports = set(stubs)
        H, arms, M = gadget(B, stubs)
        assert nx.is_connected(H) and not list(nx.bridges(H))
        assert M <= set(H)
        cases += 1
        for z in H:
            cs = list(nx.connected_components(H.subgraph(set(H)-{z})))
            assert prior.partitions(B,ports,z)==prior.partitions(H,ports,z)
            partitions += 1
            for C in arms[z]:
                assert C in cs
                assert sorted(tuple(sorted(e)) for e in B.subgraph(C|{z}).edges()) == sorted(tuple(sorted(e)) for e in H.subgraph(C|{z}).edges())
            rootcs = [C for C in cs if C & ports]
            if any(len(ports-C)<=1 and sum(p in C for p in stubs)>=2 for C in rootcs) or all(sum(p in C for p in stubs)>=2 for C in rootcs):
                safe += 1
                continue
            bad += 1
            for S in cuts(H):
                if sum(p in S for p in stubs)!=1: continue
                for C in rootcs:
                    if not C <= S: continue
                    assert C in arms[z]
                    assert z not in S
                    assert S==C
                    assert sum((u in C)!=(v in C) for u,v in B.edges())==2
                    lifts += 1
    print(f'PASS graphs={cases} deletion_partitions={partitions} safe={safe} bad={bad} exact_minority_lifts={lifts}')

if __name__=='__main__': main()
