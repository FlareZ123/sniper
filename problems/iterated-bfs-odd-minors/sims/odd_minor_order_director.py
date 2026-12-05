#!/usr/bin/env python3
"""Finite diagnostics for the private-neighbor order theorem and multipartite formula.

No computed claim is a premise of the analytic proof. Standard library only.
"""
from functools import lru_cache
from itertools import combinations
from random import Random


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def adjacent_union(adj, mask):
    out = 0
    for v in vertices(mask):
        out |= adj[v]
    return out


def complement(adj):
    full = (1 << len(adj)) - 1
    return tuple(full ^ (1 << v) ^ x for v, x in enumerate(adj))


def rank_function(adj):
    @lru_cache(None)
    def F(mask):
        if not mask or all((adj[v] & mask) == (mask ^ (1 << v)) for v in vertices(mask)):
            return 0
        root = mask & -mask
        component = root
        while True:
            larger = component | (adjacent_union(adj, component) & mask)
            if larger == component:
                break
            component = larger
        if component != mask:
            return max(F(component), F(mask ^ component))
        best = min(F(mask ^ (1 << v)) for v in vertices(mask))
        for v in vertices(mask):
            layer = 1 << v
            seen = layer
            worst = 0
            while layer:
                worst = max(worst, F(layer))
                layer = adjacent_union(adj, layer) & mask & ~seen
                seen |= layer
            best = min(best, worst)
            if best == 0:
                break
        return 1 + best
    return F


def odd_number(adj):
    """Independent branch-tree enumeration: crossing edges need only connect."""
    n = len(adj)
    full = (1 << n) - 1
    # Every singleton can have the common positive color; nonsingletons have both.
    candidates = [[] for _ in range(n)]
    for mask in range(1, full + 1):
        v = (mask & -mask).bit_length() - 1
        if mask.bit_count() == 1:
            candidates[v].append((mask, mask, 0))
            continue
        plus = (mask - 1) & mask
        while plus:
            minus = mask ^ plus
            seen = plus & -plus
            while True:
                reach = seen | (adjacent_union(adj, seen & plus) & minus) | (adjacent_union(adj, seen & minus) & plus)
                if reach == seen:
                    break
                seen = reach
            if seen == mask:
                candidates[v].append((mask, plus, minus))
            plus = (plus - 1) & mask
        candidates[v].sort(key=lambda x: x[0].bit_count())
    best = 0

    def dfs(remaining, branches):
        nonlocal best
        if len(branches) > best:
            best = len(branches)
        if len(branches) + remaining.bit_count() <= best:
            return
        v = (remaining & -remaining).bit_length() - 1
        for mask, plus, minus in candidates[v]:
            if mask & remaining != mask or len(branches) + 1 + (remaining ^ mask).bit_count() <= best:
                continue
            pn, mn = adjacent_union(adj, plus), adjacent_union(adj, minus)
            if all(pn & p or mn & m for p, m in branches):
                dfs(remaining ^ mask, branches + [(plus, minus)])
        dfs(remaining ^ (1 << v), branches)
    dfs(full, [])
    return best


def multipartite(parts):
    adj = []
    n = sum(parts)
    full = (1 << n) - 1
    pos = 0
    for s in parts:
        mask = ((1 << s) - 1) << pos
        adj.extend([full ^ mask] * s)
        pos += s
    return tuple(adj)


def rainbow_capacity(cap):
    s = sorted(cap, reverse=True) + [0, 0]
    total = sum(cap)
    return min(total // 3, (total - s[0]) // 2, total - s[0] - s[1])


def packing_formula(parts):
    r = len(parts)
    if max(parts, default=0) <= 1:
        return r
    best = r
    for singles in range(1 << r):
        cap = tuple(x - ((singles >> i) & 1) for i, x in enumerate(parts))
        types = [(i, j) for i in range(r) if not (singles >> i) & 1 for j in range(r) if i != j and cap[i] and cap[j]]
        @lru_cache(None)
        def solve(t, rem):
            if t == len(types):
                return rainbow_capacity(rem)
            i, j = types[t]
            best_t = solve(t+1, rem)
            if rem[i] and rem[j]:
                reduced = list(rem)
                reduced[i] -= 1
                reduced[j] -= 1
                best_t = max(best_t, 1 + solve(t+1, tuple(reduced)))
            return best_t
        best = max(best, singles.bit_count() + solve(0, cap))
    return best


def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for i in range(lo, n + 1):
            for tail in partitions(n - i, i):
                yield (i,) + tail


def greedy_independent(adj, subset):
    out = 0
    while subset:
        v = min(vertices(subset), key=lambda x: (adj[x] & subset).bit_count())
        out |= 1 << v
        subset &= ~((1 << v) | adj[v])
    return out


def private_checks(comp, a):
    n = len(comp)
    full = (1 << n) - 1
    assert max(map(int.bit_count, comp), default=0) <= a
    G = complement(comp)
    F = rank_function(G)
    s = max((x for x in range(1 << n) if not adjacent_union(comp, x) & x), key=int.bit_count)
    q = s.bit_count()
    private = {}
    for u in vertices(full ^ s):
        nb = comp[u] & s
        assert nb
        if nb.bit_count() == 1:
            private[nb.bit_length()-1] = u
    P = sum(1 << v for v in private)
    Q = s ^ P
    conflicts = [0]*n
    for u in vertices(full ^ s):
        nb = comp[u] & s
        if not nb & P:
            i, j = list(vertices(nb))[:2]
            conflicts[i] |= 1 << j
            conflicts[j] |= 1 << i
    assert max((conflicts[v].bit_count() for v in vertices(Q)), default=0) <= a
    T = greedy_independent(conflicts, Q)
    assert T.bit_count() * (a+1) >= Q.bit_count()
    roots = s ^ T
    assert adjacent_union(comp, roots) & (full ^ s) == full ^ s
    remain = full
    for v in vertices(roots):
        assert remain & (1 << v)
        remain &= ~((1 << v) | comp[v])
    assert not adjacent_union(comp, remain) & remain
    f = F(full)
    b = (a-1)//2
    assert f <= roots.bit_count() + b
    U = sum(1 << u for u in private.values())
    I = greedy_independent(comp, U)
    assert I.bit_count()*a >= P.bit_count()
    # The induced complement on S+I must be a matching and isolates.
    induced = s | I
    deg = [(comp[v] & induced).bit_count() for v in vertices(induced)]
    assert all(x <= 1 for x in deg) and sum(deg) == 2*I.bit_count()
    if n <= 8:
        o = odd_number(G)
        assert o >= q + I.bit_count()//3
        assert o >= f+1
    return f


def main():
    count = pair_count = 0
    for n in range(1, 9):
        for parts in partitions(n):
            exact = odd_number(multipartite(parts))
            expected = packing_formula(parts)
            assert exact == expected, (parts, exact, expected)
            count += 1
            if max(parts) <= 2:
                assert exact == len(parts)+parts.count(2)//3
                pair_count += 1
    print('multipartite branch/packing agreement', count, 'pair/singleton cases', pair_count, flush=True)
    rng = Random(20261205)
    dense_count = 0
    for n in range(1, 13):
        for a in range(1, min(n, 5)+1):
            for _ in range(12):
                comp = [0]*n
                pairs = list(combinations(range(n), 2))
                rng.shuffle(pairs)
                for i, j in pairs:
                    if comp[i].bit_count() < a and comp[j].bit_count() < a and rng.randrange(3):
                        comp[i] |= 1 << j
                        comp[j] |= 1 << i
                private_checks(tuple(comp), a)
                dense_count += 1
    print('bounded-degree complement private-neighbor/rank cases', dense_count, 'PASS', flush=True)


if __name__ == '__main__':
    main()
