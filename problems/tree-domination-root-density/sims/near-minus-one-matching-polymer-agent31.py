#!/usr/bin/env python3
"""Exact matching-polymer expansion and majorant at delta=1/7.

Enumerates all orientations of every unlabeled quotient tree of order 2..7.
Requires NetworkX. Uses fractions.Fraction throughout.
"""
from fractions import Fraction as F
from itertools import product
import networkx as nx


def test(g, dirs):
    m = len(g)
    es = list(g.edges())
    orient = [(a, b) if d == 0 else (b, a)
              for (a, b), d in zip(es, dirs)]
    tree = nx.Graph()
    tree.add_edges_from((2*v, 2*v+1) for v in range(m))
    tree.add_edges_from((2*a, 2*b+1) for a, b in orient)
    delta = F(1, 7)
    x, h = 1+delta, 1-delta*delta
    s = 1/(1-delta)
    t = s-1

    def D(v, p):
        d = b = q = F(1)
        for w in tree[v]:
            if w == p:
                continue
            a, c, e = D(w, v)
            d *= a
            b *= c
            q *= e
        return d-b-x*q, d-b, d-x*q

    exact = D(0, -1)[0]/(-h)**m
    col = nx.bipartite.color(g)
    w_sum = F(0)
    polys = []
    cover = set()
    for mask in range(1, 1 << len(es)):
        H = nx.Graph()
        H.add_edges_from(e for i, e in enumerate(es) if mask >> i & 1)
        if not nx.is_connected(H):
            continue
        leaves = [v for v in H if H.degree(v) == 1]
        if len({col[v] for v in leaves}) != 1:
            continue
        c = col[leaves[0]]
        U = [v for v in H if col[v] != c]
        W = [v for v in H if col[v] == c]
        inc = {v: [] for v in H}
        for i, (a, b) in enumerate(orient):
            if mask >> i & 1:
                inc[a].append((0, i))
                inc[b].append((1, i))
        if any(len({z for z, i in inc[v]}) != 2 for v in U):
            continue
        W1 = [v for v in W if len({z for z, i in inc[v]}) == 1]
        W2 = [v for v in W if v not in W1]
        wt = h**(-len(U))*t**len(W1)*(1+2*t)**len(W2)
        assert len(U) >= len(W2)+1
        anchors = sum(1 << min(i for z, i in inc[v]) for v in W1)
        assert len({col[orient[i][0]] for i in range(len(es))
                    if anchors >> i & 1}) == 2
        assert wt <= t**len(W1)*s**(len(U)+len(W2)-1)/h
        sub = mask
        while sub:
            if sub & anchors == anchors:
                assert sub not in cover
                cover.add(sub)
            sub = (sub-1) & mask
        vmask = sum(1 << v for v in H)
        polys.append((vmask, wt))
        w_sum += wt

    def rec(i, mask):
        if i == len(polys):
            return F(1)
        v, w = polys[i]
        a = rec(i+1, mask)
        if not mask & v:
            a -= w*rec(i+1, mask | v)
        return a

    assert rec(0, 0) == exact
    a = sum(col[v] == 0 for v, w in orient)
    b = len(es)-a
    bound = (s**a-1)*(s**b-1)/h
    assert w_sum <= bound
    if max(dict(g.degree()).values()) < m-1 and a*b > 0:
        assert w_sum < bound


if __name__ == "__main__":
    ncheck = 0
    for m in range(2, 8):
        for g in nx.nonisomorphic_trees(m):
            for dirs in product(range(2), repeat=m-1):
                test(g, dirs)
                ncheck += 1
        print(m, ncheck, flush=True)
