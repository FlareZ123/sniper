#!/usr/bin/env python3
"""Exact local absorption certificate for the eta=1 exceptional components.
Python standard library only.  See maximum-surplus-near-equality-agent52.md.
All masks encode subsets of vertices or edges.  Nonplanar 7-vertex graphs
are not filtered: this is a necessary-condition relaxation.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, permutations, product


def adjacency(n, es):
    g = [0] * n
    for a, b in es:
        g[a] |= 1 << b
        g[b] |= 1 << a
    return tuple(g)


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def connected(g):
    seen = 1
    while True:
        new = seen
        for i in bits(seen):
            new |= g[i]
        if new == seen:
            return seen == (1 << len(g)) - 1
        seen = new


def max_is(n, es):
    edge_masks = [(1 << a) | (1 << b) for a, b in es]
    for r in range(n, 0, -1):
        ans = [sum(1 << i for i in s) for s in combinations(range(n), r)]
        ans = [m for m in ans if not any(m & e == e for e in edge_masks)]
        if ans:
            return ans


def factor_critical(g):
    @lru_cache(None)
    def perfect(m):
        if not m:
            return True
        x = m & -m
        i = x.bit_length() - 1
        return any(perfect(m ^ x ^ (1 << j)) for j in bits(g[i] & m))
    return all(perfect(((1 << len(g)) - 1) ^ (1 << i)) for i in range(len(g)))


def canonical(n, es):
    g = adjacency(n, es)
    classes = [tuple(i for i in range(n) if g[i].bit_count() == d)
               for d in sorted({x.bit_count() for x in g})]
    return min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es))
               for blocks in product(*(permutations(c) for c in classes))
               for order in [sum(blocks, ())]
               for p in [tuple(order.index(i) for i in range(n))])


def order_seven():
    # Every triangle-free graph of independence 3 has maximum degree <=3.
    # Enumerate labeled graphs recursively, with only necessary pruning.
    n = 7
    pairs = list(combinations(range(n), 2))
    fours = [sum(1 << i for i in s) for s in combinations(range(n), 4)]
    triples = [sum(1 << i for i in s) for s in combinations(range(n), 3)]
    g = [0] * n
    found = set()
    count = 0

    def independent(m):
        return all(not (g[i] & m) for i in bits(m))

    def rec(k, es):
        nonlocal count
        if k == len(pairs):
            if (not connected(g) or any(independent(m) for m in fours)
                    or not any(independent(m) for m in triples)
                    or not factor_critical(tuple(g))):
                return
            count += 1
            found.add(canonical(n, es))
            return
        a, b = pairs[k]
        rec(k + 1, es)
        if g[a].bit_count() < 3 and g[b].bit_count() < 3 and not g[a] & g[b]:
            g[a] |= 1 << b
            g[b] |= 1 << a
            rec(k + 1, es + ((a, b),))
            g[a] ^= 1 << b
            g[b] ^= 1 << a

    rec(0, ())
    print('order-seven labeled', count, 'isomorphism types', len(found), flush=True)
    return sorted(found)


def replace_path(n, es):
    # Dvorak-Masarik-Musilek-Pangrac, Definition 3.
    g = adjacency(n, es)
    out = set()
    for x, u, v, y in permutations(range(n), 4):
        if (g[u].bit_count() != 2 or g[v].bit_count() != 2
                or not (g[x] >> u & 1 and g[u] >> v & 1 and g[v] >> y & 1)):
            continue
        old = [i for i in range(n) if i not in (u, v)]
        mp = {i: j for j, i in enumerate(old)}
        e = [(mp[a], mp[b]) for a, b in es if a in mp and b in mp]
        a, b, c, d, w = range(n - 2, n + 3)
        e += [(a, b), (b, c), (c, d), (d, w), (w, a),
              (mp[x], a), (mp[x], d), (mp[y], w)]
        out.add(canonical(n + 3, e))
    return sorted(out)


def graphs():
    for es in order_seven():
        yield 7, es
    c5 = [(i, (i + 1) % 5) for i in range(5)]
    h8 = replace_path(5, c5)
    h11 = {e for h in h8 for e in replace_path(8, h)}
    assert len(h8) == len(h11) == 1
    for es in sorted(h11):
        assert max_is(11, es)[0].bit_count() == 4
        assert factor_critical(adjacency(11, es))
        yield 11, es


def distances(g, start, omit=None):
    d = [10**6] * len(g)
    d[start] = 0
    queue = deque([start])
    while queue:
        a = queue.popleft()
        for b in bits(g[a]):
            if omit and ((a, b) == omit or (b, a) == omit):
                continue
            if d[b] > d[a] + 1:
                d[b] = d[a] + 1
                queue.append(b)
    return d


def direct_masks(n, es):
    for r in range(n // 2 + 1):
        for direct in combinations(range(len(es)), r):
            if len({v for j in direct for v in es[j]}) != 2 * r:
                continue
            w = []
            cent = []
            N = n
            for i, (a, b) in enumerate(es):
                if i in direct:
                    w.append((a, b))
                    cent.append((a, b))
                else:
                    w.extend(((a, N), (N, b)))
                    cent.append((N,))
                    N += 1
            g = adjacency(N, w)
            if any(distances(g, a, (a, b))[b] < 7 for a, b in w):
                continue
            yield direct, g, cent


def patterns(n, es, W, cent):
    N = len(W)
    D = [distances(W, i) for i in range(N)]
    mis = max_is(n, es)
    near = [x & ((1 << n) - 1) for x in W]
    adj = [near[i] | ((1 << i) if i < n else 0) for i in range(N)]
    edgechoices = [sum(1 << e for e, cs in enumerate(cent) if i in cs)
                   for i in range(N)]
    S0 = [sum(1 << j for j in range(n) if D[i][j] <= 2) for i in range(N)]
    pats, selfp, outside, midpoint = set(), set(), set(), set()

    def rec(opts, start, cur, S, E, A, cap, is_out):
        if all(S & m for m in mis):
            p = (S, E, A)
            pats.add(p)
            (outside if is_out else midpoint).add(p)
            if is_out and not A:
                selfp.add(p)
        if len(cur) == cap:
            return
        for k in range(start, len(opts)):
            v, l = opts[k]
            if any(D[v][w] + l + t < 8 for w, t in cur):
                continue
            if l == 1:
                rec(opts, k + 1, cur + [(v, l)], S | adj[v], E | edgechoices[v],
                    A | ((1 << v) if v < n else 0), cap, is_out)
            else:
                rec(opts, k + 1, cur + [(v, l)], S | (1 << v), E, A, cap, is_out)

    opts = [(v, 1) for v in range(N)] + [(v, 2) for v in range(n)]
    rec(opts, 0, [], 0, 0, 0, len(opts), True)
    for z in range(n, N):
        opts = ([(v, 1) for v in range(n, N) if D[z][v] >= 7]
                + [(v, 2) for v in range(n) if D[z][v] >= 6])
        E = edgechoices[z]
        for v in bits(W[z]):
            E |= edgechoices[v]
        rec(opts, 0, [], S0[z], E, near[z], len(opts), False)
    return sorted(pats), sorted(selfp), len(outside), len(midpoint)


def check(n, es, pats, selfp):
    A = max_is(n, es)[0].bit_count()
    theta = 2 * A - 2
    allmask = (1 << n) - 1
    em = [(1 << u) | (1 << v) for u, v in es]

    @lru_cache(None)
    def cover(mask):
        if not mask:
            return 0
        x = mask & -mask
        return min([1 + cover(mask ^ x)] +
                   [1 + cover(mask ^ e) for e in em if x & e and mask & e == e])

    assert cover(allmask) == theta

    def choices(p):
        S, E, adj = p
        return [1 << i for i in bits(S)] + [em[j] for j in bits(E)]

    @lru_cache(None)
    def can_absorb(group):
        def go(j, used):
            if j == len(group):
                return j + cover(allmask & ~used) <= theta
            return any(go(j + 1, used | m) for m in choices(group[j]) if not used & m)
        return go(0, 0)

    num = 0
    bad = []

    def go(group, start, S):
        nonlocal num
        num += 1
        if not can_absorb(tuple(group)):
            bad.append(('neighbors', tuple(group)))
        for p in selfp:
            if not p[0] & S:
                if not can_absorb(tuple(group + [p])):
                    bad.append(('self_disjoint', tuple(group), p))
            else:
                if any((p[0] & q[0]) & ~q[2] for q in group):
                    continue
                ok = False
                for j, q in enumerate(group):
                    if p[0] & q[0] & q[2]:
                        rr = (q[2], sum(1 << i for i, m in enumerate(em) if m & q[2] == m), q[2])
                        if can_absorb(tuple(group[:j] + [rr] + group[j + 1:])):
                            ok = True
                            break
                if not ok:
                    bad.append(('self_overlap', tuple(group), p))
        if len(group) >= n:
            return
        for j in range(start, len(pats)):
            p = pats[j]
            if not p[0] & S:
                go(group + [p], j + 1, S | p[0])

    go([], 0, 0)
    return num, bad


def main():
    total = Counter()
    for i, (n, es) in enumerate(graphs()):
        agg = Counter()
        for direct, W, cent in direct_masks(n, es):
            p, s, outs, mids = patterns(n, es, W, cent)
            num, bad = check(n, es, p, s)
            if bad:
                print('FAIL', n, es, direct, bad[:3], flush=True)
            agg.update(masks=1, pats=len(p), self=len(s), outside=outs,
                       mid=mids, groups=num, bad=len(bad))
        print('H', i, 'n', n, 'edges', es, dict(agg), flush=True)
        total.update(agg)
    print('TOTAL', total, flush=True)
    assert total['bad'] == 0


if __name__ == '__main__':
    main()
