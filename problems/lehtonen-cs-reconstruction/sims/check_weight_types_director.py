#!/usr/bin/env python3
"""Exhaustive exact diagnostic for the type-3/type-22 equality graph.

For each marked-variable placement and every relative singleton-slot order,
join the literal cs states forced equal by all assignments of the n-2
independent variables.  No numerical or probabilistic tests are used.
The theorem is analytic; this checks its smallest boundary instances and
one step below, without claiming the reconstruction threshold is sharp.
"""
from itertools import combinations, permutations, product
from collections import defaultdict
import argparse


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for rest in compositions(n - a, k - 1):
            yield (a,) + rest


def audit(k, n):
    m = n - 2
    states = [(c, s) for c in compositions(n, k)
              for s in permutations(i for i, a in enumerate(c) if a == 1)]
    ids = {x: i for i, x in enumerate(states)}
    fibers = defaultdict(list)
    for i, (c, _) in enumerate(states):
        fibers[tuple(j for j, a in enumerate(c) if a)].append(i)
    assignments = list(product(range(k), repeat=m))

    def data(x, doubles, triple=None):
        c = [0] * k
        for a in x:
            c[a] += 1
        if triple is not None:
            c[x[triple]] += 2
        else:
            for i in doubles:
                c[x[i]] += 1
        return tuple(c), frozenset(i for i, a in enumerate(x) if c[a] == 1)

    # Relabel independent variables so that p=0 and the type-3 weight-one
    # variables have order 1,...,m-1. The doubled variables cannot be
    # singletons on their own side, so their placements need not be enumerated.
    left = []
    for x in assignments:
        c, singles = data(x, (), triple=0)
        left.append(ids[c, tuple(x[i] for i in range(1, m) if i in singles)])

    tests = 0
    failures = []
    for q, t in combinations(range(m), 2):
        right = [data(x, (q, t)) for x in assignments]
        for order in permutations(i for i in range(m) if i not in (q, t)):
            parent = list(range(len(states)))

            def root(i):
                while parent[i] != i:
                    parent[i] = parent[parent[i]]
                    i = parent[i]
                return i

            for x, u, (c, singles) in zip(assignments, left, right):
                v = ids[c, tuple(x[i] for i in order if i in singles)]
                p, z = root(u), root(v)
                if p != z:
                    parent[p] = z
            bad = [support for support, vertices in fibers.items()
                   if len({root(i) for i in vertices}) != 1]
            if bad:
                failures.append((q, t, order, bad))
            tests += 1
    print(f"k={k} n={n}: states={len(states)} assignments={len(assignments)} "
          f"placements/orders={tests} disconnected={len(failures)}", flush=True)
    if failures:
        print(" first disconnected case:", failures[0], flush=True)
    if n >= 2*k:
        assert not failures, (k, n, failures[0])
    return tests


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--below', action='store_true')
    args = ap.parse_args()
    total = sum(audit(k, 2*k) for k in (2, 3, 4))
    if args.below:
        total += sum(audit(k, 2*k-1) for k in (3, 4))
    print('total placement/order tests:', total)
