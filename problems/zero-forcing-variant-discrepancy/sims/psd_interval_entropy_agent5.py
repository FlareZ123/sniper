#!/usr/bin/env python3
"""Exact diagnostics for interval/component charging in PSD propagation.
Uses a standard forcing path cover and its chronological path decomposition.
NetworkX required for --atlas (default if no options). No floating-point arithmetic.
"""
from fractions import Fraction
import argparse
from psd_logarithmic_agent5 import graph, components, minimum_sets


def ordinary_cover(adj, seed):
    n = len(adj)
    W = set(range(n)) - seed
    A = set(seed)
    paths = [[v] for v in sorted(seed)]
    chain = {P[0]: i for i, P in enumerate(paths)}
    left = {v: 0 for v in seed}
    right = {}
    step = 0
    while W:
        choices = [(u, next(iter(adj[u] & W))) for u in sorted(A) if len(adj[u] & W) == 1]
        if not choices:
            return None
        u, v = choices[0]
        step += 1
        right[u] = step
        left[v] = step
        chain[v] = chain[u]
        paths[chain[u]].append(v)
        A.remove(u)
        A.add(v)
        W.remove(v)
    for u in A:
        right[u] = step
    intervals = [(left[v], right[v]) for v in range(n)]
    for u in range(n):
        for v in adj[u]:
            assert max(left[u], left[v]) <= min(right[u], right[v])
    for tau in range(step + 1):
        assert sum(l <= tau <= r for l, r in intervals) <= len(seed)+1
    assert sorted(v for P in paths for v in P) == list(range(n))
    return paths, intervals


def fragments(paths, C):
    return sum(v in C and (i == 0 or P[i-1] not in C) for P in paths for i, v in enumerate(P))


def interval_entropy(adj, fast, ordinary):
    n = len(adj)
    k, p = len(fast), len(ordinary)
    paths, I = ordinary_cover(adj, ordinary)
    root = dict(C=set(range(n)), J=None, parent=None, F={v: None for v in fast}, q=p,
                a=0, c=0, w=Fraction(1), depth=0, source_hist=set(), sibling_hist=[])
    layers = [[root]]
    birth = {v: root for v in fast}
    B = set(fast)
    W = set(range(n)) - B
    while W:
        j = len(layers)
        nodes = []
        for P in layers[-1]:
            children = []
            for C in components(adj, P['C'] - set(P['F'])):
                C = set(C)
                assert C <= W
                J = (min(I[v][0] for v in C), max(I[v][1] for v in C))
                for tau in range(J[0], J[1]+1):
                    assert any(I[v][0] <= tau <= I[v][1] for v in C)
                F = {}
                for u in sorted(B):
                    nbr = adj[u] & C
                    if len(nbr) == 1:
                        v = next(iter(nbr))
                        F.setdefault(v, u)
                assert F and len(set(F.values())) == len(F)
                node = dict(C=C, J=J, parent=P, F=F, q=fragments(paths, C), depth=j)
                children.append(node)
            assert sum(D['q'] for D in children) <= P['q']+len(P['F'])
            for D in children:
                l, r = D['J']
                # Work on doubled integer timeline, checking endpoints and midpoints.
                a = min(sum(2*E['J'][0] <= tau <= 2*E['J'][1] for E in children if E is not D)
                        for tau in range(2*l, 2*r+1))
                cover = set()
                for u in D['F'].values():
                    L, R = I[u]
                    assert max(L,l) <= min(R,r)
                    if L <= l and r <= R:
                        cover.add(u)
                    else:
                        assert l <= L <= r or l <= R <= r
                    A = P
                    while A is not birth[u]:
                        A = A['parent']
                        assert A is not None
                c = len(cover)
                D.update(a=a, c=c, w=P['w'] / (3**(a+c)),
                         source_hist=P['source_hist'] | cover,
                         sibling_hist=P['sibling_hist']+[(a,[E for E in children if E is not D])])
                assert not (P['source_hist'] & cover)
                tau = I[next(iter(D['C']))][0]
                witnesses = set(D['source_hist'])
                for u in witnesses:
                    assert I[u][0] <= tau <= I[u][1]
                for m, siblings in D['sibling_hist']:
                    alive = [E for E in siblings if E['J'][0] <= tau <= E['J'][1]]
                    assert len(alive) >= m
                    for E in alive[:m]:
                        v = next(v for v in E['C'] if I[v][0] <= tau <= I[v][1])
                        assert v not in witnesses
                        witnesses.add(v)
                assert not (witnesses & D['C'])
                assert len(witnesses) <= p
                assert D['w'] >= Fraction(1,3**p)
                nodes.append(D)
            for e in set(x for iv in I for x in iv):
                assert sum((Fraction(1,3**D['a']) for D in children if D['J'][0] <= e <= D['J'][1]),Fraction(0)) <= 3
        assert sum(len(D['C']) for D in nodes) == len(W)
        F = {v for D in nodes for v in D['F']}
        assert F <= W
        for D in nodes:
            for v in D['F']:
                birth[v] = D
        W -= F
        B |= F
        layers.append(nodes)
    Q = [sum((D['w']*D['q'] for D in layer),Fraction(0)) for layer in layers]
    S = [sum((D['w']*len(D['F']) for D in layer),Fraction(0)) for layer in layers]
    for j in range(1,len(layers)):
        assert Q[j] <= Q[j-1]+S[j-1]
        cover = sum((D['w']*D['c'] for D in layers[j]),Fraction(0))
        assert 3*cover <= Q[j-1]+S[j-1]
        assert S[j]-cover <= 2*sum(3**(j-i)*S[i] for i in range(j))
        assert Q[j]+S[j] <= (p+k)*10**j
    t = len(layers)-1
    assert 9*n <= 3**p*(p+k)*(10**(t+1)-1)
    return t, sum(map(len,layers))-1


def atlas():
    import networkx as nx
    graphs = sets = rounds = nodes = 0
    for G in nx.graph_atlas_g():
        if not len(G): continue
        adj = [set(G[v]) for v in range(len(G))]
        p, ordinary = minimum_sets(adj,False)
        k, fast = minimum_sets(adj,True)
        ordinary = ordinary[0][0]
        for F, trace in fast:
            t,m = interval_entropy(adj,F,ordinary)
            assert t == len(trace)
            sets += 1
            rounds += t
            nodes += m
        graphs += 1
    print('atlas PASS', graphs, 'graphs,', sets, 'minimum PSD sets,', rounds, 'rounds,', nodes, 'component nodes')


def families():
    count=nodes=0
    for r in range(2,6):
        for n in list(range(r+2,61))+[r**3+3*(r-1)+2,r**4+4*(r-1)+2]:
            adj,S,T,h = graph(n,r)
            t,m=interval_entropy(adj,S,T)
            assert t<=h
            count+=1;nodes+=m
    print('recursive family PASS', count, 'graphs,', nodes, 'component nodes')


if __name__ == '__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--family',action='store_true');parser.add_argument('--atlas',action='store_true');a=parser.parse_args()
    if a.family: families()
    if a.atlas or not a.family: atlas()
