#!/usr/bin/env python3
"""Exact rank-three simple-projection pure-count certificate, stdlib only.

Enumerates every cubic kernel with 6 or 8 pure vertices, unbounded
subdivision lengths, and tests necessary vertex/unit-edge root conditions
by exact rational Fourier-Motzkin elimination.
"""
import collections
import functools
import itertools
import math


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def reach(adj, seeds, allowed):
    seen = seeds
    front = seeds
    while front:
        nxt = 0
        for x in bits(front):
            nxt |= adj[x]
        front = nxt & allowed & ~seen
        seen |= front
    return seen


def signatures(adj):
    d = [m.bit_count() for m in adj]
    return [(d[x], tuple(sorted(d[y] for y in bits(m))))
            for x, m in enumerate(adj)]


def isomorphic(a, b):
    """Exhaustive signature-preserving bijections, with edge pruning."""
    sa, sb = signatures(a), signatures(b)
    opts = [[j for j, s in enumerate(sb) if s == x] for x in sa]
    order = sorted(range(len(a)), key=lambda i: (len(opts[i]), -sa[i][0]))
    image = {}
    def dfs(k, used):
        if k == len(order):
            return True
        x = order[k]
        for y in opts[x]:
            if used >> y & 1:
                continue
            if any(((a[x] >> u) & 1) != ((b[y] >> v) & 1)
                   for u, v in image.items()):
                continue
            image[x] = y
            if dfs(k + 1, used | (1 << y)):
                return True
            del image[x]
        return False
    return dfs(0, 0)


def unit_graphs():
    graphs = [()]
    for n in range(1, 9):
        buckets = collections.defaultdict(list)
        for a in graphs:
            avail = [i for i, m in enumerate(a) if m.bit_count() < 3]
            for k in range(min(3, len(avail)) + 1):
                for ns in itertools.combinations(avail, k):
                    mask = sum(1 << x for x in ns)
                    b = tuple(m | ((1 << (n - 1)) if mask >> i & 1 else 0)
                              for i, m in enumerate(a)) + (mask,)
                    key = tuple(sorted(signatures(b)))
                    bucket = buckets[key]
                    if not any(isomorphic(b, c) for c in bucket):
                        bucket.append(b)
        graphs = [a for bucket in buckets.values() for a in bucket]
        yield n, graphs


def pairings(stub):
    if not stub:
        yield ()
        return
    x = stub[0]
    previous = None
    for i in range(1, len(stub)):
        y = stub[i]
        if y == previous:
            continue
        previous = y
        for rest in pairings(stub[1:i] + stub[i+1:]):
            yield ((x, y),) + rest


def norm(r):
    g = math.gcd(*r)
    return tuple(x // g for x in r) if g > 1 else tuple(r)


def reduce_rows(rows):
    # Each row represents c0 + sum(ci*Li) >= 0. For identical slopes,
    # keep the strongest constant. A negative constant alone is impossible.
    best = {}
    for r in rows:
        r = norm(r)
        a, b = r[1:], r[0]
        if not any(a):
            if b < 0:
                return None
            continue
        if a not in best or b < best[a]:
            best[a] = b
    return tuple(sorted((b,) + a for a, b in best.items()))


def neg(a):
    return tuple(-x for x in a)


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


@functools.lru_cache(maxsize=100000)
def feasible(rows):
    # Exact elimination over the reals/rationals, with integer arithmetic.
    # If both signs of a row occur, substitute from that equality first.
    while rows:
        d = len(rows[0])-1
        if not d:
            return all(r[0] >= 0 for r in rows)
        s = set(rows)
        eq = next((r for r in rows if neg(r) in s), None)
        if eq is not None:
            i = next(i for i in range(1, d+1) if eq[i])
            a = eq if eq[i] > 0 else neg(eq)
            z = a[i]
            new = []
            for r in rows:
                q = tuple(z*x-r[i]*y for x, y in zip(r, a))
                new.append(q[:i]+q[i+1:])
        else:
            i = min(range(1, d+1), key=lambda j:
                    sum(r[j] > 0 for r in rows)*sum(r[j] < 0 for r in rows))
            ps = [r for r in rows if r[i] > 0]
            ns = [r for r in rows if r[i] < 0]
            new = [r[:i]+r[i+1:] for r in rows if r[i] == 0]
            for p in ps:
                for n in ns:
                    q = tuple(p[i]*x-n[i]*y for x, y in zip(n, p))
                    new.append(q[:i]+q[i+1:])
        rows = reduce_rows(new)
        if rows is None:
            return False
    return True


def kernel_feasible(n, unit, long, cycles):
    q = len(long)
    zero = (0,)*(q+1)
    one = (1,)+(0,)*q
    forms = [one]*len(unit) + [tuple(int(j == i+1) for j in range(q+1))
                               for i in range(q)]
    edges = unit + list(long)
    inc = [[] for _ in range(n)]
    adj = [0]*n
    for (u, v), w in zip(edges, forms):
        inc[u].append((v, w)); inc[v].append((u, w))
        adj[u] |= 1 << v; adj[v] |= 1 << u
    full = (1 << n)-1
    if reach(adj, 1, full) != full:
        return 0
    base = reduce_rows([(-3 if u == v else -2,) +
                        tuple(int(j == i) for j in range(q))
                        for i, (u, v) in enumerate(long)])
    assert base is not None
    valid = []
    for C in cycles:
        boundary = []
        for c in bits(C):
            out = [(p, w) for p, w in inc[c] if not (C >> p & 1)]
            if len(out) != 1:
                break
            boundary.append(out[0])
        else:
            valid.append((C, boundary))

    def paths(R, C, p):
        out = set()
        def dfs(x, seen, weight):
            if x == p:
                out.add(weight)
                return
            for y, w in inc[x]:
                if not ((C | seen) >> y & 1):
                    dfs(y, seen | (1 << y), add(weight, w))
        for x in bits(R):
            dfs(x, 1 << x, zero)
        return sorted(out)

    def options(R, C, boundary):
        pathlists = [[add(v, w) for v in paths(R, C, p)]
                     for p, w in boundary]
        if any(not a for a in pathlists):
            return []
        # Equal selected minimal path form; all alternate forms no smaller.
        pathlists.sort(key=len)
        out = set()
        for f in pathlists[0]:
            rr = reduce_rows(base + tuple(sub(g, f) for g in pathlists[0]))
            if rr is None or not feasible(rr):
                continue
            def walk(i, rows):
                if i == len(pathlists):
                    out.add(rows)
                    return
                pl = pathlists[i]
                rr = reduce_rows(rows + tuple(sub(g, f) for g in pl))
                if rr is None or not feasible(rr):
                    return
                for g in pl:
                    r = reduce_rows(rr + (neg(sub(g, f)),))
                    if r is not None and feasible(r):
                        walk(i+1, r)
            walk(1, rr)
        return out

    uadj = [0]*n
    for x, y in unit:
        uadj[x] |= 1 << y; uadj[y] |= 1 << x
    roots = [(1 << x, (1 << x) | uadj[x]) for x in range(n)]
    roots += [((1 << x) | (1 << y), (1 << x) | (1 << y))
              for x, y in unit]
    alternatives = []
    for R, excluded in roots:
        rows = set()
        for C, B in valid:
            if not C & excluded:
                rows.update(options(R, C, B))
        if not rows:
            return 1
        alternatives.append(sorted(rows))
    alternatives.sort(key=len)

    def dfs(i, rows):
        if i == len(alternatives):
            return True
        for alt in alternatives[i]:
            r = reduce_rows(rows+alt)
            if r is not None and feasible(r) and dfs(i+1, r):
                return True
        return False
    return 3 if dfs(0, base) else 2


def main():
    expected = [1, 2, 4, 11, 23, 62, 150, 424]
    totals = {}
    for n, graphs in unit_graphs():
        assert len(graphs) == expected[n-1]
        if n not in (6, 8):
            continue
        ct = collections.Counter()
        full = (1 << n)-1
        for a in graphs:
            cycles = [C for C in range(1, full+1) if C.bit_count() >= 3
                      and all((a[x] & C).bit_count() == 2 for x in bits(C))
                      and reach(a, C & -C, C) == C]
            if any(not any(not C & ((1 << x) | a[x]) for C in cycles)
                   for x in range(n)):
                continue
            ct['unit'] += 1
            stub = [x for x in range(n) for _ in range(3-a[x].bit_count())]
            unit = [(x, y) for x in range(n) for y in bits(a[x]) if x < y]
            for long in sorted(set(tuple(sorted(p)) for p in pairings(stub))):
                ct['kernels'] += 1
                ret = kernel_feasible(n, unit, long, cycles)
                ct['connected'] += ret >= 1
                ct['each_root'] += ret >= 2
                ct['feasible'] += ret >= 3
                assert ret != 3, (n, unit, long)
        print(n, dict(ct))
        totals[n] = ct
    assert totals[6]['unit'] == 1 and totals[6]['kernels'] == 15
    assert totals[8]['unit'] == 28 and totals[8]['kernels'] == 1752
    assert totals[6]['feasible'] == totals[8]['feasible'] == 0
    print('PASS', feasible.cache_info())


if __name__ == '__main__':
    main()
