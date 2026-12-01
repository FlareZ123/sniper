#!/usr/bin/env python3
"""Independent exact regression for the Critic's two fort theorems.
Standard library only. Proofs are analytic; the finite checks do not prove
any unbounded assertion. Enumerates all labelled graphs through order 6,
all one-sided missing-owner multiplicities for 2<=p<=5, 2<=q<=7, and
sharp degree examples up to delta=12.
"""
from itertools import combinations
from math import comb

def adjacency(n, edges):
    a = [0] * n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a

def masks(n):
    return sorted(range(1 << n), key=int.bit_count)

def min_forts(a):
    ans = []
    for f in masks(len(a))[1:]:
        if any(f & g == g for g in ans):
            continue
        if all((f >> u) & 1 or (b & f).bit_count() != 1
               for u, b in enumerate(a)):
            ans.append(f)
    return ans

def force(a, s):
    allv = (1 << len(a)) - 1
    while True:
        new = s
        for u, b in enumerate(a):
            if s & (1 << u):
                w = b & ~s
                if w and not w & (w - 1):
                    new |= w
        if new == s:
            return s == allv
        s = new

def min_zfs(a):
    z = len(a) + 1
    for s in masks(len(a)):
        if s.bit_count() > z:
            break
        if force(a, s):
            z = s.bit_count()
            yield s

def is_degree_extremal(a, delta):
    n = len(a)
    m = sum(b.bit_count() for b in a) // 2
    if delta == 1:
        return (n, m) in ((2, 1), (3, 2))
    if delta == 2:
        return n == 4 and m in (4, 5)
    return n == delta + 2 and m == comb(n, 2) - 1

def check(a, trace_checks=True):
    f = min_forts(a)
    delta = min(b.bit_count() for b in a)
    ssets = list(min_zfs(a))
    z = ssets[0].bit_count()
    m = len(f)
    assert m >= z + comb(max(delta - 1, 0), 2), (a, m, z, delta)
    if delta:
        assert (m == 1 + comb(delta, 2)) == is_degree_extremal(a, delta), (a, m, delta)
    checked = 0
    if trace_checks:
        for s in ssets:
            traces = {g & s for g in f}
            assert all((1 << u) in traces for u in range(len(a)) if s >> u & 1)
            # Select the least two bits of each non-singleton trace.
            # Every (t+1)-subset of blue neighbors must contain one such edge.
            pairs = []
            for g in traces:
                if g.bit_count() >= 2:
                    b = g & -g
                    pairs.append(b | ((g ^ b) & -(g ^ b)))
            for u, neigh in enumerate(a):
                if not s >> u & 1:
                    continue
                blue = neigh & s
                white = neigh & ~s
                t = white.bit_count()
                verts = [v for v in range(len(a)) if blue >> v & 1]
                for xs in combinations(verts, t + 1):
                    xmask = sum(1 << v for v in xs)
                    assert any(xmask & e == e for e in pairs), (a, s, u, xmask)
                    checked += 1
                if t == 1:
                    for x, y in combinations(verts, 2):
                        assert (1 << x | 1 << y) in traces, (a, s, u, x, y)
    return checked

def comps(q, r):
    if r == 1:
        yield (q,)
        return
    for i in range(q + 1):
        for v in comps(q-i, r-1):
            yield (i,) + v

def one_sided(p, counts):
    owners = [s for s, t in enumerate(counts) for _ in range(t)]
    return adjacency(p+len(owners), ((i, p+j) for j, s in enumerate(owners)
                                      for i in range(p) if s != i+1))

def check_one_sided():
    checked = 0
    exceptional = 0
    for p in range(2, 6):
        for q in range(2, 8):
            for counts in comps(q, p+1):
                a = one_sided(p, counts)
                if min(b.bit_count() for b in a) < 2:
                    continue
                owners = [i for i in range(p) if counts[i+1]]
                pred = (1 << owners[0]) if len(owners)==1 and counts[owners[0]+1]>=2 else 0
                union = 0
                for f in min_forts(a):
                    union |= f
                irrelevant = ((1 << len(a))-1) ^ union
                assert irrelevant == pred, (p, counts, irrelevant, pred)
                checked += 1
                exceptional += bool(pred)
    return checked, exceptional

def main():
    ngraphs = constraints = 0
    for n in range(1, 7):
        edges = list(combinations(range(n), 2))
        for e in range(1 << len(edges)):
            a = adjacency(n, (uv for i, uv in enumerate(edges) if e >> i & 1))
            constraints += check(a)
            ngraphs += 1
    print('labelled graphs:', ngraphs, 'local trace subset checks:', constraints, flush=True)
    for delta in range(1, 13):
        n = delta+2
        a = adjacency(n, (uv for uv in combinations(range(n), 2) if uv != (0,1)))
        check(a, trace_checks=False)
        assert len(min_forts(a)) == 1 + comb(delta,2)
    print('sharp constructions: 12', flush=True)
    checked, exceptional = check_one_sided()
    print('one-sided multiplicity patterns:', checked, 'exceptional:', exceptional, flush=True)
    print('PASS')

if __name__ == '__main__':
    main()
