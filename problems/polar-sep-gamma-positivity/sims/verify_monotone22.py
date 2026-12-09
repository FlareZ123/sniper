#!/usr/bin/env python3
"""Independent literal graph-potential test of gamma deletion/contraction bounds.
NetworkX graph atlas contains one representative of every simple graph <=7 vertices.
No parity-run formula is used in the tested h* computations.
"""
from functools import lru_cache
from math import comb
import argparse
import networkx as nx


def graph_key(g):
    g = nx.convert_node_labels_to_integers(g, ordering='sorted')
    return len(g), tuple(sorted(tuple(sorted(e)) for e in g.edges()))


@lru_cache(None)
def potential_count(key, t):
    n, edges = key
    if n == 1:
        return 1
    g = nx.Graph()
    g.add_nodes_from(range(n)); g.add_edges_from(edges)
    root = max(g, key=g.degree)
    order = [root]
    while len(order) < n:
        order.append(max(set(g)-set(order), key=lambda v: len(set(g[v]) & set(order))))
    earlier = [[order.index(w) for w in g[v] if w in order[:i]] for i, v in enumerate(order)]
    p = [0]*n
    def rec(i):
        if i == n:
            return 1
        lo = max(p[j]-t for j in earlier[i]); hi = min(p[j]+t for j in earlier[i])
        total = 0
        for x in range(lo, hi+1):
            p[i] = x
            total += rec(i+1)
        return total
    return rec(1)


def gamma_from_h(h, d):
    g = []
    for i, hi in enumerate(h[:d//2+1]):
        g.append(hi - sum(g[j]*comb(d-2*j, i-j) for j in range(i)))
    assert all(c >= 0 for c in g), (h, g)
    return tuple(g)


@lru_cache(None)
def gamma(key):
    d = key[0]-1
    # Low half suffices for gamma. Full symmetry is additionally checked <=5 vertices.
    upto = d if d <= 4 else d//2
    counts = [potential_count(key, t) for t in range(upto+1)]
    h = [sum((-1)**j*comb(d+1,j)*counts[i-j] for j in range(i+1)) for i in range(upto+1)]
    g = gamma_from_h(h,d)
    if upto == d:
        assert h == h[::-1]
        assert h == [sum(g[j]*comb(d-2*j,i-j) for j in range(min(i,d-i)+1)) for i in range(d+1)]
    return g


@lru_cache(None)
def eulerian_gamma(m):
    # Independent recurrence for ordinary permutation descent coefficients.
    if m == 1:
        return (1,)
    a = [1]
    for k in range(1,m):
        a = [(j+1)*(a[j] if j < len(a) else 0) + (k-j+1)*(a[j-1] if j else 0)
             for j in range(k+1)]
    return gamma_from_h(a,m-1)


def pad(a, length):
    return a+(0,)*(length-len(a))


def check(maxn):
    ng=nd=nc=neq=0
    for g in nx.graph_atlas_g():
        if not (1 <= len(g) <= maxn) or not nx.is_connected(g):
            continue
        ng += 1
        n=len(g); d=n-1
        a=gamma(graph_key(g)); l=len(a)
        if n == 1:
            assert a==(1,)
            continue
        assert a[0]==1
        assert all(x>0 for x in a)
        if n<3:
            bound=(0,)*l
        else:
            bound=pad((0,)+tuple(2*x for x in eulerian_gamma(d-1)),l)
        for u,v in list(g.edges()):
            h=g.copy(); h.remove_edge(u,v)
            if nx.is_connected(h):
                b=gamma(graph_key(h))
                diff=tuple(y-x for x,y in zip(a,b))
                assert all(x>=y for x,y in zip(diff,bound)), (g.edges(),u,v,diff,bound)
                equal=(g.degree(u)==g.degree(v)==n-1)
                assert (diff==bound)==equal, (g.edges(),u,v,diff,bound)
                assert (diff[1]==2)==equal
                nd+=1; neq+=equal
            h=nx.contracted_nodes(g,u,v,self_loops=False)
            b=pad(gamma(graph_key(h)),l)
            diff=tuple(x-y for x,y in zip(a,b))
            assert all(x>=y for x,y in zip(diff,bound)),(g.edges(),u,v,diff,bound)
            nc+=1
    print(f'PASS graphs={ng} deletions={nd} equality={neq} contractions={nc} counts={potential_count.cache_info().currsize} profiles={gamma.cache_info().currsize}')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=6);args=p.parse_args()
    check(args.maxn)
