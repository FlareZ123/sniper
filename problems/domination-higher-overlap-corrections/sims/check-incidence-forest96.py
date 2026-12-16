#!/usr/bin/env python3
"""Exact incidence-forest/cut oracle; tests against literal subset enumeration.

No third-party packages. Polynomial coefficients are Python integers.
The greedy feedback cut is a sufficient certificate, not an optimal cut solver.
"""
from fractions import Fraction
from itertools import combinations
from math import comb
from random import Random


def add(a, b, d):
    out = [0] * min(d + 1, max(len(a), len(b)))
    for i, x in enumerate(a[:len(out)]):
        out[i] += x
    for i, x in enumerate(b[:len(out)]):
        out[i] += x
    return out


def mul(a, b, d):
    out = [0] * min(d + 1, len(a) + len(b) - 1)
    for i, x in enumerate(a[:len(out)]):
        if x:
            for j, y in enumerate(b[:len(out) - i]):
                out[i + j] += x * y
    return out


def coeff(p, d):
    return p[d] if 0 <= d < len(p) else 0


def cycle_var(variables, edges):
    """Return a variable on a cycle of the residual incidence graph, or None."""
    parent = {('v', v): ('v', v) for v in variables}

    def root(x):
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for i, edge in enumerate(edges):
        c = ('e', i)
        parent[c] = c
        for v in sorted(edge & variables):
            a, b = root(('v', v)), root(c)
            if a == b:
                return v
            parent[a] = b
    return None


def feedback_cut(variables, edges, budget):
    shared = {v for v in variables if sum(v in e for e in edges) >= 2}
    if len(shared) <= budget:
        return sorted(shared)
    cut = []
    while True:
        v = cycle_var(variables - set(cut), edges)
        if v is None:
            return cut
        if len(cut) == budget:
            return None
        cut.append(v)


def forest_poly(variables, edges, degree):
    """Count subsets containing no full edge, assuming acyclic incidence."""
    if any(not e for e in edges):
        return [0]
    adj = {('v', v): [] for v in variables}
    for i, edge in enumerate(edges):
        c = ('e', i)
        adj[c] = []
        for v in sorted(edge):
            x = ('v', v)
            adj[c].append(x)
            adj[x].append(c)
    parent, out = {}, [1]
    for v in sorted(variables):
        root = ('v', v)
        if root in parent:
            continue
        parent[root] = None
        order = [root]
        for node in order:
            for child in adj[node]:
                if child == parent[node]:
                    continue
                if child in parent:
                    raise ValueError('cyclic incidence graph')
                parent[child] = node
                order.append(child)
        messages = {}
        for node in reversed(order):
            if node[0] == 'v':
                a, b = [1], [0, 1][:degree + 1]
                for child in adj[node]:
                    if parent.get(child) == node:
                        t, q = messages.pop(child)
                        a, b = mul(a, t, degree), mul(b, q, degree)
                messages[node] = a, b
            else:
                t, q = [1], [0]
                for child in adj[node]:
                    if parent.get(child) == node:
                        a, b = messages.pop(child)
                        t, q = mul(add(a, b, degree), t, degree), add(mul(a, t, degree), mul(b, q, degree), degree)
                messages[node] = t, q
        a, b = messages[root]
        out = mul(out, add(a, b, degree), degree)
    return out


def union_count(n, edges, t, budget=None):
    """Return exact union cardinality or None if no certified small cut."""
    if budget is None:
        budget = n.bit_length()  # floor(log2(n))+1 for n>=1
    edges = [frozenset(e) for e in edges if len(e) <= t]
    if not edges:
        return 0
    core = frozenset.intersection(*edges)
    d = t - len(core)
    variables = set(range(n)) - core
    residual = [e - core for e in edges]
    total = comb(len(variables), d)
    if any(not e for e in residual):
        return total
    cut = feedback_cut(variables, residual, budget)
    if cut is None:
        return None
    remaining = variables - set(cut)
    avoided = 0
    for mask in range(1 << len(cut)):
        selected = {v for i, v in enumerate(cut) if mask >> i & 1}
        u = d - len(selected)
        if not 0 <= u <= len(remaining):
            continue
        inactive = set(cut) - selected
        active = [e - selected for e in residual if not e & inactive]
        avoided += coeff(forest_poly(remaining, active, u), u)
    assert 0 <= avoided <= total
    return total - avoided


def literal(n, edges, t):
    return sum(any(e <= set(omitted) for e in edges) for omitted in combinations(range(n), t))


def windmills(h):
    """Closed neighborhoods of K_s joined to M disjoint D-triangle windmills."""
    M = D = 2 ** h
    s = 2 * h + 2
    n = s + M * (1 + 2 * D)
    core = set(range(s))
    edges = []
    for i in range(M):
        u = s + i * (1 + 2 * D)
        for j in range(D):
            edges.append(frozenset(core | {u, u + 2 * j + 1, u + 2 * j + 2}))
    return n, s, edges


def probability(n, t, j):
    p = Fraction(1)
    for i in range(j):
        p *= Fraction(t - i, n - i)
    return p


def check():
    checks, forest_checks = 0, 0
    for n in range(4):
        subsets = [frozenset(i for i in range(n) if mask >> i & 1) for mask in range(1 << n)]
        for mask in range(1 << len(subsets)):
            edges = [s for i, s in enumerate(subsets) if mask >> i & 1]
            for t in range(n + 1):
                expect = literal(n, edges, t)
                assert union_count(n, edges, t, n) == expect
                checks += 1
    rng = Random(960031)
    for _ in range(800):
        n = rng.randrange(1, 11)
        edges = [frozenset(v for v in range(n) if rng.random() < 0.35) for _ in range(rng.randrange(1, 13))]
        for t in range(n + 1):
            expect = literal(n, edges, t)
            for budget in (0, n.bit_length(), n):
                value = union_count(n, edges, t, budget)
                if value is not None:
                    assert value == expect
                    checks += 1
                    forest_checks += (budget == 0)
    for _ in range(600):
        n = rng.randrange(1, 11)
        edges, unused, used = [], list(range(n)), []
        rng.shuffle(unused)
        while unused:
            root = rng.choice(used) if used and rng.random() < 0.8 else unused.pop()
            fresh = [unused.pop() for _ in range(min(len(unused), rng.randrange(1, 4)))]
            edges.append(frozenset([root] + fresh))
            used += [v for v in [root] + fresh if v not in used]
        for t in range(n + 1):
            assert union_count(n, edges, t, 0) == literal(n, edges, t)
            checks += 1
            forest_checks += 1
    for h in (2, 3, 4):
        n, s, edges = windmills(h)
        t, M, D = n // 2, 2 ** h, 2 ** h
        degree = t - s
        component = add([comb(2 * D, i) for i in range(2 * D + 1)],
                        [0] + [comb(D, i) * 2 ** i for i in range(D + 1)], degree)
        p = [1]
        for _ in range(M):
            p = mul(p, component, degree)
        assert union_count(n, edges, t, 0) == comb(n - s, degree) - coeff(p, degree)
        checks += 1
        forest_checks += 1
    print('Exact oracle checks:', checks, 'including zero-cut:', forest_checks)
    for h in (4, 8, 12, 16, 20):
        M = D = 2 ** h
        s = 2 * h + 2
        n = s + M + 2 * M * D
        t = n // 2
        B = n.bit_length()
        groups = (M * D + M + B * (D - 1) - 1) // (M + B * (D - 1))
        lower = groups * (probability(n, t, s + 3) - probability(n, t, s + 5))
        threshold = Fraction(2, n + 2)
        assert probability(n, t, s) <= threshold
        if h >= 12:
            assert lower > threshold
        print('h=', h, 'group lower=', groups, 'old lower / threshold=', float(lower / threshold))
    for h in (3, 5, 8, 12, 16, 20):
        D = 2 ** h
        M = 4 * h * D
        N = M * (1 + 2 * D)
        s = 2 * ((N.bit_length() + 1) // 2) + 2
        n = N + s
        B = n.bit_length()
        assert B <= 4 * h and M >= B * D and n % 2 == 0
        t = n // 2
        threshold = Fraction(2, n + 2)
        lower = D * (probability(n, t, s + 3) - probability(n, t, s + 5))
        assert probability(n, t, s) <= threshold
        if h >= 12:
            assert lower > threshold
        print('optimized h=', h, 'old lower / threshold=', float(lower / threshold))


if __name__ == '__main__':
    check()
