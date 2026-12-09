#!/usr/bin/env python3
"""Independent exact F2 clique-complex homology and extremal bounds."""
from itertools import combinations
from math import prod
from collections import defaultdict
import random
import networkx as nx


def rank_f2(columns):
    pivots = {}
    for c in columns:
        while c:
            j = c.bit_length()-1
            if j in pivots:
                c ^= pivots[j]
            else:
                pivots[j] = c
                break
    return len(pivots)


def reduced_bettis(G):
    # k indexes reduced homology in degree k-1 (including empty face).
    vertices = tuple(G.nodes())
    levels = [[()]]
    for k in range(1,len(vertices)+1):
        faces = [f for f in combinations(vertices,k) if all(G.has_edge(u,v) for u,v in combinations(f,2))]
        if not faces: break
        levels.append(faces)
    ranks = [0]
    for k in range(1,len(levels)):
        ids = {f:i for i,f in enumerate(levels[k-1])}
        cols = [sum(1<<ids[f[:j]+f[j+1:]] for j in range(k)) for f in levels[k]]
        ranks.append(rank_f2(cols))
    ranks.append(0)
    return [len(fs)-ranks[k]-ranks[k+1] for k,fs in enumerate(levels)]


def parts(n,k):
    q,r=divmod(n,k)
    return [q]*(k-r)+[q+1]*r


def bound(n,k):
    if n < 2*k: return 0
    return prod(s-1 for s in parts(n,k))


def gap(n,k):
    assert n>=2*k
    if k==1:return 1
    return prod(s-1 for s in parts(n,k)[:-2])


def is_turan(G,k):
    comps=list(nx.connected_components(nx.complement(G)))
    return sorted(map(len,comps)) == parts(len(G),k) and all(nx.complement(G).subgraph(c).number_of_edges() == len(c)*(len(c)-1)//2 for c in comps)


def test_graph(G):
    n=len(G)
    if n==0: return
    bs=reduced_bettis(G)
    for k in range(1,n+1):
        b=bs[k] if k<len(bs) else 0
        M=bound(n,k)
        assert b<=M,(n,k,b,M)
        if M:
            e=is_turan(G,k)
            assert (b==M)==e,(n,k,b,M,e,G.edges())
            if not e:
                assert b<=M-gap(n,k),(n,k,b,M,gap(n,k),G.edges())


def turan(n,k):
    return nx.complete_multipartite_graph(*parts(n,k))


def test_sharp(n,k):
    if k==1 and n==2:
        G=nx.empty_graph(n);G.add_edge(0,1)
    elif k==1:
        G=nx.empty_graph(n);G.add_edge(0,1)
    else:
        G=turan(n,k)
        P=parts(n,k)
        G.remove_edge(n-P[-1],n-P[-1]-P[-2])
    bs=reduced_bettis(G)
    b=bs[k] if k<len(bs) else 0
    assert b==bound(n,k)-gap(n,k),(n,k,b)


def test_arithmetic():
    for n in range(2,101):
        for k in range(1,n//2+1):
            assert bound(n,k)-bound(n-1,k)==prod(s-1 for s in parts(n,k)[:-1]),(n,k)
            for s in range(2,n+1):
                if k==1:continue
                v=(s-1)*bound(n-s,k-1)
                if v<bound(n,k):assert v<=bound(n,k)-gap(n,k),(n,k,s,v)
    print('arithmetic: all n<=100, feasible k, all first-layer sizes')


if __name__=='__main__':
    atlas=nx.graph_atlas_g()
    for G in atlas:test_graph(G)
    print(f'atlas: {len(atlas)} unlabeled graphs through 7 vertices')
    rng=random.Random(1717)
    for n in range(8,13):
        for _ in range(100):test_graph(nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32)))
    print('random: 500 graphs with 8..12 vertices; seed 1717')
    for n in range(2,17):
        for k in range(1,n//2+1):test_sharp(n,k)
    print('sharp constructions: all feasible (n,k), n<=16')
    test_arithmetic()
    print('PASS')
