#!/usr/bin/env python3
"""Independent subset checks of the ordinary-deletion and extremal theorems."""
from itertools import product
from math import inf
from random import Random
import networkx as nx

def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def submasks(mask):
    x = mask
    while True:
        yield x
        if not x:
            break
        x = (x - 1) & mask

def adjacency(g):
    return [sum(1 << v for v in g[u]) for u in range(len(g))]

def direct(g):
    a = adjacency(g)
    full = (1 << len(a)) - 1
    c = q = inf
    spectrum = set()
    for X in range(full + 1):
        k = X.bit_count()
        if k > c and k >= q:
            continue
        reached = X
        for v in bits(X):
            reached |= a[v]
        if reached != full:
            continue
        outside = [(a[v] & ~X).bit_count() for v in bits(X)]
        if 1 in outside:
            continue
        h = outside.count(0)
        if k < c:
            c, spectrum = k, {h}
        elif k == c:
            spectrum.add(h)
        if h == 0:
            q = min(q, k)
    return c, q, spectrum

def domination_deleted(a, B):
    R = ((1 << len(a)) - 1) & ~B
    best = R.bit_count()
    for X in submasks(R):
        k = X.bit_count()
        if k >= best:
            continue
        reached = X
        for v in bits(X):
            reached |= a[v]
        if reached & R == R:
            best = k
    return best

def component_formula(g):
    n = len(g)
    if n <= 2:
        return n, inf, {n}
    a = adjacency(g)
    L = sum(1 << i for i,d in enumerate(a) if d.bit_count() == 1)
    S = sum(1 << i for i,d in enumerate(a) if d & L)
    R = ((1 << n)-1) & ~(L | S)
    F = [a[w] & R for w in bits(S) if (a[w] & L).bit_count() == 1]
    M = 0
    for f in F:
        M |= f
    c = q = inf
    spectrum = set()
    for B in submasks(M):
        u = sum(not B & f for f in F)
        d = domination_deleted(a, B)
        if d + u < c:
            c, spectrum = d + u, {2*u}
        elif d + u == c:
            spectrum.add(2*u)
        if u == 0:
            q = min(q, d)
    if q < inf:
        assert q - c <= max(0, n-8), (g.edges(), c, q)
        if len(F) == 1:
            assert q <= (n-1)//2, (g.edges(), c, q)
        if n >= 8:
            assert q <= n-4, (g.edges(), c, q)
        if n >= 10 or (n >= 8 and nx.is_bipartite(g)):
            assert 4*q <= (n-4)*c, (g.edges(), c, q)
        if nx.is_bipartite(g) and c <= 3:
            assert c == q, (g.edges(), c, q)
    return c, q, spectrum

def formula(g):
    c = q = 0
    spec = {0}
    for vertices in nx.connected_components(g):
        h = nx.convert_node_labels_to_integers(g.subgraph(vertices), ordering='sorted')
        a,b,s = component_formula(h)
        c += a
        q += b
        spec = {x+y for x,y in product(spec,s)}
    return c,q,spec

def double_fan(t, pq=False, ss=False):
    g = nx.complete_bipartite_graph(2,t)
    n = len(g)
    g.add_edges_from([(0,n),(n,n+1),(1,n+2),(n+2,n+3)])
    if pq:
        g.add_edge(0,1)
    if ss:
        g.add_edge(n,n+2)
    return g

def one_weak_fan(t, bipartite):
    g = nx.empty_graph(4 if bipartite else 3)
    g.add_edges_from([(0,1),(1,2)])
    for _ in range(t):
        a,b = len(g),len(g)+1
        g.add_edges_from([(0,a),(a,b),(b,3 if bipartite else 0)])
    return g

def main():
    rng = Random(23120919)
    count = 0
    for g in nx.graph_atlas_g():
        g = nx.convert_node_labels_to_integers(g)
        d = direct(g)
        assert formula(g) == d, (g.edges(), formula(g),d)
        count += 1
    print('Atlas graph exact triples (cert, shadowless, shadow spectrum):',count,flush=True)
    count = 0
    for n in range(8,12):
        for _ in range(50):
            p = rng.random()
            g = nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
            d = direct(g)
            assert formula(g) == d, (g.edges(),formula(g),d)
            count += 1
    print('Random graph triples:',count,flush=True)
    count = 0
    for t in range(2,9):
        for pq,ss in product([False,True],repeat=2):
            g = double_fan(t,pq,ss)
            c,q,s = direct(g)
            assert (c,q) == (4,t+2), (g.edges(),c,q,s)
            assert formula(g) == (c,q,s)
            count += 1
        for bip in (False,True):
            g = one_weak_fan(t,bip)
            c,q,s = direct(g)
            assert (c,q) == (min(4 if bip else 3,t+1),t+1)
            assert formula(g) == (c,q,s)
            count += 1
    print('Exact sharp-family instances:',count,flush=True)

if __name__ == '__main__':
    main()
