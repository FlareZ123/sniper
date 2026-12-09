#!/usr/bin/env python3
"""Exhaustive finite diagnostic for the heavy-light site/bond coupling."""
from itertools import product
import heapq


def tree_from_prufer(n, code):
    g = [[] for _ in range(n)]
    deg = [1] * n
    for x in code:
        deg[x] += 1
    leaves = [v for v in range(n) if deg[v] == 1]
    heapq.heapify(leaves)
    for x in code:
        u = heapq.heappop(leaves)
        g[x].append(u); g[u].append(x)
        deg[x] -= 1
        if deg[x] == 1:
            heapq.heappush(leaves, x)
    if n > 1:
        u, v = leaves
        g[u].append(v); g[v].append(u)
    return g


def components(g, parent, cut, site):
    n = len(g)
    comp = [-1] * n
    sizes = []
    for v in range(n):
        if comp[v] != -1 or (site and v in cut):
            continue
        label = len(sizes)
        comp[v] = label
        stack = [v]
        count = 0
        while stack:
            x = stack.pop(); count += 1
            for y in g[x]:
                child = x if parent[x] == y else y
                blocked = ((x in cut or y in cut) if site else child in cut)
                if not blocked and comp[y] == -1:
                    comp[y] = label; stack.append(y)
        sizes.append(count)
    return comp, sizes


def check(g):
    n = len(g)
    order = [0]; par = [-1] * n
    for v in order:
        for w in g[v]:
            if w != par[v]:
                par[w] = v; order.append(w)
    children = [[w for w in g[v] if par[w] == v] for v in range(n)]
    size = [1] * n
    for v in order[:0:-1]:
        size[par[v]] += size[v]
    heavy = [max(ch, key=lambda w: (size[w], -w)) if ch else -1 for ch in children]
    bad_sites = [None] * n
    for x in range(n):
        bad = {x}; v = x
        while par[v] != -1:
            p = par[v]
            if heavy[p] != v:
                assert 2 * size[v] <= size[p]
                bad.add(p)
            v = p
        assert 2 ** (len(bad) - 1) <= n
        bad_sites[x] = bad
    pair_checks = 0
    for mask in range(1 << n):
        cut = {v for v in range(n) if mask >> v & 1}
        bad = {v for v in range(n) if cut & bad_sites[v]}
        ec, es = components(g, par, cut, False)
        vc, vs = components(g, par, cut, True)
        assert len(bad) >= len(cut)
        if 0 not in cut:
            assert {v for v in range(n) if ec[v] == ec[0]} == {v for v in range(n) if vc[v] == vc[0]}
        for x in range(n):
            sx = vs[vc[x]] if vc[x] >= 0 else 0
            assert sx <= es[ec[x]]
            if x in bad:
                continue
            assert es[ec[x]] - sx <= len(bad)
            for y in range(n):
                if y not in bad:
                    assert (ec[x] == ec[y]) == (vc[x] == vc[y])
                    pair_checks += 1
        a = sorted(es + [0] * n, reverse=True)[:n]
        b = sorted(vs + [0] * n, reverse=True)[:n]
        assert sum(abs(x-y) for x, y in zip(a,b)) <= 2 * len(bad) - len(cut)
    return 1 << n, pair_checks


def main():
    trees = cuts = pairs = 0
    for n in range(1, 7):
        for code in product(range(n), repeat=max(n-2,0)):
            c,p = check(tree_from_prufer(n,code))
            trees += 1; cuts += c; pairs += p
    print(f'PASS trees={trees} cut_sets={cuts} good_ordered_pairs={pairs}')


if __name__ == '__main__':
    main()
