#!/usr/bin/env python3
"""Exact edge-ground linkage and rooted topological surgery diagnostics."""
from itertools import combinations
from random import Random
import sys


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length() - 1
        x ^= l


def incidence(n, edges):
    inc = [0] * n
    for i, (u, v) in enumerate(edges):
        inc[u] |= 1 << i
        inc[v] |= 1 << i
    return inc


def boundary(inc, F, full):
    return sum(1 << v for v, I in enumerate(inc) if I & F and I & (full ^ F))


def linked_paths(n, edges, S, X, Y):
    common = X & Y
    fixed = [([v], []) for v in bits(common)]
    X ^= common
    Y ^= common
    adj = [[] for _ in range(n)]
    for i in bits(S):
        u, v = edges[i]
        adj[u].append((v, i))
        adj[v].append((u, i))
    starts = list(bits(X))

    def solve(j, used, leftY):
        if j == len(starts):
            return [] if not leftY else None
        x = starts[j]
        blocked = used | (X ^ (1 << x)) | (Y ^ leftY)

        def dfs(v, vm, path, ep):
            if leftY >> v & 1:
                tail = solve(j + 1, used | vm, leftY ^ (1 << v))
                return [(path, ep)] + tail if tail is not None else None
            for u, i in adj[v]:
                if (blocked | vm) >> u & 1:
                    continue
                z = dfs(u, vm | (1 << u), path + [u], ep + [i])
                if z is not None:
                    return z
            return None
        return dfs(x, 1 << x, [x], [])

    z = solve(0, common, Y)
    return None if z is None else fixed + z


def check_strip(n, edges, inc, full, A, S, O, counters):
    X = boundary(inc, A, full)
    Y = boundary(inc, A | S, full)
    k = X.bit_count()
    if k != Y.bit_count():
        return
    counters[0] += 1
    linked = True
    T = S
    while True:
        if boundary(inc, A | T, full).bit_count() < k:
            linked = False
            break
        if T == 0:
            break
        T = (T - 1) & S
    paths = linked_paths(n, edges, S, X, Y)
    assert (paths is not None) == linked, (n, edges, A, S, O, X, Y)
    if not linked:
        return
    counters[1] += 1
    assert len(paths) == k
    allp = 0
    assert {p[0][0] for p in paths} == set(bits(X))
    assert {p[0][-1] for p in paths} == set(bits(Y))
    for p, ep in paths:
        assert len(ep) == len(p) - 1
        pm = sum(1 << v for v in p)
        assert pm.bit_count() == len(p) and not (allp & pm)
        allp |= pm
        for v in p[1:-1]:
            assert not (inc[v] & (A | O))
        for u, v, i in zip(p, p[1:], ep):
            assert S >> i & 1 and set(edges[i]) == {u, v}
    rep = list(range(n))
    for p, ep in paths:
        rep[p[0]] = p[-1]
    for i in bits(A):
        u, v = edges[i]
        assert rep[u] != rep[v]
    counters[2] += 1

    # Stronger topological gluing under matching inside degrees and
    # protected high-degree vertices (each has a retained incident edge).
    high = sum(1 << v for v, I in enumerate(inc) if I.bit_count() > 3)
    if any((high >> v & 1) and not (inc[v] & (A | O)) for v in range(n)):
        return
    if any(len(p) > 1 and any(high >> v & 1 for v in p) for p, _ in paths):
        return
    if any((inc[p[0]] & A).bit_count() != (inc[p[-1]] & (A | S)).bit_count()
           for p, _ in paths):
        return
    counters[3] += 1
    mapv = list(range(n))
    extensions = {}
    for p, ep in paths:
        x, y = p[0], p[-1]
        if x == y:
            continue
        dx = (inc[x] & A).bit_count()
        dy = (inc[y] & O).bit_count()
        assert dx + dy <= 3
        if dx == 1:
            mapv[x] = y
            extensions[x] = (p, ep)
        else:
            assert dy == 1
            mapv[y] = x
            extensions[y] = (p[::-1], ep[::-1])
    kept_v = {mapv[v] for v in range(n) if inc[v] & (A | O)}
    used_internal = set()
    used_edges = set()
    for i in bits(A | O):
        u, v = edges[i]
        pu, eu = extensions.get(u, ([u], []))
        pv, ev = extensions.get(v, ([v], []))
        vp = pu[::-1] + pv
        ei = eu[::-1] + [i] + ev
        assert vp[0] == mapv[u] and vp[-1] == mapv[v]
        assert len(vp) == len(set(vp)) and len(ei) == len(vp) - 1
        assert not (set(vp[1:-1]) & (kept_v | used_internal))
        assert not (set(ei) & used_edges)
        for a, b, j in zip(vp, vp[1:], ei):
            assert set(edges[j]) == {a, b}
        used_internal.update(vp[1:-1])
        used_edges.update(ei)
    assert (A | O).bit_count() < full.bit_count()
    counters[4] += sum(len(p) > 1 for p, _ in paths)
    counters[5] += (X & Y).bit_count()


def all_strips(n, edges, counters):
    m = len(edges)
    if m < 3:
        return
    full = (1 << m) - 1
    inc = incidence(n, edges)
    for A in range(1, full):
        remaining = full ^ A
        S = (remaining - 1) & remaining
        while S:
            O = remaining ^ S
            check_strip(n, edges, inc, full, A, S, O, counters)
            S = (S - 1) & remaining


def main():
    c = [0] * 6
    n = 5 if len(sys.argv) < 2 else int(sys.argv[1])
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        edges = [pairs[i] for i in bits(mask)]
        all_strips(n, edges, c)
    print('all simple graphs n=', n, 'graphs=', 1 << len(pairs), 'counts=', c, flush=True)
    rng = Random(471711)
    d = [0] * 6
    for _ in range(1800):
        n = rng.randint(4, 9)
        pairs = list(combinations(range(n), 2))
        edges = [rng.choice(pairs) for _ in range(rng.randint(3, 17))]
        inc = incidence(n, edges)
        full = (1 << len(edges)) - 1
        for _ in range(100):
            A = S = O = 0
            for j in range(len(edges)):
                z = rng.randrange(3)
                if z == 0:
                    A |= 1 << j
                elif z == 1:
                    S |= 1 << j
                else:
                    O |= 1 << j
            if A and S and O:
                check_strip(n, edges, inc, full, A, S, O, d)
    print('random multigraphs=1800 sampled partitions=180000 counts=', d, flush=True)
    print('counts: equal-boundary, linked, minor-checked, topological-checked, nonzero transfers, common boundary')


if __name__ == '__main__':
    main()
