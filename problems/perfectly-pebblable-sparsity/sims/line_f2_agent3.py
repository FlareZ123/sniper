#!/usr/bin/env python3
"""Independent constructive diagnostics for F_2(L(H)) >= (5n-e)/3.
Requires Python 3 and networkx. No random unseeded steps.
The barrier is found by exhaustive vertex subsets on small H, rather than
using Gallai-Edmonds machinery. The proof itself is analytic.
"""
import argparse
import itertools
import random
import networkx as nx

def score(H, edges):
    E = nx.Graph()
    E.add_edges_from(edges)
    return len(edges) + 2 * nx.number_connected_components(E)

def matching(H):
    return nx.max_weight_matching(H, maxcardinality=True)

def construct(H):
    H = nx.convert_node_labels_to_integers(H)
    H.remove_nodes_from(list(nx.isolates(H)))
    n = len(H)
    if n == 0:
        return 0, 0, 0, 0
    V = sorted(H)
    # Exhaustively find a maximum-cardinality maximum-deficiency barrier.
    best = None
    for mask in range(1 << n):
        X = {V[i] for i in range(n) if mask >> i & 1}
        comps = list(nx.connected_components(H.subgraph(set(V) - X)))
        d = sum(len(C) % 2 for C in comps) - len(X)
        key = (d, len(X))
        if best is None or key > best[0]:
            best = (key, X, comps)
    (deficiency, _), X, comps = best
    assert deficiency == n - 2*len(matching(H))
    assert all(len(C) % 2 for C in comps)
    for C in comps:
        for v in C:
            assert 2*len(matching(H.subgraph(C - {v}))) == len(C)-1
    bad = {i for i,C in enumerate(comps)
           if len(C)==1 or 2*H.subgraph(C).number_of_edges()+4 < 3*len(C)}
    sigma = sum((H.degree(v)-3)**2 for v in H)
    B = nx.Graph()
    B.add_nodes_from((0,x) for x in X)
    B.add_nodes_from((1,i) for i in range(len(comps)))
    for i,C in enumerate(comps):
        cut = sum(1 for v in C for x in H[v] if x in X)
        sig = sum((H.degree(v)-3)**2 for v in C)
        if i in bad:
            assert cut >= 3-sig
        for x in X:
            if any(H.has_edge(x,v) for v in C):
                B.add_edge((0,x),(1,i),weight=1+(i in bad))
    # Max-cardinality weighted matching saturates X and maximizes bad coverage.
    MB = nx.max_weight_matching(B,maxcardinality=True)
    assert len(MB)==len(X)
    match = {}
    for a,b in MB:
        if a[0]==1:
            a,b=b,a
        assert a[0]==0 and b[0]==1
        match[b[1]]=a[1]
    u = len(bad-set(match))
    assert 3*u <= sigma
    E = set()
    def add(es):
        E.update(tuple(sorted(e)) for e in es)
    unmatched_singletons=[]
    for i,C in enumerate(comps):
        if i in match:
            x=match[i]
            v=next(v for v in sorted(C) if H.has_edge(x,v))
            add([(x,v)])
            add(matching(H.subgraph(C-{v})))
        elif i not in bad:
            add(H.subgraph(C).edges())
        elif len(C)>1:
            v=min(C)
            add(matching(H.subgraph(C-{v})))
            add([(v,next(w for w in sorted(H[v]) if w in C))])
        else:
            v=next(iter(C)); unmatched_singletons.append(v)
    for v in unmatched_singletons:
        assert all(w in X for w in H[v])
        add([(v,min(H[v]))])
    assert set(itertools.chain.from_iterable(E))==set(H)
    assert all(H.has_edge(*e) for e in E)
    val=score(H,E)
    assert 2*val>=3*n-u
    L=nx.line_graph(H)
    target=5*len(L)-L.number_of_edges()
    assert 3*val>=target
    assert target==sum(d*(6-d)//1 for _,d in H.degree())//2
    return val,target,u,len(X)

def main():
    p=argparse.ArgumentParser();p.add_argument('--random',type=int,default=120);a=p.parse_args()
    R=random.Random(137)
    graphs=list(nx.graph_atlas_g())
    for i in range(a.random):
        n=8+i%6
        g=nx.gnp_random_graph(n,0.12+0.07*(i%9),seed=R.randrange(1<<32))
        graphs.append(g)
    stats={'graphs':0,'unmatched_bad':0,'nonempty_barriers':0,'min_integer_slack':None}
    for g in graphs:
        val,target,u,x=construct(g)
        stats['graphs']+=1
        stats['unmatched_bad']+=u
        stats['nonempty_barriers']+=(x>0)
        s=3*val-target
        stats['min_integer_slack']=s if stats['min_integer_slack'] is None else min(stats['min_integer_slack'],s)
    print('PASS',stats)
if __name__=='__main__':main()
