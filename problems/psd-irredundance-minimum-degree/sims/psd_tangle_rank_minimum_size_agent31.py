#!/usr/bin/env python3
"""Exact replay of the minimum-size maximal tangle-rank deficiency construction."""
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
    C = list(range(r))
    D = list(range(r, 2*r))
    P = list(range(2*r, 3*r))
    q, a, s = range(3*r, 3*r+3)
    ce = list(combinations(C, 2))
    pe = list(combinations(P+[q], 2))
    mods = [[(C[i], D[i]), (C[(i+1)%r], D[i]), (D[i], P[i])]
            for i in range(r)]
    mods[0] += [(D[0], a), (a, P[0]), (D[0], s)]
    edges = [tuple(sorted(e)) for e in ce+pe+sum(mods, [])]
    V = set(range(3*r+3))
    adj = {v: set() for v in V}
    for u,v in edges:
        adj[u].add(v)
        adj[v].add(u)
    assert len(set(edges)) == r*r+3*r+3
    return V, adj, C, D, P, q, a, s, ce, pe, mods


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
    V, adj, C, D, P, q, a, s, ce, pe, mods = make_graph(r)
    F = V-set(C)
    S = set(P+[s])
    assert closure(S, V, adj) == F
    assert closure(S-{s}, V, adj) == F-{s, D[0], a}
    assert closure(S-{P[0]}, V, adj) == F-{P[0], a, q}
    for j in range(1,r):
        assert closure(S-{P[j]}, V, adj) == S-{P[j]}|{D[0],a}
    for x in C:
        assert s in closure(S-{s}|{x}, V, adj)
    # The explicit branch decomposition.
    tree = group(ce)
    for i,edges in enumerate(mods):
        module = (merge(group(edges[:2]), merge(group(edges[2:5]), leaf(edges[5])))
                  if i==0 else merge(group(edges[:2]), leaf(edges[2])))
        tree = merge(tree, module)
    tree = merge(tree, group(pe))
    assert width(tree) == r+1
    bs = [{c} for c in C]+[{d,p} for d,p in zip(D,P)]
    bs[r] |= {s,a,q}
    assert set.union(*bs) == V and sum(map(len, bs)) == len(V)
    assert all(len(list(components(b,adj))) == 1 for b in bs)
    H = set(range(2*r))
    ha = {v:set() for v in H}
    for i,j in combinations(H,2):
        if any(adj[u]&bs[j] for u in bs[i]):
            ha[i].add(j)
            ha[j].add(i)
    for i in range(r):
        assert ha[i] == (set(range(r))-{i})|{r+i, r+(i-1)%r}
        assert ha[r+i] == (set(range(r,2*r))-{r+i})|{i,(i+1)%r}
    assert all(len(v)==r+1 for v in ha.values())
    core_cuts = 0
    if r <= 8:
        for z in powerset_le(H,r):
            assert len(list(components(H-z,ha))) == 1
            core_cuts += 1
    ambient_cuts = 0
    if r <= 5:
        for z in powerset_le(V,r):
            untouched = [b for b in bs if not b&z]
            assert len([Q for Q in components(V-z,adj) if all(b<=Q for b in untouched)]) == 1
            ambient_cuts += 1
    return r+1,r,core_cuts,ambient_cuts


if __name__ == '__main__':
    totals = [0]*4
    for r in range(2,41):
        for i,k in enumerate(test(r)):
            totals[i] += k
    print('PASS: r=2..40; deletion closures, C additions, core cuts, ambient cuts =',totals,
          '; all 39 explicit branch decompositions have width r+1')
