#!/usr/bin/env python3
"""Exact reduced-block-tree check of five-label diameter stability.

Python 3 standard library only. Default L=2; pass a larger L to check a
fixed separation distance. The accompanying proof handles unbounded
bridge subdivisions, so a successful check is not an order cutoff.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
import argparse

PAIRS = tuple(combinations(range(5), 2))

@lru_cache(None)
def rooted_trees(n):
    """All rooted unordered trees of n vertices, as tuples of children."""
    if n == 1:
        return ((),)
    children = [(k, t) for k in range(1, n) for t in rooted_trees(k)]
    out = []
    def forest(left, start, ts):
        if left == 0:
            out.append(tuple(ts))
        else:
            for i in range(start, len(children)):
                k, t = children[i]
                if k > left:
                    break
                forest(left-k, i, ts+[t])
    forest(n-1, 0, [])
    return tuple(out)


def unrooted_trees(n):
    """Deduplicate rooted trees by their minimum rerooted canonical code."""
    seen = set()
    for t in rooted_trees(n):
        adj = []
        def visit(t):
            v = len(adj)
            adj.append([])
            for ch in t:
                w = visit(ch)
                adj[v].append(w)
                adj[w].append(v)
            return v
        visit(t)
        def code(v, p):
            return '(' + ''.join(sorted(code(w, v) for w in adj[v] if w != p)) + ')'
        key = min(code(v, -1) for v in range(n))
        if key not in seen:
            seen.add(key)
            yield adj


def compositions_pos(n, k):
    if k == 0:
        if n == 0:
            yield ()
    elif k == 1:
        if n > 0:
            yield (n,)
    else:
        for i in range(1, n-k+2):
            for tail in compositions_pos(n-i, k-1):
                yield (i,) + tail


def label_weights(V, leaves):
    rem = sorted(set(V)-set(leaves))
    for k in range(min(len(rem), 5-len(leaves))+1):
        for extra in combinations(rem, k):
            S = tuple(sorted(set(leaves) | set(extra)))
            for ws in compositions_pos(5, len(S)):
                yield dict(zip(S, ws))


def abstract():
    """Reduced block-cut trees, with multiplicities summing to five."""
    for n in range(2, 9):
        for T in unrooted_trees(n):
            es = tuple((u, v) for u in range(n) for v in sorted(T[u]) if u < v)
            leaves = {i for i in range(n) if len(T[i]) == 1}
            if len(leaves) > 5:
                continue
            branch = [i for i in range(n) if len(T[i]) >= 3]
            for bs in product([0, 1], repeat=len(branch)):
                B = tuple(i for i, b in zip(branch, bs) if b)
                V = set(range(n))-set(B)
                if any(len(T[b]) > 5 for b in B):
                    continue
                for w in label_weights(V, leaves):
                    if any(len(T[v]) == 2 and not w.get(v) for v in V):
                        continue
                    labels = tuple(v for v in sorted(w) for _ in range(w[v]))
                    masks = []
                    for u, v in es:
                        seen = {u}
                        todo = [u]
                        while todo:
                            a = todo.pop()
                            for b in T[a]:
                                if a == u and b == v:
                                    continue
                                if b not in seen:
                                    seen.add(b)
                                    todo.append(b)
                        masks.append(sum(1 << i for i, l in enumerate(labels) if l in seen))
                    assert all(0 < m < 31 for m in masks)
                    yield n, es, B, labels, tuple(masks)


def connected(adj, mask):
    if not mask:
        return True
    reach = mask & -mask
    todo = reach
    while todo:
        bit = todo & -todo
        todo -= bit
        new = adj[bit.bit_length()-1] & mask & ~reach
        reach |= new
        todo |= new
    return reach == mask


@lru_cache(None)
def blocks(d):
    """All simple labelled biconnected graphs on d=3,4,5 ports."""
    es = tuple(combinations(range(d), 2))
    out = []
    for m in range(1 << len(es)):
        adj = [0]*d
        edges = tuple(e for i, e in enumerate(es) if m >> i & 1)
        for a, b in edges:
            adj[a] |= 1 << b
            adj[b] |= 1 << a
        full = (1 << d)-1
        if connected(adj, full) and all(connected(adj, full ^ (1 << v)) for v in range(d)):
            out.append(edges)
    return tuple(out)


def makegraph(n, es, B, lengths, bs):
    adj = []
    def new():
        adj.append(0)
        return len(adj)-1
    def edge(a, b):
        assert a != b
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    vs = {v: new() for v in range(n) if v not in B}
    ports = {b: [] for b in B}
    for (u, v), l in zip(es, lengths):
        if l == 0:
            assert u in B or v in B
            a = vs[u] if u in vs else vs[v] if v in vs else new()
            if u in B:
                ports[u].append(a)
            if v in B:
                ports[v].append(a)
        else:
            a = vs[u] if u in vs else new()
            b = vs[v] if v in vs else new()
            if u in B:
                ports[u].append(a)
            if v in B:
                ports[v].append(b)
            for _ in range(l-1):
                z = new()
                edge(a, z)
                a = z
            edge(a, b)
    for b, b_edges in zip(B, bs):
        p = ports[b]
        for i, j in b_edges:
            edge(p[i], p[j])
    return adj, vs


def independent_number(adj):
    """Exact deletion/closed-neighborhood recursion; no heuristic bound."""
    @lru_cache(None)
    def f(mask):
        if not mask:
            return 0
        v, d = -1, -1
        m = mask
        while m:
            bit = m & -m
            m -= bit
            i = bit.bit_length()-1
            k = (adj[i] & mask).bit_count()
            if k == 0:
                return 1+f(mask ^ bit)
            if k > d:
                v, d = i, k
        z = mask ^ (1 << v)
        return max(f(z), 1+f(z & ~adj[v]))
    return f((1 << len(adj))-1)


def distances(adj, a):
    d = [-1]*len(adj)
    front = seen = 1 << a
    k = 0
    while front:
        m = front
        nextfront = 0
        while m:
            bit = m & -m
            m -= bit
            i = bit.bit_length()-1
            d[i] = k
            nextfront |= adj[i]
        front = nextfront & ~seen
        seen |= front
        k += 1
    assert min(d) >= 0
    return d


def packing_and_q(adj, labels, L):
    if L == 2:
        rho = independent_number(adj)
        ds = {a: distances(adj, a) for a in set(labels)}
    else:
        ds = {a: distances(adj, a) for a in range(len(adj))}
        conflict = [sum(1 << b for b, d in enumerate(ds[a]) if a != b and d < L)
                    for a in range(len(adj))]
        rho = independent_number(conflict)
    q = [ds[labels[i]][labels[j]]//L for i, j in PAIRS]
    return rho, q


def run(L):
    counts = Counter()
    worst = {}
    abstract_count = 0
    for n, es, B, ls, masks in abstract():
        abstract_count += 1
        for lengths in product(*[range(0 if any(x in B for x in e) else 1, L+1)
                                 for e in es]):
            bal = [m for m, l in zip(masks, lengths) if l and m.bit_count() in (2, 3)]
            P = [i for i, (u, v) in enumerate(PAIRS)
                 if all(((m >> u) ^ (m >> v)) & 1 for m in bal)]
            assert len(P) >= 4
            for bs in product(*(blocks(sum(b in e for e in es)) for b in B)):
                adj, vs = makegraph(n, es, B, lengths, bs)
                rho, q = packing_and_q(adj, tuple(vs[l] for l in ls), L)
                top = sorted((q[i] for i in P), reverse=True)[:2]
                gap = sum(q)-sum(top)-4*(rho-1)
                counts[len(B)] += 1
                worst[len(B)] = max(worst.get(len(B), -100), gap)
                if gap > 0:
                    print('FAIL', (gap, n, es, B, ls, masks, lengths, bs, q, rho, P, adj))
                    raise SystemExit(1)
    assert abstract_count == 97
    print('L', L, 'PASS', sum(counts.values()), 'base cases; by block count', dict(sorted(counts.items())),
          '; max gaps', dict(sorted(worst.items())))
    return counts


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('L', nargs='?', type=int, default=2)
    parser.add_argument('--dump-abstract', action='store_true')
    args = parser.parse_args()
    assert args.L >= 2
    assert [len(tuple(unrooted_trees(n))) for n in range(1, 9)] == [1, 1, 1, 2, 3, 6, 11, 23]
    assert [len(blocks(d)) for d in (3, 4, 5)] == [1, 10, 238]
    if args.dump_abstract:
        A = list(abstract())
        print(len(A))
        for n, es, B, ls, masks in A:
            print(n, len(B), *B, *ls)
            for e, m in zip(es, masks):
                print(*e, m)
    else:
        run(args.L)
