#!/usr/bin/env python3
"""Exact identity and numerical spectral regressions for weighted Hodge bounds."""
from itertools import combinations
from collections import defaultdict
from random import Random
import numpy as np


def sign(T, u):
    return (-1) ** T.index(u)


def wedge(x, p, n, w):
    return {S: sum(sign(S, u) * w[u] * x.get(tuple(v for v in S if v != u), 0)
                   for u in S) for S in combinations(range(n), p + 1)}


def contract(x, p, n, w):
    return {R: sum(sign(T, u) * w[u] * x.get(T, 0)
                   for u in range(n) if u not in R
                   for T in [tuple(sorted(R + (u,)))])
            for R in combinations(range(n), p - 1)}


def isclique(T, G):
    return all(e in G for e in combinations(T, 2))


def identity(G, n, w, p, x, upper_faces):
    y = wedge(x, p, n, w)
    z = contract(x, p, n, w)
    A = 0
    for R in combinations(range(n), p - 1):
        q = {}
        for u in range(n):
            T = tuple(sorted(R + (u,)))
            q[u] = 0 if u in R else sign(T, u) * x.get(T, 0)
        A += sum((w[v] * q[u] - w[u] * q[v]) ** 2 for u, v in G)
    B = sum(y[S] ** 2 for S in upper_faces)
    D = sum(y[S] ** 2 for S in y
            if sum(e not in G for e in combinations(S, 2)) == 1)
    C = sum(y[S] ** 2 for S in y if isclique(S, G) and S not in upper_faces)
    M = 0
    for T, val in x.items():
        for u in range(n):
            if u not in T:
                d = sum(tuple(sorted((u, v))) not in G for v in T)
                if 2 <= d <= p:
                    M += (p - d) * w[u] ** 2 * val ** 2
    rhs = (p - 1) * (sum(v * v for v in z.values()) + D) + M + p * C
    assert A - p * B == rhs, (G, p, w, x, A, B, D, C, M, rhs)
    return A, B, D, C, M


def boundary(G, n, w, p):
    small = [T for T in combinations(range(n), p) if isclique(T, G)]
    big = [T for T in combinations(range(n), p + 1) if isclique(T, G)]
    idx = {T: i for i, T in enumerate(small)}
    D = np.zeros((len(small), len(big)))
    for j, T in enumerate(big):
        for u in T:
            R = tuple(v for v in T if v != u)
            D[idx[R], j] = sign(T, u) * w[u]
    return D, small, big


def exact_regression():
    rng = Random(390812)
    trials = 0
    for n in range(3, 10):
        all_edges = list(combinations(range(n), 2))
        for _ in range(200):
            prob = rng.random()
            G = {e for e in all_edges if rng.random() < prob}
            w = [rng.randint(-3, 3) for _ in range(n)]
            for p in range(2, min(n, 5)):
                x = {T: rng.randint(-7, 7) for T in combinations(range(n), p)
                     if isclique(T, G)}
                upper = {T for T in combinations(range(n), p + 1)
                         if isclique(T, G) and rng.random() < .75}
                identity(G, n, w, p, x, upper)
                trials += 1
    print('Exact weighted graph-slice identity checks:', trials)


def equality_dimension(G, n, p, a, nh, small, upper_faces, w):
    """Exact rank in (13) when a is known exactly (integer weights here)."""
    import sympy as sp
    from math import prod
    def good(T):
        ds = [(v, len(set(T) & nh[v])) for v in range(n) if v not in T]
        return all(d in (0, 1, p) for _, d in ds) and sum(w[v]**2 for v,d in ds if d==p)==a
    small = set(small)
    all_cliques = {T for T in combinations(range(n), p) if isclique(T,G)}
    adjacency = defaultdict(list)
    for T in all_cliques:
        for u in T:
            R = tuple(v for v in T if v != u)
            for v in nh[u]:
                Q = tuple(sorted(R+(v,)))
                if Q in all_cliques:
                    adjacency[T].append((Q, sign(T,u)*sign(Q,v)))
    seen = set()
    columns = []
    omitted = [S for S in combinations(range(n),p+1) if isclique(S,G) and S not in upper_faces]
    for root in sorted(all_cliques):
        if root in seen:
            continue
        s = {root:1}
        todo = [root]
        balanced = True
        while todo:
            T = todo.pop()
            for Q,e in adjacency[T]:
                val = s[T]*e
                if Q in s:
                    balanced &= (s[Q]==val)
                else:
                    s[Q]=val
                    todo.append(Q)
        seen.update(s)
        if balanced and all(T in small and good(T) for T in s):
            x={T:sgn*prod(w[v] for v in T) for T,sgn in s.items()}
            z=contract(x,p,n,w)
            y=wedge(x,p,n,w)
            columns.append(list(z.values())+[y[S] for S in omitted])
    return len(columns)-sp.Matrix(columns).rank() if columns else 0


def atlas_regression():
    import networkx as nx
    graphs = nx.graph_atlas_g()
    count = 0
    strict = 0
    equal = 0
    best = None
    rank_checks = 0
    for g in graphs:
        n = len(g)
        if n < 3 or not g.edges:
            continue
        G = {tuple(sorted(e)) for e in g.edges}
        w = np.ones(n)
        B, _, _ = boundary(G, n, w, 1)
        vals = np.linalg.eigvalsh(B @ B.T)[::-1]
        lam = vals[0]
        a = n - lam
        H = set(combinations(range(n), 2)) - G
        nh = [set() for _ in range(n)]
        for u, v in H:
            nh[u].add(v)
            nh[v].add(u)
        Delta = max(map(len, nh))
        for p in range(2, min(n, 5)):
            D, small, big = boundary(G, n, w, p)
            if not big:
                continue
            up = np.linalg.eigvalsh(D.T @ D)[::-1]
            up = up[up > 1e-8]
            avgs = sorted((sum(vals[i] for i in S)/p
                           for S in combinations(range(n - 1), p)), reverse=True)
            assert all(x <= y + 1e-7 for x, y in zip(up, avgs))
            assert len(up) <= len(avgs)
            denom = lam + 2 * Delta / (p - 1)
            def local(T):
                d = {v: len(set(T) & nh[v]) for v in range(n) if v not in T}
                M = sum(p - j for j in d.values() if 2 <= j <= p)
                sq = sum((a - sum(v in nh[u] and d[v] >= 2 for v in d)) ** 2 for u in T)
                return (M + sq/denom)/p
            lower = min(map(local, small))
            gap = lam - up[0]
            assert gap >= lower - 1e-7, (n, G, p, gap, lower)
            count += 1
            if abs(a-round(a)) < 1e-7:
                m = equality_dimension(G,n,p,round(a),nh,small,set(big),[1]*n)
                assert m == sum(abs(v-lam)<1e-7 for v in up), (G,p,m,up,lam)
                rank_checks += 1
            if gap < 1e-7:
                equal += 1
                assert abs(a-round(a)) < 1e-7
                assert any(all(len(set(T) & nh[v]) in (0,1,p) for v in range(n) if v not in T)
                           and sum(len(set(T)&nh[v])==p for v in range(n) if v not in T) == round(a)
                           for T in small)
            elif lower > 1e-7:
                strict += 1
                if best is None or lower/gap > best[0]:
                    best = (lower/gap, n, G, p, gap, lower)
    print('Graph-atlas positive upper-layer spectral checks:', count)
    print('Equal maxima:', equal, '; strict by local gap certificate:', strict)
    print('Best nonzero certified fraction (numerical):', best)
    print('Exact equality-space rank checks against numerical multiplicity:', rank_checks)


if __name__ == '__main__':
    exact_regression()
    atlas_regression()
