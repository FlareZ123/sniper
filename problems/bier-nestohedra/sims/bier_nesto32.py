#!/usr/bin/env python3
"""Exact small-n census for nestohedral Bier spheres and the forest criterion.

Requires Python 3 and NetworkX. Isomorphism uses colored vertex-facet incidence
and exact VF2, never a hash alone. All masks encode subsets of [0,n).
"""
from collections import defaultdict
from itertools import combinations
import argparse
import networkx as nx


def ideals(n):
    E = (1 << n) - 1
    order = sorted(range(1, E), key=int.bit_count)
    def go(k, I):
        if k == len(order):
            yield I
            return
        x = order[k]
        yield from go(k + 1, I)
        if all(x ^ (1 << i) in I for i in range(n) if x >> i & 1):
            yield from go(k + 1, I | {x})
    yield from go(0, {0})


def dual(K, n):
    E = (1 << n) - 1
    return {E ^ x for x in range(E + 1) if x not in K}


def forest(K, n):
    """K is the clique complex of the comparability graph of a rooted forest.
    Recursively remove a universal vertex from each connected component.
    """
    V = [i for i in range(n) if 1 << i in K]
    G = nx.Graph()
    G.add_nodes_from(V)
    G.add_edges_from((i, j) for i, j in combinations(V, 2)
                     if (1 << i) | (1 << j) in K)
    for subset in range(1 << n):
        W = [i for i in range(n) if subset >> i & 1]
        if all(i in V for i in W) and all(G.has_edge(i, j) for i, j in combinations(W, 2)) and subset not in K:
            return False
    def go(H):
        for c in nx.connected_components(H):
            J = H.subgraph(c)
            u = next((x for x in c if J.degree(x) == len(c)-1), None)
            if u is None or not go(J.subgraph(c-{u})):
                return False
        return True
    return go(G)


def bier(K, n):
    E = (1 << n)-1
    return [X | ((E ^ (X | (1 << i))) << n)
            for X in K for i in range(n)
            if not X >> i & 1 and X | (1 << i) not in K]


def incidence(facets, n):
    G = nx.Graph()
    vs = {i for f in facets for i in range(2*n) if f >> i & 1}
    G.add_nodes_from(vs, kind='vertex')
    for k, f in enumerate(facets):
        G.add_node(2*n+k, kind='facet')
        G.add_edges_from((i, 2*n+k) for i in vs if f >> i & 1)
    return G


def has_simplex_link(facets, n):
    V = set(i for f in facets for i in range(2*n) if f >> i & 1)
    return any(len({j for f in facets if f >> i & 1 for j in V
                    if j != i and f >> j & 1}) == n-1 for i in V)


def nested_facets(B, n):
    E = (1 << n) - 1
    el = sorted(B - {E})
    ne = len(el)
    # Every antichain of size >=2 must be pairwise disjoint and have union not in B.
    # Generate every forbidden pair, then every larger disjoint forbidden antichain
    # of size <= n-1 not already containing a forbidden subset.
    bad = []
    for a, b in combinations(range(ne), 2):
        A, C = el[a], el[b]
        if (A & C and A & C not in (A, C)) or (not A & C and A | C in B):
            bad.append((1 << a) | (1 << b))
    for k in range(3, n):
        for c in combinations(range(ne), k):
            m = sum(1 << j for j in c)
            if any(m & b == b for b in bad):
                continue
            u = 0
            for j in c:
                if u & el[j]:
                    break
                u |= el[j]
            else:
                if u in B:
                    bad.append(m)
    result = []
    for c in combinations(range(ne), n-1):
        m = sum(1 << j for j in c)
        if not any(m & b == b for b in bad):
            result.append(m)
    return result


def nested_facets_direct(B, n):
    # Independent reference, checking the literal nested-family definition.
    E = (1 << n) - 1
    el = sorted(B-{E})
    result = []
    for c in combinations(range(len(el)), n-1):
        good = True
        for k in range(2, n):
            for ant in combinations(c, k):
                if any(el[i] & el[j] in (el[i], el[j]) for i,j in combinations(ant,2)):
                    continue
                union = 0
                for i in ant:
                    union |= el[i]
                # Intersecting incomparable members have union in B by closure;
                # testing all antichains also rules them out directly.
                if union in B:
                    good = False
                    break
            if not good:
                break
        if good:
            result.append(sum(1 << i for i in c))
    return result


def buildsets(n):
    E = (1 << n)-1
    single = {1 << i for i in range(n)}
    extras = [x for x in range(1,E) if x not in single]
    # A Bier sphere has <=2n actual vertices. A connected building set's
    # nested complex has |B|-1 vertices, so at most n extras need be tested.
    for k in range(n+1):
        for c in combinations(extras,k):
            B = set(c) | single | {E}
            if all(not A & C or A | C in B for A,C in combinations(c,2)):
                yield B


def iso(G,H):
    return nx.is_isomorphic(G,H,node_match=lambda a,b:a['kind']==b['kind'])


def key(G):
    return nx.weisfeiler_lehman_graph_hash(G,node_attr='kind',iterations=4)


def census(n, direct=False):
    C = defaultdict(list)
    count = 0
    for K in ideals(n):
        count += 1
        g = forest(K,n) or forest(dual(K,n),n)
        fac = bier(K,n)
        st = has_simplex_link(fac,n)
        G = incidence(fac,n)
        for rec in C[key(G)]:
            if iso(G,rec['graph']):
                assert rec['stackable']==st
                rec['count'] += 1
                rec['forest_count'] += int(g)
                if g:
                    rec['representative']=K
                break
        else:
            C[key(G)].append(dict(graph=G,count=1,forest_count=int(g),representative=K,
                                  stackable=st,nesto=False,witness=None))
    records = [rec for rs in C.values() for rec in rs]
    print(f'n={n}: {count} ideals, {len(records)} Bier types, {sum(rec["forest_count"]>0 for rec in records)} forest/dual types',flush=True)
    bcount=0
    for B in buildsets(n):
        bcount += 1
        fac=nested_facets(B,n)
        if direct:
            assert fac==nested_facets_direct(B,n), (n,B)
        G=incidence(fac,n)
        for rec in C.get(key(G),[]):
            if not rec['nesto'] and iso(G,rec['graph']):
                rec['nesto']=True
                rec['witness']=B
    print(f'  {bcount} connected building sets with <=2n proper elements; {sum(rec["nesto"] for rec in records)} nestohedral Bier types')
    print(f'  {sum(rec["nesto"] and rec["stackable"] for rec in records)} nestohedral types with simplex-link vertex')
    for rec in records:
        if rec['forest_count']:
            assert rec['nesto'], ('forest construction fails', rec)
        if rec['nesto'] and rec['stackable']:
            assert rec['forest_count']==rec['count'], ('necessity with simplex link fails', rec)
        if rec['nesto'] and not rec['forest_count']:
            print('  nonforest type: K =',sorted(rec['representative']),'; B =',sorted(rec['witness']))


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--n',type=int,nargs='+',default=[3,4,5])
    p.add_argument('--direct',action='store_true',help='cross-check literal nested family definition')
    args=p.parse_args()
    for n in args.n:
        census(n,args.direct)
