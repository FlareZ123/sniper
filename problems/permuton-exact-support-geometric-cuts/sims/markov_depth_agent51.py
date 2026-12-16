"""Exact diagnostics for diagonal/graph capacities. Python 3, stdlib only.

The finite linear programs below are independent vertex enumerations; they
validate the SCC stationary-mass formula, not the continuum proof.
"""
from fractions import Fraction as F
from itertools import product
import random


def solve_unique(rows, n):
    a = [[F(v) for v in row] for row in rows]
    r = 0
    piv = []
    for c in range(n):
        p = next((p for p in range(r, len(a)) if a[p][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        v = a[r][c]
        a[r] = [x / v for x in a[r]]
        for k in range(len(a)):
            if k != r and a[k][c]:
                v = a[k][c]
                a[k] = [x - v * y for x, y in zip(a[k], a[r])]
        piv.append(c)
        r += 1
    if any(not any(row[:n]) and row[n] for row in a):
        return None
    if r != n:
        return None
    return tuple(a[k][n] for k in range(n))


def markov_rows(lengths, endpoint_ids):
    n = len(lengths)
    p = []
    for i in range(n):
        a, b = sorted(endpoint_ids[i:i+2])
        span = sum(lengths[a:b], F(0))
        p.append(tuple(lengths[j] / span if a <= j < b else F(0)
                       for j in range(n)))
    return p


def stationary_rows(p):
    n = len(p)
    return [[p[i][j] - (i == j) for i in range(n)] + [F(0)]
            for j in range(n)]


def scc_formula(lengths, p):
    n = len(p)
    reach = [set([i]) | {j for j in range(n) if p[i][j]} for i in range(n)]
    for k in range(n):
        for i in range(n):
            if k in reach[i]:
                reach[i] |= reach[k]
    ans = [F(0)] * n
    unseen = set(range(n))
    while unseen:
        i = min(unseen)
        c = sorted(j for j in reach[i] if i in reach[j])
        unseen.difference_update(c)
        if any(sum(p[j][k] for k in c) != 1 for j in c):
            continue
        q = [[p[i][j] for j in c] for i in c]
        pi = solve_unique(stationary_rows(q) + [[F(1)] * len(c) + [F(1)]], len(c))
        assert pi is not None and all(x > 0 for x in pi)
        scale = min(lengths[j] / x for j, x in zip(c, pi))
        for j, x in zip(c, pi):
            ans[j] = scale * x
    return tuple(ans)


def direct_vertices(lengths, p):
    n = len(p)
    eq = stationary_rows(p)
    out = set()
    for labels in product(range(3), repeat=n):  # free / zero / upper
        rows = eq[:]
        for i, label in enumerate(labels):
            if label:
                rows.append([F(j == i) for j in range(n)] +
                            [lengths[i] if label == 2 else F(0)])
        x = solve_unique(rows, n)
        if x is not None and all(0 <= v <= c for v, c in zip(x, lengths)):
            out.add(x)
    assert out
    return out


def check_map(lengths, endpoints):
    p = markov_rows(lengths, endpoints)
    got = scc_formula(lengths, p)
    vertices = direct_vertices(lengths, p)
    assert got in vertices
    assert all(all(x <= y for x, y in zip(v, got)) for v in vertices)
    assert sum(got) == max(map(sum, vertices))
    return len(vertices)


def depth_cost(a, w):
    return sum(wj * max(0, 1 + b - c)
               for wj, c, b in zip(w, a, a[1:]))


def run():
    maps = vertices = 0
    for n in range(1, 4):
        lengths = [F(1, n)] * n
        for endpoints in product(range(n+1), repeat=n+1):
            vertices += check_map(lengths, endpoints)
            maps += 1
    rng = random.Random(20261208)
    for _ in range(160):
        n = rng.randrange(2, 6)
        raw = [rng.randrange(1, 10) for _ in range(n)]
        lengths = [F(x, sum(raw)) for x in raw]
        endpoints = [rng.randrange(n+1) for _ in range(n+1)]
        vertices += check_map(lengths, endpoints)
        maps += 1
    cases = assignments = 0
    for m in range(1, 7):
        for L in range(4):
            for q in (F(1, 3), F(1, 2), F(2, 3), F(9, 10)):
                w = [q ** j for j in range(1, m+1)]
                greedy = tuple(max(L-j, 0) for j in range(m+1))
                expect = sum(w[L:])
                assert depth_cost(greedy, w) == expect
                for a in product(range(L+1), repeat=m+1):
                    assert depth_cost(a, w) >= expect
                    assignments += 1
                cases += 1
    print(f'PASS: {maps} Markov maps; {vertices} exact feasible vertices; '
          f'{cases} weighted depth cases; {assignments} potential sequences.')

if __name__ == '__main__':
    run()
