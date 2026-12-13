#!/usr/bin/env python3
"""Exact local formula and construction for minimum dual leaves of a cactus.
Exhaustive labeled-dual comparison on all eligible graph-atlas graphs and
random small cacti; stress test constructive witness on larger cacti.
Requires Python 3 and NetworkX. See manuscript for proof.
"""
from collections import defaultdict
from itertools import permutations
import argparse, random
import networkx as nx


def data(G):
    if not nx.is_connected(G):
        raise ValueError('connected cactus required')
    cycles = []
    for block in nx.biconnected_components(G):
        if len(block) <= 2:
            continue
        if set(dict(G.subgraph(block).degree()).values()) != {2}:
            raise ValueError('not cactus')
        cycles.append(frozenset(block))
    incident = {v: [] for v in G}
    for i, C in enumerate(cycles):
        for v in C:
            incident[v].append(i)
    bridges = list(nx.bridges(G))
    # Use direct bridge-cut definition, independently of optimization proof.
    active = {v: [] for v in G}
    for j, (u,v) in enumerate(bridges):
        H = G.copy(); H.remove_edge(u,v)
        component = nx.node_connected_component(H,u)
        if any(C <= component for C in cycles) and any(not C <= component for C in cycles):
            active[u].append(j); active[v].append(j)
    act_occ = [[v for v in C if len(incident[v]) >= 2 or active[v]] for C in cycles]
    terminal = {v: [] for v in G}
    for i, vs in enumerate(act_occ):
        if len(vs) == 1:
            terminal[vs[0]].append(i)
    return cycles, incident, bridges, active, act_occ, terminal


def min_leaves(G):
    cycles, incident, bridges, active, act_occ, terminal = data(G)
    n = len(cycles)
    if n <= 1:
        return 2*n
    assert all(act_occ)
    return sum(max(0,len(terminal[v])-len(incident[v])+2-len(active[v]))
               for v in G if incident[v] and (len(incident[v])>=2 or active[v]))


def feasible(T, labels, G, cycles, incident, bridges):
    sub = {}
    for v in G:
        if incident[v]:
            edges = [labels[i] for i in incident[v]]
            H = nx.Graph(edges)
            if not nx.is_connected(H): return False
            sub[v] = set(H)
    for u,v in bridges:
        if u in sub and v in sub and not sub[u]&sub[v]: return False
    off = set(G)-set(sub)
    for K in nx.connected_components(G.subgraph(off)):
        nbr = {v for u in K for v in G[u] if v not in K}
        allowed = set(T)
        for v in nbr:
            allowed &= sub[v]
        if not allowed: return False
    return True


def exhaustive(G):
    cycles, incident, bridges, active, act_occ, terminal = data(G)
    n = len(cycles)
    if n <= 1: return 2*n
    trees = sorted(nx.nonisomorphic_trees(n+1),key=lambda T:sum(d==1 for _,d in T.degree()))
    for T in trees:
        for labels in permutations(T.edges()):
            if feasible(T, labels,G,cycles,incident,bridges):
                return sum(d==1 for _,d in T.degree())
    raise AssertionError('no dual')


def construct(G):
    cycles, incident, bridges, active, act_occ, terminal = data(G)
    n = len(cycles)
    if n == 0: return nx.empty_graph(1),[]
    # Each cyclic vertex gets a labeled local path. For each occurrence, the
    # two endpoints can map independently to canonical cycle endpoints.
    paths, port, covered = {}, {}, {}
    for v in G:
        q = len(incident[v]); b = len(active[v]);
        path = list(incident[v]);
        if q >= 2:
            nonterm = [i for i in path if i not in terminal[v]]
            ends = (nonterm+[i for i in path if i in terminal[v]])[:2]
            path = [ends[0]]+[i for i in path if i not in ends]+[ends[1]]
        paths[v] = path
        # First use active bridge ports on terminal local free endpoints.
        free = []
        if q:
            if path[0] in terminal[v]: free.append(0)
            if path[-1] in terminal[v]: free.append(q)
        for j,p in zip(active[v],free): port[v,j] = p
        for j in active[v]: port.setdefault((v,j),0)
        for j,(u,w) in enumerate(bridges):
            if v in (u,w): port.setdefault((v,j),0)
        ports = {port[v,j] for j in active[v]}
        for i,C in enumerate(path):
            covered[v,C] = (i>0 or i in ports, i+1<q or i+1 in ports)
    flip = {}
    for i,C in enumerate(cycles):
        assigned = set()
        for v in C:
            cov = covered[v,i]
            # Greedy orientation covers a still-uncovered endpoint if possible.
            if cov.count(True)==1:
                desired = 0 if 0 not in assigned else 1
                f = bool(cov[0]) != (desired==0)
            else: f = False
            flip[v,i] = int(f)
            assigned.update(j^int(f) for j in range(2) if cov[j])
    uf = nx.utils.UnionFind()
    for v,path in paths.items():
        for i in range(len(path)+1): uf[("v",v,i)]
        for j,C in enumerate(path):
            for k in range(2): uf.union(("v",v,j+k),("C",C,k^flip[v,C]))
    for j,(u,v) in enumerate(bridges):
        uf.union(("v",u,port[u,j]),("v",v,port[v,j]))
    labels = [(uf[("C",i,0)],uf[("C",i,1)]) for i in range(n)]
    T = nx.Graph(labels)
    assert nx.is_tree(T) and len(T)==n+1 and len(T.edges)==n
    assert feasible(T,labels,G,cycles,incident,bridges)
    return T,labels


def random_cactus(rng,n,bridges=8):
    G=nx.Graph(); G.add_node(0)
    # Blocks are attached at one existing vertex. This generates arbitrary
    # bridge trees and cycle-incidence patterns, not just bouquets.
    ops=['cycle']*n+['bridge']*rng.randrange(bridges+1); rng.shuffle(ops)
    for op in ops:
        v=rng.choice(list(G)); k=1 if op=='bridge' else rng.randrange(2,6)
        new=list(range(len(G),len(G)+k));
        nx.add_path(G,[v]+new)
        if op=='cycle': G.add_edge(new[-1],v)
    return G


def check(G, brute=False):
    want=min_leaves(G)
    T,_=construct(G)
    got=sum(d==1 for _,d in T.degree())
    assert got==want,(list(G.edges()),want,got)
    if brute: assert exhaustive(G)==want,(list(G.edges()),want,exhaustive(G))


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--seed',type=int,default=8151)
    ap.add_argument('--small',type=int,default=500); ap.add_argument('--large',type=int,default=200)
    a=ap.parse_args(); rng=random.Random(a.seed)
    atlas=0
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G):
            try: data(G)
            except ValueError: continue
            check(G,True); atlas+=1
    for _ in range(a.small): check(random_cactus(rng,rng.randrange(1,7)),True)
    for _ in range(a.large): check(random_cactus(rng,rng.randrange(7,51),25))
    print(f'PASS atlas {atlas}; random exact {a.small}; larger construction {a.large}; seed {a.seed}')

if __name__=='__main__': main()
