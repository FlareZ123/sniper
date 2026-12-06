#!/usr/bin/env python3
"""Exact diagnostics for robust multiplicity: no dependencies beyond Python 3."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import gcd


def partitions(n, minimum):
    if n == 0:
        yield ()
    for a in range(minimum, n + 1):
        for p in partitions(n - a, a):
            yield (a,) + p


def patterns(m, delta):
    pp = list(partitions(m, delta))
    for j, p in enumerate(pp):
        for q in pp[j:]:
            c = p + tuple(-x for x in q)
            if len(c) >= 3 and gcd(*c) == 1:
                yield c


def isolated(c, r, delta):
    """All offset values divisible by r, isolated by at least delta."""
    m = sum(x for x in c if x > 0)
    W = m * (r - 1)
    # S(c,r)+W = sum abs(c_i)*e_i, 0 <= e_i < r.
    b = 1
    for a in map(abs, c):
        b = sum_bits(b << (a * e) for e in range(r))
    for s in range(-W + W % r, W + 1, r):
        # -W + W % r is the smallest multiple of r >= -W.
        t = s + W
        lo = max(0, t - delta + 1)
        hi = min(2 * W, t + delta - 1)
        if ((b >> lo) & ((1 << (hi - lo + 1)) - 1)) == 1 << (t - lo):
            yield s


def sum_bits(values):
    out = 0
    for v in values:
        out |= v
    return out


def criterion(h, r, delta, g):
    for m in range(1, h + 1):
        if h // m + 1 > g:
            continue
        for c in patterns(m, delta):
            for s in isolated(c, r, delta):
                yield c, s


def egcd(a, b):
    if b == 0:
        return abs(a), (1 if a > 0 else -1), 0
    g, u, v = egcd(b, a % b)
    return g, v, u - (a // b) * v


def construct(c, s, h, r, delta):
    """Explicit integer witness from the coefficient criterion."""
    coeff = []
    d0 = 0
    for a in c:
        d0, u, v = egcd(d0, a)
        coeff = [u * q for q in coeff] + [v]
    assert d0 == 1
    z = [q * (-s // r) for q in coeff]
    assert sum(a * b for a, b in zip(c, z)) == -s // r
    m = sum(x for x in c if x > 0)
    T = 2 * h * m + 2
    powers = [T ** j for j in range(len(c) - 1)]
    d = [c[-1] * t for t in powers] + [-sum(a * t for a, t in zip(c, powers))]
    M = 1 + h * (max(z) - min(z)) + (delta + h * (r - 1) + r - 1) // r
    I = [a + M * b for a, b in zip(z, d)]
    I = [x - min(I) for x in I]
    assert len(set(I)) == len(I)
    assert sum(a * b for a, b in zip(c, I)) == -s // r
    return I


def literal(I, h, r, delta, g):
    """All offsets, all unordered h-representations: weak, strict, max reps."""
    strict, weak, mx = True, True, 0
    tuples = list(combinations_with_replacement(range(len(I)), h))
    for e in product(range(r), repeat=len(I)):
        X = [r * x + y for x, y in zip(I, e)]
        a = Counter(sum(X[j] for j in t) for t in tuples)
        m = max(a.values(), default=0)
        mx = max(mx, m)
        u = sorted(a)
        sep = all(y - x >= delta for x, y in zip(u, u[1:]))
        strict &= sep and m <= 1
        weak &= sep and m <= g
    return weak, strict, mx


def graph_edges(I, s):
    return [(i, j) for i in I for j in I if i <= j and i + j in (s, s + 1)]


def matching(I, edges):
    """Independent exact subset DP, including loops."""
    idx = {x: j for j, x in enumerate(I)}
    masks = tuple((1 << idx[x]) | (1 << idx[y]) for x, y in edges)
    @lru_cache(None)
    def go(t, used):
        if t == len(masks):
            return 0
        ans = go(t + 1, used)
        if not (used & masks[t]):
            ans = max(ans, 1 + go(t + 1, used | masks[t]))
        return ans
    return go(0, 0)


def path_matching(I, edges):
    adj = {i: set() for i in I}
    loops = set()
    for i, j in edges:
        if i == j:
            loops.add(i)
        else:
            adj[i].add(j)
            adj[j].add(i)
    assert len(loops) <= 1
    left = set(I)
    ans = 0
    while left:
        x = left.pop()
        component = {x}
        todo = [x]
        while todo:
            y = todo.pop()
            for z in adj[y] - component:
                component.add(z)
                left.remove(z)
                todo.append(z)
        assert sum(len(adj[z]) for z in component) == 2 * (len(component) - 1)
        assert all(len(adj[z]) <= 2 for z in component)
        assert all(len(adj[z]) <= 1 for z in component & loops)
        ans += (len(component) + bool(component & loops)) // 2
    return ans


def max_pair_matching(I):
    sums = {i + j for i in I for j in I if i <= j}
    windows = sums | {s - 1 for s in sums}
    return max((path_matching(I, graph_edges(I, s)) for s in windows), default=0)


def is_sidon(A):
    a = [i + j for i, j in combinations_with_replacement(A, 2)]
    return len(a) == len(set(a))


def run():
    thresholds = 0
    for delta in range(2, 31):
        for m in range(1, 2 * delta + 1):
            assert not list(patterns(m, delta))
        h = 2 * delta + 1
        for r in range(2, 101):
            yes = bool(list(criterion(h, r, delta, 2)))
            assert yes == (r == 2 or h % r == 0), (h, r, delta)
            thresholds += 1
    constructions = 0
    for delta in range(2, 5):
        for h in range(2 * delta + 1, min(10, 2 * delta + 4) + 1):
            for r in range(2, 6):
                for g in (2, 3):
                    witnesses = list(criterion(h, r, delta, g))
                    if not witnesses:
                        continue
                    for c, s in witnesses[:3]:
                        if len(c) > 4:
                            continue
                        I = construct(c, s, h, r, delta)
                        m = sum(x for x in c if x > 0)
                        assert literal(I, h, r, delta, g) == (True, False, h // m + 1)
                        constructions += 1
    # Small explicit certificates, with three selected blocks.
    assert literal([0, 12, 20], 5, 2, 2, 2) == (True, False, 2)
    assert literal([0, 62, 102], 5, 5, 2, 2) == (True, False, 2)
    graph_checks = 0
    selectors = 0
    for k in range(1, 7):
        for I in combinations(range(8), k):
            mm = 0
            for s in range(-1, 15):
                E = graph_edges(I, s)
                a = matching(I, E)
                assert a == path_matching(I, E)
                mm = max(mm, a)
                graph_checks += 1
            for r in (2, 3):
                assert literal(I, 2, r, 1, mm)[2] == mm
                selectors += 1
    clusters = 0
    for k in range(1, 5):
        for A in combinations(range(12), k):
            if not is_sidon(A):
                continue
            for g in range(1, 9):
                I = sorted((g + 1) * a + j for a in A for j in range(g))
                assert max_pair_matching(I) <= g, (A, g)
                clusters += 1
    for g in range(1, 15):
        A = [0, 1, 5, 7]
        assert is_sidon(A)
        I = sorted(g * a + j for a in A for j in range(g))
        assert max_pair_matching(I) >= g + 1
    print('PASS', dict(critical_parameter_pairs=thresholds, constructed_exhaustive=constructions,
                       matching_dp_comparisons=graph_checks, literal_selectors=selectors,
                       cluster_templates=clusters, sharp_spacing_examples=14))


if __name__ == '__main__':
    run()
