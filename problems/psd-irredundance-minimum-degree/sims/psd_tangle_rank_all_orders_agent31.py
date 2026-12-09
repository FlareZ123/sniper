#!/usr/bin/env python3
"""Exact replay of the all-order maximal tangle-rank deficiency construction."""
from itertools import combinations


def powerset_le(xs, k):
    xs = tuple(xs)
    for i in range(k+1):
        yield from map(set, combinations(xs, i))


def components(vertices, adj):
    todo = set(vertices)
    while todo:
        v = todo.pop()
        stack = [v]
        comp = {v}
        while stack:
            u = stack.pop()
            new = adj[u] & todo
            todo -= new
            comp |= new
            stack.extend(new)
        yield comp


def make_graph(r):
    C = list(range(r+1))
    D = list(range(r+1, 2*r+1))
    P = list(range(2*r+1, 3*r+1))
    A = list(range(3*r+1, 4*r+1))
    S = list(range(4*r+1, 5*r+1))
    q = 5*r+1
    ce = list(combinations(C, 2))
    pe = list(combinations(P+[q], 2))
    modules = []
    for i in range(r):
        c, d, p, a, s = C[i+1], D[i], P[i], A[i], S[i]
        modules.append([(C[0], d), (c, d), (d, p), (d, a), (a, p), (d, s)])
    edges = [tuple(sorted(e)) for e in ce+pe+sum(modules, [])]
    V = set(range(5*r+2))
    adj = {v: set() for v in V}
    for u,v in edges:
        adj[u].add(v)
        adj[v].add(u)
    assert len(set(edges)) == r*r+7*r
    return V, adj, C, D, P, A, S, q, ce, pe, modules


def closure(seed, V, adj):
    B = set(seed)
    while True:
        targets = set()
        for Q in components(V-B, adj):
            for b in B:
                x = adj[b] & Q
                if len(x) == 1:
                    targets |= x
        if not targets:
            return B
        B |= targets


def leaf(e):
    return (sum(1 << v for v in e), None, None)


def merge(a, b):
    return (a[0] | b[0], a, b)


def group(edges):
    assert edges
    if len(edges) == 1:
        return leaf(edges[0])
    k = len(edges)//2
    return merge(group(edges[:k]), group(edges[k:]))


def width(tree, outside=0):
    mask, a, b = tree
    cut = (mask & outside).bit_count()
    if a is None:
        return cut
    return max(cut, width(a, outside | b[0]), width(b, outside | a[0]))


def test(r):
    V, adj, C, D, P, A, L, q, ce, pe, mods = make_graph(r)
    F = V-set(C)
    S = set(P+L)
    assert closure(S, V, adj) == F
    for i in range(r):
        assert closure(S-{L[i]}, V, adj) == F-{L[i], D[i], A[i]}
        assert closure(S-{P[i]}, V, adj) == F-{P[i], A[i], q}
    for x in C:
        i = next(i for i in range(r) if x != C[i+1])
        assert L[i] in closure(S-{L[i]}|{x}, V, adj)
    # Explicit subcubic decomposition: prefix spine, protected module groups.
    tree = group(ce)
    for edges in mods:
        module = merge(group(edges[:2]), merge(group(edges[2:5]), leaf(edges[5])))
        tree = merge(tree, module)
    tree = merge(tree, group(pe))
    assert width(tree) <= r+1
    # Minor core: disjoint connected branch sets, each module clique-pair.
    bs = [{c} for c in C]+[{D[i],P[i],A[i],L[i]} for i in range(r)]
    bs[r+1].add(q)
    assert set.union(*bs) == V and sum(map(len, bs)) == len(V)
    assert all(len(list(components(b,adj))) == 1 for b in bs)
    H = set(range(2*r+1))
    ha = {v:set() for v in H}
    for i,j in combinations(H,2):
        if any(adj[u]&bs[j] for u in bs[i]):
            ha[i].add(j)
            ha[j].add(i)
    assert min(map(len,ha.values())) >= r+1
    assert all(ha[i] == ({*range(r+1)}-{i}) | ({*range(r+1,2*r+1)} if i==0 else {r+i})
               for i in range(r+1))
    assert all(ha[r+1+i] == ({*range(r+1,2*r+1)}-{r+1+i})|{0,i+1}
               for i in range(r))
    core_cuts = 0
    if r <= 7:
        for z in powerset_le(H,r):
            assert len(list(components(H-z,ha))) == 1
            core_cuts += 1
    ambient_cuts = 0
    if r <= 4:
        for z in powerset_le(V,r):
            untouched = [b for b in bs if not b&z]
            assert len([Q for Q in components(V-z,adj) if all(b<=Q for b in untouched)]) == 1
            ambient_cuts += 1
    return 2*r, len(C), core_cuts, ambient_cuts, width(tree)


if __name__ == '__main__':
    totals = [0]*4
    for r in range(2,31):
        a,b,c,d,w = test(r)
        assert w == r+1
        for i,k in enumerate((a,b,c,d)):
            totals[i] += k
    print('PASS: r=2..30; deletion closures, C additions, core cuts, ambient cuts =',totals,
          '; all 29 explicit branch decompositions have width r+1')
