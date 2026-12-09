#!/usr/bin/env python3
"""A14: exact one-double parity factor vs one near-perfect matching.

Requires networkx. Exhaustively checks all connected labeled 3x3 and 3x5
bipartite graphs (both sides tested), plus seeded larger cases.  The direct
factor DP never uses common-neighbor matching or the transport argument.
"""
import argparse
import itertools
import math
import random
from collections import Counter
import networkx as nx

def direct_factor(G, A, B):
    """Literal DP: exactly one A vertex selects two distinct B edges."""
    idx = {b:i for i,b in enumerate(B)}
    states = {(0,0)}
    for a in A:
        masks = [1 << idx[b] for b in G[a]]
        pairs = [x|y for x,y in itertools.combinations(masks,2)]
        states = {(s^x,k) for s,k in states for x in masks} | {
            (s^x,1) for s,k in states if k == 0 for x in pairs
        }
    return (0,1) in states

def common_graph(G, A, B):
    H = nx.Graph()
    H.add_nodes_from(A)
    for b in B:
        for u,v in itertools.combinations(sorted(G[b]),2):
            if not H.has_edge(u,v):
                H.add_edge(u,v,witness=b)
    return H

def matching_factor(G, A, B):
    """Return the literal factor, or None, using the transport proof."""
    assert nx.is_connected(G) and len(A)%2
    H = common_graph(G,A,B)
    M = nx.max_weight_matching(H,maxcardinality=True)
    if 2*len(M) != len(A)-1:
        return None
    if nx.is_tree(G) and all(G.degree(b)%2 for b in B):
        return None
    f = {}
    for u,v in M:
        f[u] = f[v] = H[u][v]["witness"]
    hole, = set(A)-f.keys()
    cycles = nx.cycle_basis(G)
    if cycles:
        C = cycles[0]
        if C[0] not in A:
            C = C[1:] + C[:1]
        route = nx.shortest_path(G,hole,C[0]) + C[1:] + [C[0]]
    else:
        b = next(b for b in B if G.degree(b)%2 == 0)
        prefix = nx.shortest_path(G,hole,b)
        assert f.get(prefix[-2]) is not None or len(prefix) == 2
        route = prefix[:-1]
        # At the reached hole, an even-degree B cannot have all its other
        # (odd number of) neighbors assigned to it.
        # The final step is chosen dynamically after the prefix transports.
        final_b = b
    def step(u,b,v):
        assert u not in f and v in f and G.has_edge(u,b) and G.has_edge(v,b)
        if f[v] != b:
            return set(f.items()) | {(u,b),(v,b)}
        del f[v]
        f[u] = b
        return None
    assert route[0] == hole and len(route)%2
    for i in range(0,len(route)-2,2):
        F = step(*route[i:i+3])
        if F is not None:
            return F
    if not cycles:
        u = route[-1]
        v = next(v for v in G[final_b] if v != u and f[v] != final_b)
        return step(u,final_b,v)
    raise AssertionError("closed cycle must complete the factor")

def verify_and_color(G,A,B,F):
    deg = Counter(v for e in F for v in e)
    assert all(G.has_edge(*e) for e in F)
    doubles = [a for a in A if deg[a] == 2]
    assert len(doubles)==1 and all(deg[a] in (1,2) for a in A)
    assert all(deg[b]%2==0 for b in B)
    a0=doubles[0]
    b0,b1=sorted(b for a,b in F if a==a0)
    colors={}
    for b in B:
        xs=sorted(a for a,c in F if c==b)
        if not xs: continue
        if b in (b0,b1):
            xs.remove(a0)
            xs.insert(0,a0)
        marker = 2 if b==b1 else 1
        for i,a in enumerate(xs):
            colors[a,b] = marker if i<2 else 3-marker
    counts={v:[0,0,0] for v in G}
    for a,b in G.edges():
        if a not in A: a,b=b,a
        c=colors.get((a,b),0)
        counts[a][c]+=1; counts[b][c]+=1
    assert colors[a0,b0]==1 and colors[a0,b1]==2
    for u,v in G.edges():
        assert math.gcd(*(counts[u][i]-counts[v][i] for i in range(3)))==1

def check(G,A,B):
    for X,Y in ((A,B),(B,A)):
        if len(X)%2==0: continue
        F=matching_factor(G,X,Y)
        want=direct_factor(G,X,Y)
        assert (F is not None)==want, (list(G.edges()),X)
        if F is not None:
            verify_and_color(G,set(X),Y,F)
    return 2

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--full",action="store_true",help="also exhaust 3x5")
    args=parser.parse_args()
    labeled=checks=0
    for a,b in [(3,3)]+([(3,5)] if args.full else []):
        A=list(range(a));B=list(range(a,a+b))
        edges=list(itertools.product(A,B))
        for mask in range(1<<len(edges)):
            if mask.bit_count()<a+b-1: continue
            G=nx.Graph();G.add_nodes_from(A+B)
            G.add_edges_from(e for i,e in enumerate(edges) if mask>>i&1)
            if nx.is_connected(G):
                labeled+=1;checks+=check(G,A,B)
    rng=random.Random(14124)
    seeded=0
    for a,b in [(3,7),(5,5),(5,7),(7,7),(7,9)]:
        A=list(range(a));B=list(range(a,a+b))
        for _ in range(300):
            G=nx.algorithms.bipartite.random_graph(a,b,rng.uniform(.25,.65),
                                                  seed=rng.randrange(2**32))
            if nx.is_connected(G):
                seeded+=1;checks+=check(G,A,B)
    print(f"PASS labeled={labeled} seeded={seeded} side_checks={checks}")

if __name__=="__main__":
    main()
