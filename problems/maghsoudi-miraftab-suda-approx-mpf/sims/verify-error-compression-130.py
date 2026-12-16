#!/usr/bin/env python3
"""Integer-entry checks; no external dependencies. Analytic lower bounds are in the note."""
from itertools import combinations
from random import Random


def rows(n, edges):
    a = [0] * n
    for u, v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def discrepancies(n, target, first, second):
    a, b, c = (rows(n, edges) for edges in (target, first, second))
    return {(i, j) for i in range(n) for j in range(n)
            if (b[i] & c[j]).bit_count() != ((a[i] >> j) & 1)}


def star(m):
    n = m + 1
    target = [(0, x) for x in range(1, n)]
    if m == 1:
        return len(discrepancies(n, target, [], []))
    one = discrepancies(n, target, [(0, 1), (0, 2)], [(1, x) for x in range(2, n)])
    two = discrepancies(n, target, [(0, 1)] + [(2, x) for x in range(3, n)],
                        [(0, 2)] + [(1, x) for x in range(3, n)])
    assert len(one) == m
    assert len(two) == (5 if m == 2 else 6)
    return min(len(one), len(two))


def blowup(sizes, template):
    groups = []
    n = 0
    for s in sizes:
        assert s >= 2
        groups.append(list(range(n, n+s)))
        n += s
    target = [(x, y) for i, j in template for x in groups[i] for y in groups[j]]
    core = {x for p in groups for x in p[:2]}
    first = [(x, y) for x, y in target if x in core or y in core]
    second = [(p[0], x) for p in groups for x in p[1:]]
    expected = {(x, groups[j][0]) for i, j in template + [(j, i) for i, j in template]
                if sizes[j] > 2 for x in groups[i][:2]}
    assert discrepancies(n, target, first, second) == expected
    assert len(expected) <= 4 * len(template)


def cover(k, n, edges):
    assert n >= 3*k
    target = rows(n, edges)
    assert all(min(x, y) < k for x, y in edges)
    first = [(c, k+c) for c in range(k)]
    second = [(c, 2*k+c) for c in range(k)]
    for c in range(k):
        for x in range(3*k, n):
            if (target[c] >> x) & 1:
                first.append((2*k+c, x))
                second.append((k+c, x))
    bad = discrepancies(n, edges, first, second)
    assert all(max(i, j) < 3*k for i, j in bad)
    e0 = sum(max(x, y) < k for x, y in edges)
    e1 = sum(k <= max(x, y) < 3*k for x, y in edges)
    q = sum(bool((target[c] & target[d]) >> (3*k)) for c in range(k) for d in range(k))
    assert len(bad) == 2*e0 + 2*e1 + k + q <= 6*k*k


def single_error(n):
    if n >= 3:
        assert discrepancies(n, [(0, 1)], [(0, 2)], [(2, 1)]) == {(1, 0)}


def exhaustive(n):
    edges = list(combinations(range(n), 2))
    graphs = [rows(n, [e for j, e in enumerate(edges) if (s >> j) & 1])
              for s in range(1 << len(edges))]
    a = rows(n, [(0, x) for x in range(1, n)])
    best_star = n*n
    factorizable = set()
    all_products = 0
    for b in graphs:
        for c in graphs:
            all_products += 1
            p = [[(b[i] & c[j]).bit_count() for j in range(n)] for i in range(n)]
            if all(p[i][i] == 0 for i in range(n)) and all(
                p[i][j] == p[j][i] and p[i][j] <= 1 for i, j in edges):
                count = sum(p[i][j] for i, j in edges)
                assert count % 2 == 0
                factorizable.add(tuple(tuple(r) for r in p))
            best_star = min(best_star, sum(p[i][j] != ((a[i] >> j) & 1)
                                           for i in range(n) for j in range(n)))
    expect = 2 if n == 2 else min(n-1, 6)
    assert best_star == expect, (n, best_star, expect)
    return all_products, len(factorizable), best_star


def main():
    for m in range(1, 61):
        assert star(m) == (2 if m == 1 else min(m, 6))
    for n in range(3, 21):
        single_error(n)
    rng = Random(130)
    templates = 0
    for r in range(1, 5):
        pairs = list(combinations(range(r), 2))
        for mask in range(1 << len(pairs)):
            template = [e for i, e in enumerate(pairs) if (mask >> i) & 1]
            for _ in range(8):
                blowup([rng.randint(2, 6) for _ in range(r)], template)
                templates += 1
    for k in range(1, 9):
        for _ in range(50):
            n = 3*k + rng.randint(0, 30)
            edges = [(x, y) for x in range(k) for y in range(x+1, n) if rng.random() < 0.4]
            cover(k, n, edges)
    print('60 star constructions, 18 single-error examples,', templates, 'blow-ups, 400 vertex-cover constructions: PASS')
    for n in range(2, 5):
        print('exhaustive n=%d: pairs=%d exact-products=%d star-distance=%d' % (n, *exhaustive(n)))


if __name__ == '__main__':
    main()
