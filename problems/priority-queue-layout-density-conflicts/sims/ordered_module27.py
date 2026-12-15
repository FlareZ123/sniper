#!/usr/bin/env python3
"""Exact diagnostics for interval palette modules and the comb/path blow-up.
All arithmetic is integer. Brute oracles are separate from transfer routines.
The general hierarchy test verifies the interface algebra, not the A15 algorithm.
"""
from itertools import product
import random

ZERO = (0, 0, 0, 0)
ID = (1, 0, 0, 1)
COLORS = (0, 1, 2)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def mul(a, b):
    x, y, z, w = a
    p, q, r, s = b
    return x*p+y*r, x*q+y*s, z*p+w*r, z*q+w*s


def scale(a, x):
    return tuple(x*y for y in a)


def msum(xs):
    s = ZERO
    for x in xs:
        s = add(s, x)
    return s


def word_product(w, mats):
    v = ID
    for i, c in enumerate(w):
        v = mul(v, mats[i][c])
    return v


def brute(lists, mats, edges):
    """Independent physical-word enumeration with exact palette tables."""
    table = [ZERO] * 8
    for w in product(*lists):
        if any(w[i] == w[j] for i, j in edges):
            continue
        used = sum(1 << c for c in set(w))
        table[used] = add(table[used], word_product(w, mats))
    return table


def mask_dp(lists, mats):
    """An independent consecutive block, exact USED (not allowed) masks."""
    a = [ID] + [ZERO] * 7
    for ls, ws in zip(lists, mats):
        b = [ZERO] * 8
        for s in range(8):
            for c in ls:
                t = s | (1 << c)
                b[t] = add(b[t], mul(a[s], ws[c]))
        a = b
    return a


def comb_geometry(s, k, m):
    assert s >= 4 and k >= 1 and m >= 1
    p = s*k
    n = p+1+2*m
    reach = [0]*n
    h = [0]*n
    for b in range(s):
        for i in range(b*k, (b+1)*k):
            reach[i] = (b+2)*k-1 if b < s-1 else p
            h[i] = b
    reach[p] = p+m
    h[p] = s
    for i in range(m):
        a, b = p+1+i, p+2*m-i
        reach[a], reach[b] = b, b
        h[a], h[b] = s+2*m-2*i, s+2*m-2*i+1
    actual = {(i, j) for i in range(n) for j in range(i+1, n)
              if j <= reach[i] and h[i] < h[j]}
    target = {(i, j) for b in range(s-1)
              for i in range(b*k, (b+1)*k)
              for j in range((b+1)*k, (b+2)*k)}
    target |= {(i, p) for i in range(p-k, p)}
    target |= {(p, p+1+i) for i in range(m)}
    target |= {(p+1+i, p+2*m-i) for i in range(m)}
    assert actual == target
    # Literal original-source F.1 matching, distinct integer endpoints/weights.
    D = n+1
    left = [-D*reach[i]-(i+1) for i in range(n)]
    right = [-D*i for i in range(n)]
    weights = [D*h[i]-i+n for i in range(n)]
    assert len(set(left+right)) == 2*n and len(set(weights)) == n
    assert all(l < r for l, r in zip(left, right))
    source = {(i, j) for i in range(n) for j in range(i+1, n)
              if left[i] < right[j] < right[i] and weights[j] > weights[i]}
    assert source == actual
    return actual


def comb_transfer(s, k, m, lists, mats):
    """Linear-size arithmetic recurrence, valid for signed/noncommuting matrices."""
    p = s*k
    a = mask_dp(lists[:k], mats[:k])
    for b in range(1, s):
        tab = mask_dp(lists[b*k:(b+1)*k], mats[b*k:(b+1)*k])
        a = [ZERO]+[mul(msum(a[t] for t in range(1, 8) if not (t & u)), tab[u])
                    for u in range(1, 8)]
    result = ZERO
    for gamma in lists[p]:
        # Do not multiply independent matching arms out of event order.
        inside = ID
        for i in range(m-1, -1, -1):
            u, v = p+1+i, p+2*m-i
            inside = msum(mul(mul(mats[u][a], inside), mats[v][b])
                          for a in lists[u] for b in lists[v]
                          if a != gamma and a != b)
        pref = msum(a[t] for t in range(1, 8) if not (t & (1 << gamma)))
        result = add(result, mul(mul(pref, mats[p][gamma]), inside))
    return result


def closed_count(s, k, m):
    q = 2**k-2
    u, v = 1, q
    for _ in range(1, s):
        u, v = 2*u+v, q*u
    return 3 * 4**m * (2*u+v)


def min_root_cut(k):
    """All bipartitions; merging root children cannot increase cross defect."""
    n = 4*k
    full = (1 << n)-1
    missing = [sum(1 << j for j in range(n)
                   if j != i and abs(i//k-j//k) != 1) for i in range(n)]
    best = n
    tested = 0
    for a in range(1, 1 << (n-1)):
        b = full ^ a
        defect = max((missing[i] & (b if a >> i & 1 else a)).bit_count()
                     for i in range(n))
        best = min(best, defect)
        tested += 1
    assert best == k
    return tested


def hierarchy_table(node, lists, mats, edges):
    """Test-only general hierarchy algorithm: enumerate quotient masks.
    A15 replaces this enumeration by ordered bounded-width transfer in theorem.
    Node is an int leaf or tuple of ordered child nodes.
    """
    if isinstance(node, int):
        t = [ZERO] * 8
        for c in lists[node]:
            t[1 << c] = mats[node][c]
        return [node], t
    child = [hierarchy_table(c, lists, mats, edges) for c in node]
    qedges = []
    for i in range(len(child)):
        for j in range(i+1, len(child)):
            vi, vj = child[i][0], child[j][0]
            c = sum((x, y) in edges for x in vi for y in vj)
            assert c in (0, len(vi)*len(vj))
            if c:
                qedges.append((i, j))
    cumulative = [ZERO]*8
    for T in range(8):
        domains = [[u for u in range(1, 8) if u & ~T == 0] for _ in child]
        for masks in product(*domains):
            if any(masks[i] & masks[j] for i, j in qedges):
                continue
            w = ID
            for (_, table), u in zip(child, masks):
                w = mul(w, table[u])
            cumulative[T] = add(cumulative[T], w)
    exact = [msum(scale(cumulative[t], (-1)**((u ^ t).bit_count()))
                  for t in range(8) if t & ~u == 0) for u in range(8)]
    return sum((c[0] for c in child), []), exact


def random_hierarchy(lo, hi, rng, edges):
    if hi == lo+1:
        return lo
    split = sorted(rng.sample(range(lo+1, hi), rng.randint(1, min(3, hi-lo-1))))
    boundaries = [lo] + split + [hi]
    intervals = list(zip(boundaries, boundaries[1:]))
    node = tuple(random_hierarchy(a, b, rng, edges) for a, b in intervals)
    for i, (a, b) in enumerate(intervals):
        for c, d in intervals[i+1:]:
            if rng.randrange(2):
                edges.update((x, y) for x in range(a, b) for y in range(c, d))
    return node


def random_weights(n, rng):
    lists = [tuple(c for c in COLORS if rng.randrange(2)) or (rng.randrange(3),)
             for _ in range(n)]
    mats = [[tuple(rng.randint(-2, 2) for _ in range(4)) for _ in COLORS]
            for _ in range(n)]
    return lists, mats


def main():
    rng = random.Random(2705779)
    g = 0
    for s, k, m in product(range(4, 10), range(1, 9), range(1, 9)):
        comb_geometry(s, k, m)
        g += 1
    cuts = sum(min_root_cut(k) for k in range(1, 5))
    fool = 0
    for m in range(1, 7):
        for x, y in product(product(range(2), repeat=m), repeat=2):
            assert all(a != 1-b for a, b in zip(x, y)) == (x == y)
            fool += 1
    hchecks = 0
    for _ in range(300):
        n = rng.randint(2, 9)
        edges = set()
        node = random_hierarchy(0, n, rng, edges)
        lists, mats = random_weights(n, rng)
        assert hierarchy_table(node, lists, mats, edges)[1] == brute(lists, mats, edges)
        hchecks += 1
    cchecks = 0
    for _ in range(100):
        s, k, m = rng.randint(4, 6), rng.randint(1, 2), rng.randint(1, 2)
        n = s*k+1+2*m
        lists, mats = random_weights(n, rng)
        edges = comb_geometry(s, k, m)
        assert comb_transfer(s, k, m, lists, mats) == msum(brute(lists, mats, edges))
        cchecks += 1
    for s, k, m in [(4,1,1),(4,2,1),(5,1,2),(4,1,3),(32,40,64),(64,64,100)]:
        n = s*k+1+2*m
        got = comb_transfer(s, k, m, [COLORS]*n, [[ID]*3]*n)
        assert got == scale(ID, closed_count(s, k, m))
        if n <= 11:
            assert got == msum(brute([COLORS]*n, [[ID]*3]*n, comb_geometry(s,k,m)))
    # Explicit noncommutativity witness.
    assert mul((0,1,0,0), (0,0,1,0)) != mul((0,0,1,0), (0,1,0,0))
    print(f'PASS: {g} exact source geometries; {cuts} root bipartitions; '
          f'{fool} fooling cross pairs; {hchecks} hierarchy tables; '
          f'{cchecks} noncommuting comb counts; 6 closed-count cases, max N=4297')


if __name__ == '__main__':
    main()
