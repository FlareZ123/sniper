#!/usr/bin/env python3
"""Exact exclusion of three-pair residuals in arbitrary five-factor alphabets.

No numerical solver, arbitrary alphabet cutoff, or random choice. Run beside
prism_five_agent130.py. See the accompanying manuscript for the proof that
wildcard projection and adaptive fresh-label branching cover every finite grid.
"""
from collections import Counter
from functools import reduce, lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product
from operator import and_, or_
import time
from prism_five_agent130 import partitions, bitmask, bits, minimize, solve


def adj(a, b):
    return all(x != y for x, y in zip(a, b))


def eligible(a, X):
    return a not in X and all(not adj(a, x) for x in X)


def critical(y, pairs):
    return any(not adj(x, y) and not adj(z, y) for x, z in pairs)


def prism_shapes():
    pp = list(combinations(range(6), 2))
    edges = {(i, j) for i, j in pp
             if j < 3 or i >= 3 or j == i + 3}
    target = bitmask(k for k, e in enumerate(pp) if e not in edges)
    columns = [w for w in partitions(6, 6)
               if all(w[i] != w[j] for i, j in edges)]
    assert len(columns) == 18
    masks = [bitmask(k for k, (i, j) in enumerate(pp) if w[i] == w[j])
             for w in columns]

    def rgs(w):
        labels = {}
        return tuple(labels.setdefault(t, len(labels)) for t in w)

    transforms = []
    for p in permutations(range(3)):
        for sw in (0, 1):
            order = tuple(x + 3*sw for x in p) + tuple(x + 3*(1-sw) for x in p)
            transforms.append([columns.index(rgs(w[i] for i in order))
                               for w in columns])
    shapes = []
    total = 0
    for ids in combinations_with_replacement(range(len(columns)), 5):
        if reduce(or_, (masks[i] for i in ids), 0) != target:
            continue
        if reduce(and_, (masks[i] for i in ids), target):
            continue
        total += 1
        if min(tuple(sorted(t[i] for i in ids)) for t in transforms) != ids:
            continue
        X = tuple(tuple(columns[i][r] for i in ids) for r in range(6))
        assert len(set(X)) == 6
        assert all(adj(X[i], X[j]) == ((i, j) in edges) for i, j in pp)
        shapes.append((ids, X))
    assert total == 5062 and len(shapes) == 574
    return shapes


def wildcard(X):
    """Necessary constraints on the image of A in used labels + one dummy."""
    q = tuple(max(x[i] for x in X)+1 for i in range(5))
    C = [a for a in product(*(range(z+1) for z in q)) if eligible(a, X)]
    pos = {a: j for j, a in enumerate(C)}
    full = (1 << len(C))-1
    S = [[0]*(z+1) for z in q]
    for j, a in enumerate(C):
        for i, t in enumerate(a):
            S[i][t] |= 1 << j

    def neighbor(y):
        m = full
        for i, t in enumerate(y):
            m &= ~S[i][t]
        return m

    E = [neighbor(a) for a in C]
    pairs = [(x, z) for x, z in combinations(X, 2) if not adj(x, z)]
    clauses = []
    for y in product(*(range(z) for z in q)):
        if y in X or not critical(y, pairs):
            continue
        m = neighbor(y)
        if y in pos:
            m |= 1 << pos[y]
        if not m:
            return 'empty', 0
        clauses.append(m)
    result, calls = solve(minimize(clauses), E)
    return ('unsat' if result is None else 'sat'), calls


# Independent rank-saturation replay, over the prime field F_101.
P = 101


@lru_cache(maxsize=100000)
def tensor(a):
    r = [1]
    for x in a:
        r = [*r, *(x*y % P for y in r)]
    return tuple(r)


def remainder(v, basis):
    v = list(v)
    for i, u in basis:
        x = v[i]
        if x:
            for j in range(i, len(v)):
                v[j] = (v[j]-x*u[j]) % P
    return v


def insert(a, basis):
    v = remainder(tensor(a), basis)
    i = next((i for i, x in enumerate(v) if x), None)
    assert i is not None
    z = pow(v[i], -1, P)
    u = tuple(x*z % P for x in v)
    return tuple(sorted(basis+((i, u),)))


def adaptive(X, rank=False):
    """Branch on a deleted vertex of a known independent triple.

    One next unused label per coordinate represents every as-yet unseen
    actual label. Grow the known subgrid after every branch. The equality-only
    version has no numerical depth cap; it proves rejection by actually
    traversing a finite tree/DAG. Rank version independently saturates the span.
    """
    Xset = set(X)
    q0 = tuple(max(x[i] for x in X)+1 for i in range(5))
    pairs = [(x, z) for x, z in combinations(X, 2) if not adj(x, z)]
    patterns = [a for a in product(*(range(z+1) for z in q0)) if eligible(a, X)]
    nodes = 0
    depth = 0
    hist = Counter()
    memo = set()

    def candidate_grid(q):
        for pat in patterns:
            yield from product(*(range(z, t+1) if x == z else (x,)
                                 for x, z, t in zip(pat, q0, q)))

    def rec(A, q, B):
        nonlocal nodes, depth
        nodes += 1
        depth = max(depth, len(A))
        hist[len(A)] += 1
        key = tuple(sorted(A))
        if key in memo:
            return False
        assert not rank or max(q) < P

        def new(a):
            return any(remainder(tensor(a), B)) if rank else a not in A

        C = [a for a in candidate_grid(q)
             if all(not adj(a, b) for b in A) and new(a)]
        full = (1 << len(C))-1
        pos = {a: i for i, a in enumerate(C)}
        S = [[0]*(z+1) for z in q]
        for j, a in enumerate(C):
            for i, t in enumerate(a):
                S[i][t] |= 1 << j

        def clause(y):
            m = full
            for i, t in enumerate(y):
                m &= ~S[i][t]
            if y in pos:
                m |= 1 << pos[y]
            return m

        H = []
        m = None
        for y in product(*(range(z) for z in q)):
            if y in Xset or any(adj(a, y) for a in A) or not new(y):
                continue
            H.append(y)
            if not critical(y, pairs):
                continue
            z = clause(y)
            if not z:
                memo.add(key)
                return False
            if m is None or z.bit_count() < m.bit_count():
                m = z
        if m is None:
            # If no vertex extends a pair of X, search any independent triple.
            for a, b, c in combinations(list(X)+H, 3):
                if adj(a, b) or adj(a, c) or adj(b, c):
                    continue
                z = clause(a) | clause(b) | clause(c)
                if not z:
                    memo.add(key)
                    return False
                if m is None or z.bit_count() < m.bit_count():
                    m = z
        if m is None:
            print('COUNTEREXAMPLE candidate', A, q, H, flush=True)
            return True
        for j in bits(m):
            a = C[j]
            BB = insert(a, B) if rank else ()
            qq = tuple(max(z, x+1) for z, x in zip(q, a))
            if rec(A+(a,), qq, BB):
                return True
        memo.add(key)
        return False

    assert not rec((), q0, ())
    return nodes, depth, dict(sorted(hist.items()))


def main():
    t = time.monotonic()
    counts = Counter()
    bad = []
    maxcalls = 0
    for ids, X in prism_shapes():
        kind, calls = wildcard(X)
        counts[kind] += 1
        maxcalls = max(maxcalls, calls)
        if kind == 'sat':
            bad.append((ids, X))
    assert counts == {'empty': 45, 'unsat': 528, 'sat': 1}
    assert len(bad) == 1 and bad[0][0] == (1, 1, 1, 5, 5)
    X = bad[0][1]
    print('wildcard', dict(counts), 'max calls', maxcalls, flush=True)
    for rank in (False, True):
        nodes, depth, hist = adaptive(X, rank)
        assert (nodes, depth) == ((8351, 11) if rank else (9471, 21))
        print('adaptive rank', rank, 'nodes', nodes, 'depth', depth,
              'histogram', hist, flush=True)
    print('PASS all arbitrary-alphabet three-pair prism configurations;',
          'seconds', round(time.monotonic()-t, 3), flush=True)


if __name__ == '__main__':
    main()
