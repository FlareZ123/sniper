#!/usr/bin/env python3
"""Spoke/sink BFS endpoint construction, arbitrary horizontal edges.

Spoke vertices (i,k) have height k>=1, sink vertices (-2,j) have
height L+1 when their incident terminals all have length L. Root (-1,0).
All horizontal edges are supplied explicitly. No tree edge is marked by
this algorithm. Validation uses actual unweighted graph distances.
"""
from collections import defaultdict
from itertools import combinations
import random
import argparse
import networkx as nx
from endpoint_two_layer128 import construct as incidence_construct

ROOT = (-1, 0)


def construct(lengths, N, parents, horizontal, gate):
    n, m = len(lengths), len(N)
    tips = [(i, l) for i, l in enumerate(lengths)]
    sinks = [(-2, j) for j in range(m)]
    I = nx.Graph()
    I.add_nodes_from(tips + sinks)
    G = nx.Graph()
    G.add_node(ROOT)
    h = {ROOT: 0}
    for i, l in enumerate(lengths):
        assert l >= 1
        prev = ROOT
        for k in range(1, l+1):
            v = (i,k)
            h[v] = k
            G.add_edge(prev, v)
            prev = v
    for j, S in enumerate(N):
        assert len(S) >= 2 and parents[j] in S
        assert len({lengths[i] for i in S}) == 1
        z = sinks[j]
        h[z] = lengths[parents[j]] + 1
        I.add_edges_from((tips[i], z) for i in S)
        G.add_edges_from((tips[i], z) for i in S)
    G.add_edges_from(horizontal)
    assert all(h[u] == h[v] and u != v and u != ROOT for u,v in horizontal)
    assert gate in G and gate != ROOT
    assert min(dict(G.degree()).values()) >= 2
    assert nx.is_connected(G.subgraph(set(G)-{ROOT}))
    # Extend incidence components to the full spokes, including unused ones.
    modules = list(nx.connected_components(I))
    owner = {}
    for a, Q in enumerate(modules):
        for i,k in Q:
            if i == -2:
                owner[i,k] = a
            else:
                for t in range(1,k+1):
                    owner[i,t] = a
    H = nx.Graph()
    H.add_edges_from(horizontal)
    comps = list(nx.connected_components(H))
    J = nx.Graph()
    J.add_nodes_from(('M',a) for a in range(len(modules)))
    for b, Q in enumerate(comps):
        J.add_edges_from((('M',owner[v]), ('H',b)) for v in Q)
    assert nx.is_connected(J)
    T = nx.bfs_tree(J, ('M',owner[gate]))
    marks = {ROOT, gate}
    local = {owner[gate]: gate}
    chosen = {}
    for b, Q in enumerate(comps):
        pa = next(T.predecessors(('H',b)))[1]
        root = next(v for v in Q if owner[v] == pa)
        for u,v in nx.bfs_edges(H.subgraph(Q), root):
            chosen[frozenset((u,v))] = v
            marks.add(v)
        for u,v in H.subgraph(Q).edges():
            if frozenset((u,v)) not in chosen:
                chosen[frozenset((u,v))] = v if u == root else u
                marks.add(chosen[frozenset((u,v))])
        for _,a in T.successors(('H',b)):
            local[a] = next(v for v in Q if owner[v] == a)
            assert local[a] in marks
    assert len(local) == len(modules)
    for a,Q in enumerate(modules):
        branches = sorted(i for i,k in Q if i != -2)
        js = sorted(k for i,k in Q if i == -2)
        if not js:
            assert len(branches) == 1
            continue
        B = {i:k for k,i in enumerate(branches)}
        n0 = len(B)
        N0 = [frozenset(B[i] for i in N[j]) for j in js]
        P0 = [B[parents[j]] for j in js]
        g = local[a]
        g0 = B[g[0]] if g[0] != -2 else n0 + js.index(g[1])
        complete = all(len(S) == n0 for S in N0)
        if complete and (n0 == 2 or len(js) == 1):
            edges = [(i,n0+j) for j,S in enumerate(N0) for i in sorted(S) if i != P0[j]]
            if len(js) == 1:
                use = None if g0 == n0 else (next(i for i,z in edges) if g0 == P0[0] else g0)
                ends = [z if i == use else i for i,z in edges]
            else:
                ends = [i if z == g0 else z for i,z in edges]
        else:
            edges,ends = incidence_construct(n0,N0,P0)
        verts = [tips[i] for i in branches] + [sinks[j] for j in js]
        for (u,v),w in zip(edges,ends):
            chosen[frozenset((verts[u],verts[v]))] = verts[w]
            marks.add(verts[w])
    expected = {frozenset((tips[i],sinks[j])) for j,S in enumerate(N) for i in S if i != parents[j]}
    expected |= {frozenset((u,v)) for u,v in horizontal}
    assert set(chosen) == expected
    assert all(v in e for e,v in chosen.items())
    assert marks == {ROOT,gate,*chosen.values()}
    assert len(chosen) == G.number_of_edges()-len(G)+1
    assert set(sinks) <= marks
    classes = defaultdict(list)
    for i,l in enumerate(lengths):
        classes[tuple(j for j,S in enumerate(N) if i in S)].append(i)
    for N0,branches in classes.items():
        unmarked = sum(not any((i,k) in marks for k in range(1,lengths[i]+1)) for i in branches)
        assert unmarked <= bool(N0)
    for Q in comps:
        assert len(Q-marks) <= 1
    return G,h,marks


def check(lengths,N,parents,H,gate):
    G,h,M = construct(lengths,N,parents,H,gate)
    assert nx.single_source_shortest_path_length(G,ROOT) == h
    D = dict(nx.all_pairs_shortest_path_length(G))
    codes = {tuple(D[x][s]-h[x] for s in M) for x in G}
    assert len(codes) == len(G), (lengths,N,parents,H,gate,M)
    return len(G), nx.is_biconnected(G)


def run(seed, trials):
    rng = random.Random(seed)
    cases = vertices = biconn = unused = mult = 0
    for _ in range(trials):
        n = rng.randrange(2, 10)
        lengths = [rng.randrange(1,6) for i in range(n)]
        # Equal-height terminal groups, with repeated neighborhoods allowed.
        if rng.random() < .4:
            lengths = [rng.randrange(1,7)]*n
        groups = defaultdict(list)
        for i,l in enumerate(lengths): groups[l].append(i)
        N = []
        for group in groups.values():
            if len(group) < 2: continue
            for _ in range(rng.randrange(0,7)):
                N.append(frozenset(rng.sample(group,rng.randrange(2,len(group)+1))))
        parents = [rng.choice(sorted(S)) for S in N]
        h = defaultdict(list)
        G0 = nx.Graph()
        for i,l in enumerate(lengths):
            for k in range(1,l+1):
                h[k].append((i,k))
                G0.add_node((i,k))
                if k > 1: G0.add_edge((i,k-1),(i,k))
        for j,S in enumerate(N):
            h[lengths[parents[j]]+1].append((-2,j))
            G0.add_edges_from(((i,lengths[i]),(-2,j)) for i in S)
        num_modules = nx.number_connected_components(G0)
        H = []
        prob = rng.uniform(.0, .8)
        for level in h.values():
            H += [(u,v) for u,v in combinations(level,2) if rng.random() < prob]
        G = G0.copy(); G.add_edges_from(H)
        G.add_edges_from((ROOT,(i,1)) for i in range(n))
        if min(dict(G.degree()).values()) < 2 or not nx.is_connected(G.subgraph(set(G)-{ROOT})):
            continue
        for gate in rng.sample(sorted(set(G)-{ROOT}),min(3,len(G)-1)):
            k,b = check(lengths,N,parents,H,gate)
            cases+=1; vertices+=k; biconn+=b
            unused += any(not any(i in S for S in N) for i in range(n))
            mult += num_modules>1
    print(dict(seed=seed,trials=trials,cases=cases,vertices=vertices,biconnected=biconn,unused_spokes=unused,multiple_modules=mult))

if __name__ == '__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--seed',type=int,default=128); ap.add_argument('--trials',type=int,default=10000)
    a=ap.parse_args(); run(a.seed,a.trials)
