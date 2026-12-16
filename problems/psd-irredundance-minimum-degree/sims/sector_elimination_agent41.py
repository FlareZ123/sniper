#!/usr/bin/env python3
"""Exact elimination replay for the residual-sector width lemma.
Requires NetworkX. No external graph data.
"""
import argparse
import random
from collections import Counter
from itertools import combinations
import networkx as nx


def residual_width(C, rows):
    """Return width of a constructive order keeping D last, and counters.

    C: connected nx.Graph with integer labels 0,...,n-1.
    rows: list of distinct boundary-vertex neighborhoods (not necessarily
    distinct as sets). Requires the sector-cover hypothesis in every block.
    """
    n, r = len(C), len(rows)
    assert nx.is_connected(C) and all(set(row) <= set(C) and len(row) >= 2 for row in rows)
    D = set(range(n, n+r))
    rows = {n+i: set(row) for i, row in enumerate(rows)}
    blocks = [set(b) for b in nx.biconnected_components(C)] or [set(C)]
    tree = nx.Graph()
    for i, H in enumerate(blocks):
        tree.add_node(('b', i))
        for v in H & set(nx.articulation_points(C)):
            tree.add_edge(('b', i), ('v', v))
    assert nx.is_tree(tree)
    parent = {('b', 0): None}
    for v,w in nx.bfs_edges(tree, ('b',0)): parent[w] = v
    order = list(reversed(list(parent)))
    adj = {v: set(C[v]) for v in C}
    adj.update({b:(D-{b}) | row for b,row in rows.items()})
    for b,row in rows.items():
        for v in row: adj[v].add(b)
    for H in blocks:
        for v in H: adj[v].update(H-{v})
    width = 0
    stats = Counter()
    for node in order:
        if node[0] != 'b': continue
        H = blocks[node[1]]
        p = parent[node][1] if parent[node] is not None else None
        remaining = set(H)
        candidates = H-{p}
        if len(H) >= 3:
            sectors = {v:nx.node_connected_component(C.subgraph(set(C)-H|{v}),v) for v in H}
            assert set.union(*sectors.values()) == set(C)
            assert sum(map(len,sectors.values())) == n
            spoil = {b for b,row in rows.items() if any(len(row-U)<=1 for U in sectors.values())}
            assert all(any(len(rows[b]-U)<=1 for b in spoil) for U in sectors.values())
            s = len(spoil)
            assert len(H) <= 2*s
            assert all(len(adj[b]&H)<=2 for b in spoil)
            local_bound=max(len(H)+r-s, r+1+(p is not None))
            assert local_bound<=2*r
            stats['nontrivial_blocks'] += 1
        else:
            spoil=set(); local_bound=r+1
            stats['small_blocks'] += 1
        active=set()
        while candidates:
            v=min(candidates,key=lambda v:(len(adj[v]& (spoil-active)),v))
            new=adj[v]&(spoil-active)
            if len(new)>=2: stats['high_incidence_steps']+=1
            if len(new)>=2 and p is not None:stats['high_incidence_nonroot']+=1
            assert adj[v]<= (remaining-{v})|D
            d=len(adj[v]); width=max(width,d)
            assert d<=local_bound,(len(H),r,p,d,local_bound)
            for w in adj[v]: adj[w].update(adj[v]-{w}); adj[w].discard(v)
            del adj[v]
            remaining.remove(v); candidates.remove(v); active.update(new)
    assert set(adj)==D and all(adj[b]==D-{b} for b in D)
    assert width<=max(r-1,r+1,2*r)
    return max(width,r-1),stats


def random_residual(rng):
    C=nx.Graph(); C.add_node(0)
    for _ in range(rng.randrange(1,8)):
        p=rng.choice(list(C)); n=len(C); size=rng.randrange(2,9)
        H=[p]+list(range(n,n+size-1)); C.add_edges_from(zip(H,H[1:]+H[:1]))
        for a,b in combinations(H,2):
            if rng.random()<0.2:C.add_edge(a,b)
    vs=list(C); rng.shuffle(vs)
    rows=[set(vs[i:i+2]) for i in range(0,len(vs)-1,2)]
    if len(vs)%2: rows.append({vs[-1],rng.choice(vs[:-1])})
    for _ in range(rng.randrange(0,12)):
        rows.append(set(rng.sample(vs,rng.randrange(2,min(len(vs),9)+1))))
    return C,rows


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=2000); ap.add_argument('--seed',type=int,default=411689); a=ap.parse_args()
    rng=random.Random(a.seed); stats=Counter(); strict=0
    for _ in range(a.trials):
        C,rows=random_residual(rng); w,s=residual_width(C,rows);stats.update(s); strict+=w<3*len(rows)-1
    for r in range(2,65):
        C=nx.complete_graph(2*r); rows=[{2*i,2*i+1} for i in range(r)]
        w,s=residual_width(C,rows); assert w==2*r
    # Root and nonroot with high incidence: cycle of low rows on a clique,
    # all of whose vertices see two as yet unactivated rows at the first step.
    for n in range(3,25):
        C=nx.complete_graph(n); rows=[{i,(i+1)%n} for i in range(n)]
        w,s=residual_width(C,rows); assert w==n+1;stats.update(s)
        C.add_edges_from([(0,n),(n,n+1),(n+1,0)])
        # Make 0 a cut vertex and append three rows to cover the leaf triangle.
        rows += [{0,n},{n,n+1},{n+1,0}]
        w,s=residual_width(C,rows);stats.update(s)
    print('seed',a.seed,'random residuals',a.trials,'strict improvements',strict,'tight abstract torsos',63,'cycle cases',44)
    print(dict(stats)); print('PASS')

if __name__=='__main__':main()
