#!/usr/bin/env python3
"""Deterministic edge-disjoint-pair / triple-packing construction.
The proof guarantees success for d >= 6 and k >= 800*d. Smaller cases
are useful diagnostics, not guaranteed instances. Colors are 1,...,k, hub 0.
"""
from collections import Counter, deque
from itertools import combinations
import argparse


def edge(a, b):
    return (a, b) if a < b else (b, a)


def triple(a, b, c):
    return tuple(sorted((a, b, c)))


def paired_paths(k):
    es = list(combinations(range(1, k + 1), 2))
    if len(es) % 2:
        es.pop()
    adj = {v: [] for v in range(1, k + 1)}
    for u, v in es:
        adj[u].append(v)
        adj[v].append(u)
    parent = {1: None}
    order = [1]
    for u in order:
        for v in adj[u]:
            if v not in parent:
                parent[v] = u
                order.append(v)
    assert len(order) == k
    tree = {edge(v, p) for v, p in parent.items() if p is not None}
    incoming = {v: [] for v in adj}
    for u, v in es:
        if (u, v) not in tree:
            incoming[v].append(u)
    for v in reversed(order[1:]):
        p = parent[v]
        if len(incoming[v]) % 2:
            incoming[v].append(p)
        else:
            incoming[p].append(v)
    assert all(len(l) % 2 == 0 for l in incoming.values())
    out = []
    for b in range(1, k + 1):
        l = incoming[b]
        out.extend((l[j], b, l[j+1]) for j in range(0, len(l), 2))
    assert len(out) * 2 == len(es)
    assert {edge(a,b) for a,b,c in out} | {edge(b,c) for a,b,c in out} == set(es)
    return out


def pack(k, d, n):
    assert d >= 6 and k >= 3 and n >= 1
    pairs = paired_paths(k)
    assert n <= len(pairs)
    used = set()
    codeg = Counter()
    deg = Counter()
    occ = Counter()
    fixed_used = set()
    words = []
    r = d - 4
    for i, (a, b, c) in enumerate(pairs[:n]):
        word = [a, b]
        taken = {a, b, c}
        for j in range(r):
            near = set(word[-2:]) | {b, c}
            closing = [tuple(word[-2:])]
            if j == r-1:
                closing += [(word[-1], c), (c, b)]
            feasible = [x for x in range(1, k+1)
                        if x not in taken and occ[x] < k*d
                        and all(codeg[edge(x,y)] < 128*d for y in near)
                        and all(triple(x,y,z) not in used for y,z in closing)]
            if not feasible:
                raise ValueError(f"greedy choice failed at petal {i}, free position {j}; "
                                 f"guaranteed only for k >= 800*d")
            x = min(feasible, key=lambda x: (occ[x], sum(codeg[edge(x,y)] for y in near), x))
            word.append(x)
            taken.add(x)
            occ[x] += 1
        word += [c, b]
        fresh = [triple(*word[j:j+3]) for j in range(d-2)]
        assert len(set(fresh)) == d-2 and not (set(fresh) & used)
        assert all(len(set(t)) == 3 for t in fresh)
        ab, bc = edge(a,b), edge(b,c)
        assert ab not in fixed_used and bc not in fixed_used
        fixed_used.update((ab, bc))
        inc = Counter(e for t in fresh for e in combinations(t, 2))
        assert inc[ab] == inc[bc] == 1 and max(inc.values()) <= 3
        for e, v in inc.items():
            codeg[e] += v
            assert codeg[e] <= 128*d+2+(e in fixed_used)
        for t in fresh:
            used.add(t)
            for x in t:
                deg[x] += 1
                assert deg[x] <= 4*k*d
        words.append(word)
    validate(words, k)
    return words, max(codeg.values()), max(occ.values())


def validate(words, k):
    signatures = set()
    endpoints = set()
    for w in words:
        assert all(1 <= x <= k for x in w)
        ext = [0] + w + [0]
        assert all(a != b for a,b in zip(ext,ext[1:]))
        endpoints.update((w[0], w[-1]))
        for j in range(len(w)):
            s = frozenset(ext[j:j+3])
            assert s not in signatures
            signatures.add(s)
    hub = frozenset({0} | endpoints)
    assert hub not in signatures


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--k', type=int, default=24)
    p.add_argument('--d', type=int, default=6)
    p.add_argument('--n', type=int)
    a = p.parse_args()
    n = a.n if a.n is not None else a.k*(a.k-1)//4
    w, codeg, occ = pack(a.k, a.d, n)
    print(f'PASS k={a.k} d={a.d} n={n} interiors={n*(a.d-2)} '
          f'max_pair_load={codeg} max_free_occ={occ}')
