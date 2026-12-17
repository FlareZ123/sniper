#!/usr/bin/env python3
"""Independent exact regression for the path/component budget lemmas.

Enumerates every labelled graph through order six, computes longest paths
by subset endpoint DP, and checks all applicable nonedge insertions.  No
third-party packages; no finite-order inference is used in the theorem.
"""
from collections import Counter
from itertools import combinations
from math import floor
import random


def bits(mask):
    while mask:
        x = mask & -mask
        mask ^= x
        yield x.bit_length() - 1


def graph(n, edges, mask):
    adj = [0] * n
    for j in bits(mask):
        u, v = edges[j]
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def path_dp(adj, monotone=False):
    n = len(adj)
    deg = [a.bit_count() for a in adj]
    arcs = [a & sum(1 << v for v in range(n) if deg[v] >= deg[u])
            if monotone else a for u, a in enumerate(adj)]
    end = [0] * (1 << n)
    for i in range(n):
        end[1 << i] = 1 << i
    for m in range(1, 1 << n):
        for u in bits(end[m]):
            for v in bits(arcs[u] & ~m):
                b = 1 << v
                end[m | b] |= b
    return end


def largest_component(adj, mask):
    best = 0
    rest = mask
    while rest:
        todo = rest & -rest
        reached = todo
        while todo:
            u = next(bits(todo))
            todo ^= 1 << u
            fresh = adj[u] & mask & ~reached
            reached |= fresh
            todo |= fresh
        rest &= ~reached
        if reached.bit_count() > best.bit_count():
            best = reached
    return best


def budgets(adj):
    n = len(adj)
    deg = [a.bit_count() for a in adj]
    cls = [0] * (n + 1)
    for u, d in enumerate(deg):
        cls[d] |= 1 << u
    end = path_dp(adj)
    lengths = []
    comp = []
    for s in cls:
        best = 0
        m = s
        while m:
            if end[m]:
                best = max(best, m.bit_count())
            m = (m - 1) & s
        lengths.append(best)
        comp.append(largest_component(adj, s))
    sizes = [s.bit_count() for s in cls]
    mc = [c.bit_count() for c in comp]
    delta = [b - l for b, l in zip(sizes, lengths)]
    defect = [b - m for b, m in zip(sizes, mc)]
    mp = max(m.bit_count() for m, ends in enumerate(path_dp(adj, True))
             if ends)
    return (deg, cls, end, lengths, comp, sizes, mc, delta, defect, mp)


def terminal(end, cls, ell, u, v):
    s = cls & ~(1 << v)
    m = s
    while m:
        if m.bit_count() == ell and end[m] & (1 << u):
            return True
        m = (m - 1) & s
    return False


def check(n, adj, info, insertions, stats):
    deg, cls, end, lengths, comp, sizes, mc, delta, defect, mp = info
    P, F = sum(lengths), sum(mc)
    D, C = sum(delta), sum(defect)
    assert mp <= P <= F <= n and P + D == F + C == n
    lim = min((z[-1] for _, _, z in insertions), default=n)
    stats['graphs'] += 1
    for u, v, new in insertions:
        d, e = deg[u], deg[v]
        np, nf = sum(new[3]), sum(new[6])
        nm = new[-1]
        stats['nonedges'] += 1
        if delta[d] + delta[d + 1] + delta[e] + delta[e + 1] == 0:
            assert np <= P
            stats['inactive_pair'] += 1
        if d != e:
            continue
        if not sizes[d + 1]:
            assert nm <= P + 1
            stats['absent_successor'] += 1
            if nm == P + 1:
                assert terminal(end, cls[d], lengths[d], u, v) or terminal(
                    end, cls[d], lengths[d], v, u)
                stats['terminal_equality'] += 1
        elif not ((adj[u] | adj[v]) & cls[d + 1]):
            assert nm <= P
            stats['isolated_promotion'] += 1
        uv = (1 << u) | (1 << v)
        outside = cls[d + 1] & ~comp[d + 1]
        if (uv & comp[d]) == uv and mc[d] >= defect[d] + 2 and not (
                (adj[u] | adj[v]) & outside):
            assert nf <= F
            stats['component_no_gain'] += 1
    for k in range(mp + 1, lim + 1):
        r = n - k
        stats['saturated_pairs'] += 1
        assert D <= r + 2 and C <= r + 2
        if P < k:
            stats['path_obstruction'] += 1
            assert D in (r + 1, r + 2)
            for d in range(n):
                if sizes[d + 1]:
                    assert sizes[d] <= (d + 1) * (1 + sizes[d + 1])
                elif any(du == d and dv == d for du, dv in
                         ((deg[u], deg[v]) for u, v, _ in insertions)):
                    assert D == r + 1 and delta[d] > 0
        if F < k:
            stats['component_obstruction'] += 1
            for d in range(n):
                assert sizes[d] <= 2 * defect[d] + (d + 1) * defect[d + 1] + d + 1
            # Avoid floating point in the final bound (multiply by n^2).
            twice_e = sum(deg)
            assert n**3 <= (4*twice_e + 6*n)*(r+2)*n + (
                2*twice_e+n)*(2*twice_e+2*n)


def exhaustive(stats):
    for n in range(2, 7):
        edges = list(combinations(range(n), 2))
        N = 1 << len(edges)
        all_info = [budgets(graph(n, edges, m)) for m in range(N)]
        for m, info in enumerate(all_info):
            adj = graph(n, edges, m)
            insertions = [(u, v, all_info[m | (1 << j)])
                          for j, (u, v) in enumerate(edges) if not m >> j & 1]
            check(n, adj, info, insertions, stats)
        print('exhaustive n', n, 'graphs', N, flush=True)


def random_cases(stats):
    rng = random.Random(47122026)
    for n in range(7, 11):
        edges = list(combinations(range(n), 2))
        for trial in range(70):
            p = rng.random()
            m = sum(1 << j for j in range(len(edges)) if rng.random() < p)
            adj = graph(n, edges, m)
            info = budgets(adj)
            insertions = [(u, v, budgets(graph(n, edges, m | (1 << j))))
                          for j, (u, v) in enumerate(edges) if not m >> j & 1]
            check(n, adj, info, insertions, stats)
        print('seeded n', n, 'graphs', 70, flush=True)


if __name__ == '__main__':
    stats = Counter()
    exhaustive(stats)
    random_cases(stats)
    assert stats['path_obstruction'] and stats['component_obstruction']
    assert stats['isolated_promotion'] and stats['terminal_equality']
    print(dict(sorted(stats.items())))
    print('CLZ budget regression PASS')
