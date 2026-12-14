#!/usr/bin/env python3
"""Exact regression of the forest-height marking lemma, conditional on a given integer height.
The topological existence argument is in the manuscript, not implemented here.
"""
import argparse
import itertools
import random
import networkx as nx


def check(g, f, height, seeds, pairs, roots=None):
    n = len(g)
    assert nx.is_forest(f) and nx.is_connected(g)
    assert set(f) <= set(g)
    assert set(seeds) <= set(f)
    assert all(v in seeds for v in f if f.degree(v) <= 1)
    assert all(abs(height[u]-height[v]) <= 1 for u,v in g.edges)
    assert all(height[u]==height[v] for u,v in g.edges if not f.has_edge(u,v))
    assert set(pairs)==set(f)-set(seeds)
    assert all(len(set(ab))==2 and all(f.has_edge(v,u) for u in ab) for v,ab in pairs.items())
    nonflat=nx.Graph()
    nonflat.add_nodes_from(f)
    nonflat.add_edges_from((u,v) for u,v in f.edges if height[u]!=height[v])
    comps=list(nx.connected_components(nonflat))
    cid={u:i for i,C in enumerate(comps) for u in C}
    q=nx.Graph();q.add_nodes_from(range(len(comps)))
    flat_edges=[(u,v) for u,v in f.edges if height[u]==height[v]]
    q.add_edges_from((cid[u],cid[v]) for u,v in flat_edges)
    assert nx.is_forest(q)
    p={}
    for C in nx.connected_components(q):
        root=min(C) if roots is None else roots.choice(sorted(C))
        p.update(nx.bfs_predecessors(q,root))
    marks=set(seeds)
    turn_marks={v for v,(a,b) in pairs.items() if (height[a]-height[v])*(height[b]-height[v])==1}
    marks.update(turn_marks)
    for u,v in flat_edges:
        marks.add(u if p.get(cid[v])==cid[u] else v)
    assert len(marks)<=len(seeds)+len(flat_edges)+len(turn_marks)
    d=dict(nx.all_pairs_shortest_path_length(g))
    m=sorted(marks)
    codes={tuple(d[x][r]-d[x][m[0]] for r in m[1:]) for x in f}
    assert len(codes)==len(f), (list(f.edges),list(g.edges),height,seeds,pairs,m)
    for x in f:
        lo=max(height[r]-d[x][r] for r in m)
        hi=min(height[r]+d[x][r] for r in m)
        assert lo<=height[x]<=hi and hi-lo<=1
        if len(f)>1:
            assert any(d[x][a]+d[x][b] <= d[a][b]+1 for a,b in itertools.combinations(m,2))
    return len(flat_edges),len(turn_marks)


def exhaustive(max_order):
    total=0
    for n in range(2,max_order+1):
        for f0 in nx.nonisomorphic_trees(n):
            f=nx.convert_node_labels_to_integers(f0)
            rooted=list(nx.bfs_edges(f,0))
            leaves={v for v in f if f.degree(v)==1}
            choices=[list(itertools.combinations(f[v],2)) for v in f if v not in leaves]
            for inc in itertools.product((-1,0,1),repeat=n-1):
                h={0:0}
                for (u,v),z in zip(rooted,inc):h[v]=h[u]+z
                ch=[(u,v) for u,v in itertools.combinations(f,2) if h[u]==h[v] and not f.has_edge(u,v)]
                for mask in range(1<<len(ch)):
                    g=f.copy();g.add_edges_from(e for i,e in enumerate(ch) if mask>>i&1)
                    for p in itertools.product(*choices):
                        pairs=dict(zip((v for v in f if v not in leaves),p))
                        check(g,f,h,leaves,pairs);total+=1
    return total


def random_cases(num, seed):
    rng=random.Random(seed); accepted=0
    for _ in range(num):
        n=rng.randrange(2,30)
        t=nx.random_labeled_tree(n,seed=rng.randrange(1<<32))
        f=t.copy()
        for e in list(f.edges):
            if rng.random()<0.18:f.remove_edge(*e)
        # Give all original-tree edges outside F increment zero. Additional chords are flat.
        h={0:0}
        for u,v in nx.bfs_edges(t,0):h[v]=h[u]+(rng.choice((-1,0,1)) if f.has_edge(u,v) else 0)
        g=t.copy();g.add_edges_from((u,v) for u,v in itertools.combinations(t,2) if h[u]==h[v] and rng.random()<0.25)
        S={v for v in f if f.degree(v)<=1 or rng.random()<0.10}
        P={v:tuple(rng.sample(list(f[v]),2)) for v in f if v not in S}
        check(g,f,h,S,P,roots=rng);accepted+=1
    return accepted

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--exhaustive',type=int,default=5);ap.add_argument('--random',type=int,default=10000);ap.add_argument('--seed',type=int,default=20261214);a=ap.parse_args()
    print('exhaustive valid height/forest/pair/chord cases',exhaustive(a.exhaustive))
    print('random disconnected forest cases',random_cases(a.random,a.seed))
