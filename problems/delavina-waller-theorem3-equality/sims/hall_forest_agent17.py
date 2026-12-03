#!/usr/bin/env python3
"""Finite diagnostics for the Hall-forest and enlarged-support theorems.

Only graph-theoretic and literal pair-witness state checks. The analytic
proof, not this finite test, establishes the unrestricted claims.
"""
import argparse
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
import random

import networkx as nx


def strict_hall(sets):
    for k in range(1, len(sets) + 1):
        for sub in combinations(sets, k):
            if len(set().union(*sub)) <= k:
                return False
    return True


def forest_pairs(sets):
    """Select two vertices in each set under the strict Hall hypothesis."""
    sets = [set(s) for s in sets]
    if not sets:
        return []
    assert strict_hall(sets)
    m = len(sets)
    for k in range(1, m):
        for inds in combinations(range(m), k):
            united = set().union(*(sets[i] for i in inds))
            if len(united) == k + 1:
                inside = list(inds)
                outside = [i for i in range(m) if i not in inside]
                result = [None] * m
                for i, pair in zip(inside, forest_pairs([sets[i] for i in inside])):
                    result[i] = pair
                # A fresh integer for the contracted node.
                z = max(set().union(*sets)) + 1
                projected = [(sets[i] - united) | ({z} if sets[i] & united else set())
                             for i in outside]
                for i, pair in zip(outside, forest_pairs(projected)):
                    result[i] = tuple(min(sets[i] & united) if v == z else v for v in pair)
                return result
    x, y = sorted(sets[0])[:2]
    z = max(set().union(*sets)) + 1
    united = {x, y}
    projected = [(s - united) | ({z} if s & united else set()) for s in sets[1:]]
    return [(x, y)] + [
        tuple(min(s & united) if v == z else v for v in pair)
        for s, pair in zip(sets[1:], forest_pairs(projected))
    ]


def test_forests(rng):
    good = 0
    for n in range(2, 6):
        choices = [set(s) for k in range(2, n + 1)
                   for s in combinations(range(n), k)]
        for m in range(1, n):
            for sets in combinations_with_replacement(choices, m):
                if not strict_hall(sets):
                    continue
                pairs = forest_pairs(sets)
                F = nx.Graph()
                F.add_nodes_from(range(n))
                F.add_edges_from(pairs)
                assert len(pairs) == m and all(len(set(p)) == 2 and set(p) <= s
                                               for p, s in zip(pairs, sets))
                assert F.number_of_edges() == m and nx.is_forest(F)
                assert nx.number_connected_components(F) == n - m
                good += 1
    for _ in range(200):
        n = rng.randrange(6, 11)
        # Start from a true forest, then enlarge its pair sets.
        T = nx.random_labeled_tree(n, seed=rng.randrange(10**9))
        es = list(T.edges())
        rng.shuffle(es)
        sets = [set(e) | {v for v in range(n) if rng.random() < .2}
                for e in es[:rng.randrange(1, n)]]
        assert strict_hall(sets)
        pairs = forest_pairs(sets)
        F = nx.Graph()
        F.add_nodes_from(range(n))
        F.add_edges_from(pairs)
        assert all(len(set(p)) == 2 and set(p) <= s for p, s in zip(pairs, sets))
        assert F.number_of_edges() == len(sets) and nx.is_forest(F)
        good += 1
    return good


def support(Q, G):
    K = nx.k_core(G, k=2)
    H = Q.copy()
    H.remove_edges_from(K.edges())
    return K, H


def width_bound(Q, G, U):
    K, H = support(Q, G)
    h = a2 = a3 = 0
    for C in nx.connected_components(H):
        us = C & U & set(K)
        if not us:
            continue
        if len(C) > 1:
            h += 1
        else:
            v = next(iter(us))
            if K.degree(v) == 2:
                a2 += 1
            else:
                assert K.degree(v) == 3
                a3 += 1
    return max(2, 2*h + 2*a2 + 3*a3)


def constraint_graph(Q, status):
    G = nx.Graph()
    G.add_nodes_from(v for v in Q if status[v] != 0)
    for u, v in Q.edges():
        if status[u] and status[v] and (3 in (status[u], status[v]) or status[u] != status[v]):
            G.add_edge(u, v)
    return G


def extended_support(Q, status):
    G = constraint_graph(Q, status)
    H = Q.copy()
    H.remove_edges_from(G.edges())
    return H


@lru_cache(maxsize=250000)
def treewidth_leq(adj, w):
    if not adj:
        return True
    n = len(adj)
    for i, a in enumerate(adj):
        if a.bit_count() > w:
            continue
        rem = [j for j in range(n) if j != i]
        new = []
        for j in rem:
            b = adj[j] | (a if (a >> j) & 1 else 0)
            b &= ~(1 << j)
            new.append(sum(((b >> k) & 1) << l for l, k in enumerate(rem)))
        if treewidth_leq(tuple(new), w):
            return True
    return False


def check_width(Q, status):
    G = constraint_graph(Q, status)
    U = {v for v in Q if status[v] == 3}
    if any(status[v] in (1, 2) and G.degree(v) == 3
           and not any(u in U for u in G[v]) for v in G):
        return None  # not locally normalized
    w = width_bound(Q, G, U)
    H = extended_support(Q, status)
    q = sum(bool(C & U) for C in nx.connected_components(H))
    assert w <= max(2, 3*q)
    nodes = list(G)
    adj = tuple(sum(1 << j for j, u in enumerate(nodes) if u in G[v]) for v in nodes)
    assert treewidth_leq(adj, w)
    return w, q


def test_widths(rng, atlas):
    tested = strict = 0
    for Q in atlas:
        n = len(Q)
        patterns = list(product(range(4), repeat=n)) if n <= 4 else (
            tuple(rng.randrange(4) for _ in range(n)) for _ in range(80))
        for status in patterns:
            if status.count(3) <= status.count(0):
                continue
            result = check_width(Q, status)
            if result is None:
                continue
            w, q = result
            E = {v for v in Q if status[v] == 0}
            U = {v for v in Q if status[v] == 3}
            old = Q.subgraph(E | U).copy()
            old.remove_edges_from([(u,v) for u,v in old.edges() if u in U and v in U])
            h = a = 0
            for C in nx.connected_components(old):
                if C & U:
                    if len(C) > 1:
                        h += 1
                    else:
                        a += 1
            assert w <= max(2, 2*h+4*a)
            strict += w < max(2, 2*h+4*a)
            tested += 1
    return tested, strict


def literal_opt(Q, rng):
    n = len(Q)
    # A clique has one or two labels. Internal pair witness blocks doubles
    # at some of the two-label cliques. Each quotient edge has a nonempty
    # explicit set of A-pair witnesses.
    sizes = [rng.randrange(1, 3) for _ in Q]
    potential = [s == 2 and rng.random() < .75 for s in sizes]
    links = {}
    for u,v in Q.edges():
        pairs = [(x,y) for x in range(sizes[u]) for y in range(sizes[v])]
        W = {p for p in pairs if rng.random() < .55}
        if not W:
            W.add(rng.choice(pairs))
        links[u,v] = W
        links[v,u] = {(y,x) for x,y in W}
    options = []
    for v in Q:
        st = [()] + [((x,c),) for x in range(sizes[v]) for c in (1,2)]
        if potential[v]:
            st += [((0,1),(1,2)), ((0,2),(1,1))]
        options.append(st)
    order = sorted(Q, key=lambda v: -Q.degree(v))
    states = [None]*n
    best = None
    samples = []

    def rec(k, d, e):
        nonlocal best, samples
        if k == n:
            if d <= e:
                return
            if best is None or d < best:
                best = d
                samples = [tuple(states)]
            elif d == best and len(samples) < 20:
                samples.append(tuple(states))
            return
        if best is not None and d > best:
            return
        v = order[k]
        for s in options[v]:
            if any(states[u] is not None and any(
                    c != q and (x,y) in links[v,u]
                    for x,c in s for y,q in states[u]) for u in Q[v]):
                continue
            states[v] = s
            rec(k+1, d+(len(s)==2), e+(len(s)==0))
            states[v] = None

    rec(0,0,0)
    return sizes, links, samples


def check_minimal(Q, sizes, links, state):
    E = {v for v in Q if len(state[v]) == 0}
    U = {v for v in Q if len(state[v]) == 2}
    assert len(U) == len(E)+1
    status = {v: 0 if v in E else 3 if v in U else state[v][0][1] for v in Q}
    actual = {}
    for c in (1,2):
        demands = []
        fillable = set()
        for v in E:
            options = []
            for x in range(sizes[v]):
                if any(len(state[u]) == 1 and state[u][0][1] != c
                       and (x, state[u][0][0]) in links[v,u] for u in Q[v]):
                    continue
                N = {u for u in Q[v] if u in U and any(q != c and (x,y) in links[v,u]
                                                       for y,q in state[u])}
                options.append(N)
            if options:
                fillable.add(v)
                demands.append(options)
                assert all(len(s) >= 2 for s in options)
        for sets in product(*demands):
            assert strict_hall(sets)
            pairs = forest_pairs(sets)
            assert all(set(p) <= s for p,s in zip(pairs,sets))
        actual[c] = fillable
    H = extended_support(Q,status)
    q = 0
    bad = 0
    for C in nx.connected_components(H):
        a,b = actual[1] & C, actual[2] & C
        bad += len((E & C) - (a | b)) + min(len(a-b),len(b-a))
        if U & C:
            q += 1
            assert len(U & C) >= 1 + max(len(a),len(b))
        else:
            assert not a and not b
    assert q <= 1+bad
    for v in E:
        if len(set(Q[v]) & U) <= 1:
            assert v not in actual[1] | actual[2]
            assert {state[u][0][1] for u in Q[v] if len(state[u]) == 1} == {1,2}


def test_literal(rng, atlas):
    checked = positive = minimal = 0
    for Q in atlas:
        if len(Q) > 6:
            continue
        for _ in range(3):
            sizes, links, samples = literal_opt(Q, rng)
            checked += 1
            positive += bool(samples)
            for s in samples:
                check_minimal(Q, sizes, links, s)
                minimal += 1
    return checked, positive, minimal


def ladder(t):
    """Optimal pattern of gap 2t, old h=2t, new support one component."""
    n = 2*t+1
    Q = nx.Graph()
    status = {}
    def node(v,c):
        Q.add_node(v)
        status[v] = c
    for r in range(2):
        for i in range(n):
            node(('v',r,i),r+1)
    for i in range(n):
        Q.add_edge(('v',0,i),('v',1,i))
    for r in range(2):
        for i in range(n-1):
            d = ('d',r,i)
            node(d,3)
            Q.add_edges_from([(d,('v',r,i)),(d,('v',r,i+1))])
    es = []
    for r in range(2):
        for j in range(t):
            e = ('e',r,j)
            s = ('s',r,j)
            node(e,0)
            node(s,1)
            Q.add_edges_from([(e,('d',r,2*j)),(e,('d',r,2*j+1)),(e,s)])
            es.append(s)
    order = es[:t] + es[t:][::-1]
    for i,(u,v) in enumerate(zip(order,order[1:])):
        if u[1] != v[1]:
            Q.add_edge(u,v)
        else:
            w = ('w',i)
            node(w,1)
            Q.add_edges_from([(u,w),(w,v)])
    return Q,status


def test_ladders():
    for t in range(1,31):
        Q, status = ladder(t)
        assert nx.check_planarity(Q)[0] and nx.is_bipartite(Q)
        assert max(dict(Q.degree()).values()) <= 3
        U = {v for v in Q if status[v] == 3}
        E = {v for v in Q if status[v] == 0}
        assert len(U)-len(E) == 2*t
        G = constraint_graph(Q,status)
        H = extended_support(Q,status)
        assert sum(bool(C & U) for C in nx.connected_components(H)) == 1
        assert width_bound(Q,G,U) == 2
        old = Q.subgraph(E | U)
        assert nx.number_connected_components(old) == 2*t
    return 30


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--seed',type=int,default=173)
    args = p.parse_args()
    rng = random.Random(args.seed)
    atlas = [Q for Q in nx.graph_atlas_g() if 1 <= len(Q) <= 7
             and nx.is_connected(Q) and max(dict(Q.degree()).values()) <= 3
             and nx.check_planarity(Q)[0]]
    print('strict-Hall forest systems:', test_forests(rng))
    print('normalized width patterns / strict old-bound improvements:', test_widths(rng,atlas))
    print('literal CSP instances / positive / minimal selections:', test_literal(rng,atlas))
    print('ladder constructions:',test_ladders())
    print('PASS')


if __name__ == '__main__':
    main()
