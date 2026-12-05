#!/usr/bin/env python3
"""Independent exact audit of WOWII 367 equality and strict failures.
No imported project solver. NetworkX generates nonisomorphic trees;
a subset enumeration of the nonleaf core computes gamma_t exactly.
"""
from collections import Counter
from itertools import combinations
import networkx as nx


def gamma_t(G):
    core = [v for v in G if G.degree(v) >= 2]
    if len(core) <= 1:
        return 2
    idx = {v: i for i, v in enumerate(core)}
    masks = [sum(1 << idx[w] for w in G[v] if w in idx) for v in G]
    for s in range(2, len(core) + 1):
        for ix in combinations(range(len(core)), s):
            mask = sum(1 << i for i in ix)
            if all(mask & m for m in masks):
                return s
    raise AssertionError('nonleaf core must totally dominate')


def mode_min(r, eps):
    z = r * (r - 1) // 2 + 3 + eps
    s = 2
    while s + 2 * (s // 2) < z:
        s += 1
    return s


def spider_arms(G):
    hubs = [v for v in G if G.degree(v) >= 3]
    assert len(hubs) == 1
    hub, = hubs
    return tuple(sorted(nx.shortest_path_length(G, hub, v)
                        for v in G if G.degree(v) == 1))


def tie_type(G):
    H = G.subgraph([v for v in G if G.degree(v) >= 2])
    assert len(H) == 7
    a, = [v for v in G if G.degree(v) == 3]
    b, = [v for v in G if G.degree(v) == 4]
    if max(dict(H.degree()).values()) <= 2:
        x = next(v for v in H if H.degree(v) == 1)
        i, j = (nx.shortest_path_length(H, x, v) for v in (a, b))
        return ('path', *min((i, j), (6-i, 6-j)))
    x, = [v for v in H if H.degree(v) == 3]
    assert x in (a, b)
    y = b if x == a else a
    return ('branch', G.degree(x), nx.shortest_path_length(H, x, y))


def main():
    eq = set()
    bad = set()
    checked = 0
    for n in range(3, 13):
        for G in nx.nonisomorphic_trees(n):
            checked += 1
            f = Counter(dict(G.degree()).values())
            if f[2] < f[1]:
                continue
            r, strict = len(f), int(f[2] > f[1])
            s = gamma_t(G)
            assert s >= mode_min(r, strict)
            if strict:
                assert 3*s >= 4*r
                if 3*s == 4*r:
                    assert r == 3
                    eq.add(spider_arms(G))
            elif 3*s < 4*r:
                if r == 2:
                    assert n == 4 and s == 2
                    bad.add(('P4',))
                else:
                    assert r == 4 and n == 12 and s == 5
                    assert f == Counter({1:5, 2:5, 3:1, 4:1})
                    bad.add(tie_type(G))
    expected_eq = {(1,1,5), (1,2,4), (1,1,6), (1,2,5),
                   (1,1,1,6), (1,1,2,5)}
    positions = {0,1,2,4,5,6}
    expected_bad = {('P4',)}
    for i in positions:
        for j in positions - {i}:
            if {i,j} != {2,4}:
                expected_bad.add(('path', *min((i,j),(6-i,6-j))))
    expected_bad |= {('branch', d, i) for d in (3,4) for i in (1,3,4)}
    assert eq == expected_eq, (eq,expected_eq)
    assert bad == expected_bad, (bad,expected_bad)
    assert len(eq) == 6 and len(bad) == 21
    print(f'{checked} nonisomorphic trees: 6 equality and 21 tied-failure types, PASS')
    print('strict equality', sorted(eq))
    print('tied failures', sorted(bad))

if __name__ == '__main__':
    main()
