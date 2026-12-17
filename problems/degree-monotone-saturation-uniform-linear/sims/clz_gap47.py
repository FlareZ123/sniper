#!/usr/bin/env python3
"""Independent exact regression for gap-ending endpoint-profile rules.

All labelled graphs of orders 2--6 and 80 seeded graphs per order 7--10.
Path DP uses explicit directed arcs and simple vertex subsets. Test all
nonedge insertions, not only saturated graphs. No third-party dependencies.
"""
from itertools import combinations
from collections import Counter
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        mask ^= bit
        yield bit.bit_length() - 1


def graph(n, edges, m):
    adj = [0] * n
    for j in bits(m):
        u, v = edges[j]
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def dp(arcs):
    n = len(arcs)
    end = [0] * (1 << n)
    for i in range(n):
        end[1 << i] = 1 << i
    for m in range(1, 1 << n):
        for u in bits(end[m]):
            for v in bits(arcs[u] & ~m):
                b = 1 << v
                end[m | b] |= b
    return end


def info(adj):
    n = len(adj)
    deg = [a.bit_count() for a in adj]
    cls = [0] * (n + 1)
    for u, d in enumerate(deg):
        cls[d] |= 1 << u
    up = [a & sum(1 << v for v in range(n) if deg[u] <= deg[v])
          for u, a in enumerate(adj)]
    down = [a & sum(1 << v for v in range(n) if deg[u] >= deg[v])
            for u, a in enumerate(adj)]
    end, rev = dp(up), dp(down)
    l = [0] * n
    s = [0] * n
    avoid = [[0] * n for _ in range(n)]
    L = [0] * (n + 1)
    for m in range(1, 1 << n):
        z = m.bit_count()
        for x in bits(end[m]):
            l[x] = max(l[x], z)
            if not (m & ~cls[deg[x]]):
                L[deg[x]] = max(L[deg[x]], z)
            for y in range(n):
                if not (m >> y & 1):
                    avoid[x][y] = max(avoid[x][y], z)
        for x in bits(rev[m]):
            if (m & cls[deg[x]]) == 1 << x:
                s[x] = max(s[x], z-1)
    return deg, cls, l, s, avoid, L, max(l)


def check(adj, z, insertions, stats):
    n = len(adj)
    deg, cls, l, s, avoid, L, mp = z
    size = [m.bit_count() for m in cls]
    delta = [b-x for b, x in zip(size, L)]
    P = sum(L)
    gap = [not cls[d+1] for d in deg]
    separated = all(gap)
    assert all(l[x]+s[x] <= mp for x in range(n))
    stats['graphs'] += 1
    for x, y, newmp in insertions:
        stats['nonedges'] += 1
        if not (gap[x] and gap[y]):
            continue
        d, e = deg[x], deg[y]
        if d == e:
            predicted = max(avoid[x][y]+1+s[y], avoid[y][x]+1+s[x])
            stats['same_gap'] += 1
        else:
            if d > e:
                x, y, d, e = y, x, e, d
            predicted = l[x]+1+s[y]
            assert predicted <= P - sum(L[d+1:e+1]) + 1
            stats['mixed_gap'] += 1
        assert predicted <= newmp <= max(mp, predicted)
        if newmp > mp:
            assert newmp == predicted
            stats['strict_gain'] += 1
    lim = min((m for _, _, m in insertions), default=n)
    for k in range(mp+1, lim+1):
        r = n-k
        stats['saturated_pairs'] += 1
        for x, y in combinations(range(n), 2):
            if not (gap[x] and gap[y]):
                continue
            d, e = deg[x], deg[y]
            edge = bool(adj[x] >> y & 1)
            if d == e:
                if not edge:
                    assert max(avoid[x][y]+1+s[y], avoid[y][x]+1+s[x]) >= k
                elif l[x] <= k-1-s[x] and l[y] <= k-1-s[y]:
                    pass
                if max(l[x],l[y]) < min(k-1-s[x], k-1-s[y]):
                    assert edge
            else:
                if d > e:
                    x, y, d, e = y, x, e, d
                assert edge == (l[x]+s[y] <= k-2)
                if not edge:
                    assert sum(size[d+1:e+1]) <= r+1-sum(delta[:d+1])-sum(delta[e+1:])
                    assert sum(L[d+1:e+1]) <= P-k+1
                    stats['mixed_threshold'] += 1
        d = min(deg)
        B = cls[d]
        b = size[d]
        if not cls[d+1] and any(not (adj[x] >> y & 1) for x,y in combinations(bits(B),2)):
            assert L[d] < b
            stats['minimum_gap_nonclique'] += 1
        if separated:
            stats['separated'] += 1
            if P < k:
                assert P+1 == k
                for x,y in combinations(range(n),2):
                    if deg[x] != deg[y]:
                        assert adj[x] >> y & 1
                    elif not adj[x] >> y & 1:
                        # Complete cross joins make every prefix contribution independent.
                        assert max(avoid[x][y],avoid[y][x]) >= sum(L[:deg[x]+1])
                stats['separated_scalar'] += 1
            for j in range(n):
                if size[j] <= max(r+1,j+1):
                    continue
                assert j == d
                assert L[d] < b
                U = [v for v in range(n) if deg[v] > d]
                exceptional = [v for v in U if (adj[v] & B) != B]
                assert len(U) <= d+max(0,r+1-delta[d])
                assert len(exceptional) <= max(0,r+1-delta[d])
                for x,y in combinations(bits(B),2):
                    if l[x] <= l[y]:
                        assert (adj[x]&B).bit_count() <= (adj[y]&B).bit_count()
                    if l[y] <= l[x]:
                        assert (adj[y]&B).bit_count() <= (adj[x]&B).bit_count()
                stats['large_low_class'] += 1
                if r == 1 and exceptional:
                    assert len(exceptional) == 1 and delta[d] == 1
                    w = exceptional[0]
                    assert all(adj[x] >> y & 1 for x,y in combinations(U,2))
                    T = adj[w] & B
                    R = B & ~T
                    assert all((l[x] == b-1) == bool(R >> x & 1) for x in bits(B))
                    q = d-len(U)+1
                    assert q >= 4
                    stats['exceptional_r1'] += 1
    # An independent check of the abstract exceptional-core premises when
    # this graph itself is H (ordinary paths, not degree-monotone paths).
    oe = dp(adj)
    R = 0
    longest = 0
    for m in range(1,1<<n):
        if oe[m]:
            z = m.bit_count()
            if z > longest:
                longest, R = z, oe[m]
            elif z == longest:
                R |= oe[m]
    T = ((1<<n)-1) ^ R
    if longest == n-1 and R and T:
        q = deg[next(bits(R))]
        if T.bit_count() >= q+2 and all(deg[x] == q for x in bits(R)) and all(deg[x] == q-1 for x in bits(T)):
            stats['candidate_core_degrees'] += 1
            def ok(x,y):
                return any(oe[m] >> x & 1 and not (m>>y&1) and
                           (m.bit_count()>=n-1 or (T>>y&1 and m.bit_count()>=n-2))
                           for m in range(1,1<<n))
            if all(ok(x,y) or ok(y,x) for x,y in combinations(range(n),2) if not adj[x]>>y&1):
                assert q>=4
                stats['exceptional_core'] += 1


def main():
    stats=Counter()
    for n in range(2,7):
        edges=list(combinations(range(n),2))
        infos=[info(graph(n,edges,m)) for m in range(1<<len(edges))]
        for m,z in enumerate(infos):
            check(graph(n,edges,m),z,[(x,y,infos[m|(1<<j)][-1]) for j,(x,y) in enumerate(edges) if not m>>j&1],stats)
        print('exhaustive',n,len(infos),flush=True)
    rng=random.Random(4715122026)
    for n in range(7,11):
        edges=list(combinations(range(n),2))
        for _ in range(80):
            p=rng.random(); m=sum(1<<j for j in range(len(edges)) if rng.random()<p)
            check(graph(n,edges,m),info(graph(n,edges,m)),[(x,y,info(graph(n,edges,m|(1<<j)))[-1]) for j,(x,y) in enumerate(edges) if not m>>j&1],stats)
        print('seeded',n,80,flush=True)
    assert all(stats[x] for x in ('same_gap','mixed_gap','strict_gain','mixed_threshold','minimum_gap_nonclique','separated_scalar','large_low_class'))
    print(dict(sorted(stats.items())))
    print('CLZ gap-profile regression PASS')

if __name__=='__main__':
    main()
