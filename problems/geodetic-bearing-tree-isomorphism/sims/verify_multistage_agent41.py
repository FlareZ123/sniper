#!/usr/bin/env python3
"""Exact arithmetic and literal graph corroboration for the multistage fiber theorem."""
from collections import Counter, deque
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import comb


def partitions(n, lo=1):
    if n == 0:
        yield ()
    for k in range(lo, n + 1):
        for p in partitions(n - k, k):
            yield (k,) + p


def euler_coeffs(b, T):
    B = [0] + [comb(b + d - 1, d) for d in range(1, T + 1)]
    a = [0] * (T + 1)
    for d in range(1, T + 1):
        for i in range(d, T + 1, d):
            a[i] += d * B[d]
    f = [1] + [0] * T
    for t in range(1, T + 1):
        z = sum(a[i] * f[t - i] for i in range(1, t + 1))
        assert z % t == 0
        f[t] = z // t
    return f


def direct_count(b, t):
    ans = 0
    for p in partitions(t):
        v = 1
        for k, m in Counter(p).items():
            v *= comb(comb(b + k - 1, k) + m - 1, m)
        ans += v
    return ans


def determinant(M):
    a = [list(map(Q, row)) for row in M]
    d = Q(1)
    for i in range(len(a)):
        p = next((p for p in range(i, len(a)) if a[p][i]), None)
        if p is None:
            return Q(0)
        if p != i:
            a[i], a[p] = a[p], a[i]
            d = -d
        q = a[i][i]
        d *= q
        for k in range(i + 1, len(a)):
            r = a[k][i] / q
            for j in range(i + 1, len(a)):
                a[k][j] -= r * a[i][j]
            a[k][i] = 0
    return d


def covariance(V):
    d, n = len(V[0]), len(V)
    mu = [Q(sum(v[i] for v in V), n) for i in range(d)]
    return [[Q(sum(v[i] * v[j] for v in V), n) - mu[i] * mu[j]
             for j in range(d)] for i in range(d)]


def arithmetic():
    states = [(1, 1), (2, 3), (3, 4), (4, 6), (5, 5), (7, 6), (9, 8)]
    checks = 0
    for b, N in states:
        f = euler_coeffs(b, 199)
        for t in range(1, 10):
            assert f[t] == direct_count(b, t)
        assert b * b < 2 ** N  # unfinished small state is below sqrt(2)
        for t in range(1, 200):
            c = b * f[t]
            if c < 10 or (b, N, t) == (1, 1, 6):
                continue
            assert c ** 3 < (c - 1) * 2 ** (N * (t + 1)), (b, N, t)
            checks += 1
        if b > 1:
            q = Q(2*b+1, 2); x = 1/q
            assert q*q < 2**N and Q(20*b,19) < q
            assert b*x/(1-x)**(b+2) < 7
            assert all(f[j] <= q**j for j in range(8))
    K = Q(10, 9) + Q(100, 99) * (Q(10, 9) ** 11 - 1)
    assert Q(11, 10) * K < 4
    assert Q(5, 6) + Q(3, 20) + Q(2, 300) < 1
    assert 1452 == 11 ** 2 * 12 and 1452 ** 2 > 2 ** 21
    f = euler_coeffs(1, 199)
    assert f[8] == 22
    for t in range(1, 200):
        if t != 8:
            assert f[t] ** 9 < 22 ** (t + 1)
    assert 11 ** 3 < 22 * 4 ** 3  # e < 11/4 implies log(22) > 3
    V = [tuple(p.count(j) for j in range(2, 7)) for p in partitions(6)]
    D = determinant(covariance(V))
    assert len(V) == 11 and D == Q(316, 1771561)
    U = [tuple(a + b for a, b in zip(v, w))
         for v, w in combinations_with_replacement(V, 2)]
    M = [(i,) + h + ((0,) * 5 + u if i else u + (0,) * 5)
         for i, h, u in product((0, 1), V, U)]
    assert len(M) == 1452
    assert determinant(covariance(M)) == Q(1, 4) * Q(13, 12) ** 10 * D ** 3
    print('Arithmetic PASS:', checks, 'large-state transition inequalities, 63 direct partition counts; covariance exact')


def graph_and_vector(word):
    # (2,2) stages on C_m: module (bit, hub bit, sorted private bit pair).
    # Bit 0 means two singletons; bit 1 one two-vertex clique.
    m = len(word)
    adj = [set() for _ in range(m)]
    def edge(a, b):
        adj[a].add(b); adj[b].add(a)
    def add(h, bit):
        a = len(adj); adj.extend((set(), set()))
        edge(h, a); edge(h, a + 1)
        if bit:
            edge(a, a + 1)
        return a, a + 1
    for h in range(m):
        edge(h, (h + 1) % m)
    private = [add(h, w[0]) for h, w in enumerate(word)]
    vec = [0] * 4  # counts of parts of size 2 at stages 1 and 2
    for h, ((i, H, P), (a, b)) in enumerate(zip(word, private)):
        vec[0] += i
        vec[1] += H
        vec[2 + i] += sum(P)
        add(h, H); add(a, P[0]); add(b, P[1])
    return adj, tuple(vec)


def deck(adj):
    codes = []
    for r in range(len(adj)):
        d = [-1] * len(adj); d[r] = 0
        parent = [-1] * len(adj)
        q = deque([r]); order = []
        while q:
            u = q.popleft(); order.append(u)
            for v in adj[u]:
                if d[v] == -1:
                    d[v] = d[u] + 1; parent[v] = u; q.append(v)
                elif d[v] == d[u] + 1:
                    assert parent[v] == u, 'two shortest predecessors'
        assert len(order) == len(adj)
        children = [[] for _ in adj]
        for u in reversed(order):
            code = '(' + ''.join(sorted(children[u])) + ')'
            if u != r:
                children[parent[u]].append(code)
        codes.append(code)
    return tuple(sorted(codes))


def graph_check():
    mods = list(product((0, 1), (0, 1), list(combinations_with_replacement((0, 1), 2))))
    assert len(mods) == 12
    by_vec = {}; by_deck = {}; orbits = Counter()
    for word in product(mods, repeat=3):
        adj, v = graph_and_vector(word)
        D = deck(adj)
        assert by_vec.setdefault(v, D) == D
        assert by_deck.setdefault(D, v) == v
        orbit = min(tuple(w[i:] + w[:i]) for w in (word, word[::-1]) for i in range(3))
        if orbit == word:
            orbits[v] += 1
    assert sum(orbits.values()) == comb(14, 3)  # D_3=S_3
    print('Literal graph PASS: 1728 constructions,', len(by_vec), 'decks,', sum(orbits.values()), 'dihedral orbits, max fiber', max(orbits.values()))


if __name__ == '__main__':
    arithmetic()
    graph_check()
