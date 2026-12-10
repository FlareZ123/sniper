#!/usr/bin/env python3
"""Exhaustive labeled-partite finite replay for Agent41's switch count.
No sampling, no numerical estimates. Enumerates all listed linear regular
k=3 hypergraphs by their first-part neighborhoods. For every matching and
ordered distinct switch tuple, checks the inverse and the count identity.
"""
from collections import Counter
from itertools import combinations, product


def linear(edges):
    k = len(edges[0]) if edges else 3
    return all(len({(e[a], e[b]) for e in edges}) == len(edges)
               for a, b in combinations(range(k), 2))


def graphs(n, d):
    rows = [r for r in combinations(product(range(n), repeat=2), d)
            if len({x for x, _ in r}) == d and len({y for _, y in r}) == d]
    def visit(a, c1, c2, used, edges):
        if a == n:
            assert all(x == d for x in c1 + c2)
            yield tuple(edges)
            return
        for row in rows:
            if any((x, y) in used or c1[x] == d or c2[y] == d for x, y in row):
                continue
            for x, y in row:
                c1[x] += 1
                c2[y] += 1
            yield from visit(a+1, c1, c2, used | set(row),
                             edges + [(a, x, y) for x, y in row])
            for x, y in row:
                c1[x] -= 1
                c2[y] -= 1
    yield from visit(0, [0]*n, [0]*n, set(), [])


def switch(edges, a, b, c):
    f = [list(e) for e in edges]
    f[a][1], f[b][1] = f[b][1], f[a][1]
    f[a][2], f[c][2] = f[c][2], f[a][2]
    return tuple(map(tuple, f))


def run(n, d):
    all_h = set(graphs(n, d))
    A, F, B = Counter(), Counter(), Counter()
    slots = set(range(n*d))
    inverse_checks = 0
    for h in sorted(all_h):
        assert linear(h)
        for m in range(n+1):
            for M in combinations(range(n*d), m):
                if any(len({h[e][i] for e in M}) != m for i in range(3)):
                    continue
                A[m] += 1
                unmarked = slots - set(M)
                free = [set(range(n)) - {h[e][i] for e in M} for i in range(3)]
                options = [[e for e in unmarked if h[e][i] in free[i]] for i in range(3)]
                assert all(len(s) == (n-m)*d for s in options)
                for a,b,c in product(*options):
                    if len({a,b,c}) < 3:
                        continue
                    f = switch(h,a,b,c)
                    if not linear(f):
                        continue
                    assert tuple(sorted(f)) in all_h
                    assert switch(f,a,b,c) == h
                    assert all(f[e] == h[e] for e in M)
                    assert all(f[a][i] in free[i] for i in range(3))
                    F[m] += 1
                    inverse_checks += 1
                for a in M:
                    for b,c in product(unmarked, repeat=2):
                        if b == c:
                            continue
                        f = switch(h,a,b,c)
                        if not linear(f):
                            continue
                        assert tuple(sorted(f)) in all_h
                        assert switch(f,a,b,c) == h
                        M0 = tuple(e for e in M if e != a)
                        assert all(f[e] == h[e] for e in M0)
                        assert all(f[(a,b,c)[i]][i] not in {f[e][i] for e in M0}
                                   for i in range(3))
                        B[m] += 1
                        inverse_checks += 1
    assert all(F[m] == B[m+1] for m in range(n))
    print(f'N={n}, d={d}: graphs={len(all_h)}, A={[A[m] for m in range(n+1)]}, '
          f'valid transitions={[F[m] for m in range(n)]}, inverse checks={inverse_checks}')


if __name__ == '__main__':
    run(2, 1)
    run(3, 1)
    run(3, 2)
