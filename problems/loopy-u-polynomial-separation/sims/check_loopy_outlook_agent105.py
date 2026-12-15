#!/usr/bin/env python3
"""Exact witnesses for KNSV v1 Problem 11.5 and Sec. 11.3.
All sums are exhaustive, modulo the prime P; no random search.
"""
from collections import defaultdict
from itertools import product, permutations
from math import prod
from check_loopy_companions_agent105 import (
    P, det, path, broom, small4, shared5, graph_attach, components,
    decoration_sets, check_graph, check_parity, rooted,
)

def complement_value(s, b, distinct_only=False):
    """Evaluate L of the complement at t=1, x_j=sum d_i*b_i**j.
    Original coloring factors use reciprocal b_i; complement factors
    d_i**n_i * b_i**binom(n_i,2) are applied after class-size convolution.
    """
    n, E = graph_attach(small4(s), decoration_sets(3, False))
    assert (n, len(E)) == (23, 47)
    q = len(b)
    base = n + 1
    units = [base**i for i in range(q)]
    w = [x * pow(x-1, -1, P) % P for x in b]
    inv = [pow(x, -1, P) for x in b]
    total = 0
    Cs = [(tuple(sorted(C)), [e for e in E if any(v in C for v in e)])
          for C in components(n, E, range(4))]
    assert sorted(len(C) for C, _ in Cs) == [1, 1, 1, 2, 2, 4, 4, 4]
    roots = permutations(range(q)) if distinct_only else product(range(q), repeat=4)
    factors = [[pow(w[i], j, P)*pow(b[i], j*(j-1)//2, P) % P
                for j in range(n+1)] for i in range(q)]
    for r in roots:
        pol = {sum(units[i] for i in r): 1}
        for C, F in Cs:
            part = defaultdict(int)
            for a in product(range(q), repeat=len(C)):
                c = dict(enumerate(r)); c.update(zip(C, a))
                key = sum(units[i] for i in a)
                term = prod(inv[c[u]] if c[u] == c[v] else 1 for u, v in F)
                part[key] = (part[key] + term) % P
            out = defaultdict(int)
            for i, x in pol.items():
                for j, y in part.items():
                    out[i+j] = (out[i+j] + x*y) % P
            pol = out
        for k, v in pol.items():
            value = v
            count = 0
            for i in range(q):
                k, j = divmod(k, base)
                count += j
                value = value * factors[i][j] % P
            assert k == 0 and count == n
            total = (total + value) % P
    return total

def generic_rooted(g, w, B):
    n, E = g
    q = len(w)
    return [sum(prod(w[j] for j in C)*prod(B[a[u]][a[v]] for u, v in E)
                for C in product(range(q), repeat=n-1) for a in [(i,)+C]) % P
            for i in range(q)]

def generic_hub(s, w, B):
    n, E, _ = shared5(s)
    q = len(w)
    tabs, incidence = [], []
    for u in range(5, 15):
        adj = [y if x == u else x for x, y in E if x == u or y == u]
        roots = tuple(v for v in adj if v < 5)
        loc = tuple(v-15 for v in adj if v >= 15)
        assert len(roots) == 2 and len(loc) == 3
        incidence.append(loc)
        tab = {}
        for a in product(range(q), repeat=3):
            c = roots + a
            tab[a] = sum(w[i]*prod(B[i][j] for j in c) for i in range(q)) % P
        tabs.append(tab)
    ans = 0
    for a in product(range(q), repeat=6):
        v = prod(w[i] for i in a) % P
        for loc, tab in zip(incidence, tabs):
            v = v * tab[tuple(a[i] for i in loc)] % P
        ans = (ans+v) % P
    return ans

def common_pair_certificate():
    # Five rooted trees, all of order at most four, giving universal rank <=4
    # in both ordinary and loopy models. Distinguish using general P_5 instead.
    D = [path(i) for i in range(4)] + [broom(3)]
    for s in (0, 1):
        n, E = graph_attach(shared5(s), D)
        check_graph(n, E, True)
        assert (n, len(E)) == (30, 59)
        degree = [sum(v in e for e in E) for v in range(n)]
        assert max(degree) <= 7
    check_parity(shared5, 5)
    w = [1, 2, 3, 4, 5]
    B = [[1,2,3,4,5], [2,5,4,3,2], [3,4,7,2,6],
         [4,3,2,6,1], [5,2,6,1,3]]
    F = list(zip(*(generic_rooted(g, w, B) for g in D)))
    assert F == [(1,55,2739,146407,166375), (1,46,2410,127096,97336),
                 (1,70,3743,201578,343000), (1,45,2226,114243,91125),
                 (1,46,2589,138448,97336)]
    d = det(F)
    h = [generic_hub(s, w, B) for s in (0, 1)]
    delta = prod(w)*d*(h[0]-h[1]) % P
    assert (d, h, delta) == (717047, [690329,452307],882001)
    b = (2,3,4,5,6)
    wl = [x*pow(x-1,-1,P)%P for x in b]
    assert det(list(zip(*(rooted(g, w, (2,)*5) for g in D)))) == 0
    assert det(list(zip(*(rooted(g, wl, b) for g in D)))) == 0
    print('common collision pair n=30 m=59; general P5 determinant', d, 'hub', h, 'difference', delta)

def main():
    check_parity(small4, 4)
    b = (2, 3, 4, 5)
    full = [complement_value(s, b) for s in (0, 1)]
    distinct = [complement_value(s, b, True) for s in (0, 1)]
    assert full == [466875, 966250]
    assert distinct == [623343, 122715]
    assert (full[0]-full[1]) % P == (distinct[0]-distinct[1]) % P == 500628
    print('complement full residues', full, 'difference', (full[0]-full[1]) % P)
    for b, expected in [((2,3,5,7), [121148,384277]), ((3,5,7,11), [419591,773095])]:
        a = [complement_value(s,b,True) for s in (0, 1)]
        assert a == expected and a[0] != a[1]
        print('complement distinct-color check', b, a, 'difference', (a[0]-a[1])%P)
    common_pair_certificate()
    print('PASS: complement inequality and nonisomorphic common collision pair')

if __name__ == '__main__':
    main()
