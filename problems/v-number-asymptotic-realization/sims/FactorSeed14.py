#!/usr/bin/env python3
"""Exact factor-critical domination cost for a finite graph (loops allowed).

An odd ear adds 2r fresh clone positions at cost r. Its base-label walk
can repeat vertices. Cost states need only remember the projected support.
The proof and finite search bound are in ../im-results/quadratic-seeds-agent14.md.
No external dependencies. Run with --self-test or a graph6 string.
"""
from functools import lru_cache
import argparse
import itertools


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def adjacency(n, edges):
    a = [0] * n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return tuple(a)


def factor_cost(a, limit=None):
    """Return gamma exactly, or None if no witness of cost <= limit."""
    n = len(a)
    full = (1 << n) - 1
    if limit is None:
        limit = n
    if limit < 0:
        raise ValueError('negative budget')

    @lru_cache(None)
    def nbr(s):
        out = 0
        for i in bits(s):
            out |= a[i]
        return out

    def edgeless(s):
        return not (s & nbr(s))

    if edgeless(full):
        return 0

    @lru_cache(None)
    def iso(s):
        if edgeless(s):
            return 0
        return 1 + min(iso(s & ~(a[i] | 1 << i))
                       for i in bits(s) if a[i] & s)

    upper = iso(full)
    cap = min(limit, upper)
    if cap == 0:
        return None

    # By increasing cost, retain only the cheapest state for each support.
    by_cost = [set() for _ in range(cap + 1)]
    by_cost[1] = {1 << i for i in range(n)}
    costs = {}
    for c in range(1, cap + 1):
        for t in by_cost[c]:
            if t in costs:
                continue
            costs[t] = c
            # State: last base label, union of base labels seen so far.
            states = {(i, t) for i in bits(t)}
            for k in range(1, 2 * (cap - c) + 1):
                states = {(j, u | 1 << j)
                          for i, u in states for j in bits(a[i])}
                if k % 2 == 0:
                    r = k // 2
                    by_cost[c + r].update(u for j, u in states
                                          if u != t and a[j] & t)

    # For any residual edge uv, some chosen component must cover u or v.
    cover = [[] for _ in range(n)]
    for t, c in costs.items():
        nn = nbr(t)
        triple = (c, t, t | nn)
        for i in bits(nn):
            cover[i].append(triple)
    for candidates in cover:
        candidates.sort()

    @lru_cache(None)
    def solve(s, budget):
        if edgeless(s):
            return 0
        if budget == 0:
            return None
        best = iso(s)
        if best > budget:
            best = budget + 1
        u = next(i for i in bits(s) if a[i] & s)
        v = next(bits(a[u] & s))
        candidates = set(cover[u]) | set(cover[v])
        for c, t, closed in sorted(candidates):
            if c >= best or c > budget:
                break
            if t & s != t:
                continue
            val = solve(s & ~closed, min(budget, best - 1) - c)
            if val is not None:
                best = min(best, c + val)
        return best if best <= budget else None

    return solve(full, cap)


def graph6(s):
    s = s.removeprefix('>>graph6<<').strip()
    n = ord(s[0]) - 63
    if not 0 <= n <= 62:
        raise ValueError('only short graph6 supported')
    stream = [int(bool((ord(c) - 63) & (1 << i)))
              for c in s[1:] for i in range(5, -1, -1)]
    ij = [(i, j) for j in range(1, n) for i in range(j)]
    if len(stream) < len(ij):
        raise ValueError('truncated graph6')
    return adjacency(n, [e for e, b in zip(ij, stream) if b])


def brute_clone(a, limit):
    """Independent exact reference: enumerate clone multiplicities.

    For a witness of cost c, total clone count <= 2*c-1. Test
    each connected component by direct perfect-matching recursion.
    Intended only for small graphs.
    """
    n = len(a)
    if not any(a):
        return 0
    best = limit + 1
    for length in range(1, 2 * limit):
        for labels in itertools.combinations_with_replacement(range(n), length):
            s = sum(1 << i for i in set(labels))
            nn = 0
            for i in bits(s):
                nn |= a[i]
            if any(a[i] & ~nn for i in range(n) if not (nn >> i) & 1):
                continue
            aa = [sum(1 << j for j, v in enumerate(labels)
                      if i != j and (a[u] >> v) & 1)
                  for i, u in enumerate(labels)]

            @lru_cache(None)
            def pm(t):
                if not t:
                    return True
                i = next(bits(t))
                rem = t ^ (1 << i)
                return any(pm(rem ^ (1 << j)) for j in bits(aa[i] & rem))

            rem = (1 << length) - 1
            comps = 0
            while rem:
                t = rem & -rem
                while True:
                    nxt = t
                    for i in bits(t):
                        nxt |= aa[i]
                    if nxt == t:
                        break
                    t = nxt
                if not t.bit_count() % 2 or any(not pm(t ^ (1 << i)) for i in bits(t)):
                    break
                comps += 1
                rem ^= t
            if not rem:
                best = min(best, (length + comps) // 2)
    return best if best <= limit else None


def self_test():
    cases = 0
    for loops, nmax in [(False, 5), (True, 4)]:
        for n in range(nmax + 1):
            edges = [(i, j) for i in range(n) for j in range(i if loops else i+1, n)]
            for mask in range(1 << len(edges)):
                a = adjacency(n, [e for i, e in enumerate(edges) if (mask >> i) & 1])
                got = factor_cost(a, 3)
                want = brute_clone(a, 3)
                assert got == want, (n, mask, got, want)
                cases += 1
    for n in range(3, 20):
        a = adjacency(n, [(i, (i+1) % n) for i in range(n)])
        expected = (n+3)//4
        assert factor_cost(a, expected) == expected, n
    for s in ['JCpdUg{[ap_', 'JCp`eikYa|?']:
        assert factor_cost(graph6(s), 2) == 2
    print('PASS', cases, 'labelled graphs; 17 cycles; 2 projective-plane seeds')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('graph6', nargs='?')
    parser.add_argument('--limit', type=int)
    parser.add_argument('--self-test', action='store_true')
    args = parser.parse_args()
    if args.self_test:
        self_test()
    elif args.graph6:
        print(factor_cost(graph6(args.graph6), args.limit))
    else:
        parser.error('provide graph6 or --self-test')
