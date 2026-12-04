#!/usr/bin/env python3
"""Exact graph-chain checks for generic independent-row Kaczmarz orthogonalization.
No external dependency for graph identities, orbit construction, or rational solving.
"""
from collections import Counter, deque
from fractions import Fraction as F
from itertools import combinations, permutations, product
import random


def edges(n):
    return list(combinations(range(n), 2))


def make_model(n):
    E = edges(n)
    bit = [[0] * n for _ in range(n)]
    for q, (i, j) in enumerate(E):
        bit[i][j] = bit[j][i] = 1 << q
    pairs = [(i, j) for i in range(n) for j in range(n) if i != j]
    full = (1 << len(E)) - 1
    def step(g, i, j):
        if not (g & bit[i][j]):
            return g
        new = g ^ bit[i][j]
        for k in range(n):
            if k != j and k != i and g & bit[i][k]:
                new |= bit[j][k]
        return new
    def missing_degrees(g):
        return [sum(not (g & bit[i][j]) for j in range(n) if j != i) for i in range(n)]
    def connected(g):
        seen = {0}
        todo = [0]
        while todo:
            i = todo.pop()
            for j in range(n):
                if j not in seen and g & bit[i][j]:
                    seen.add(j)
                    todo.append(j)
        return len(seen) == n
    return E, bit, pairs, full, step, missing_degrees, connected


def verify_all_graphs(n):
    E, bit, pairs, full, step, missing_degrees, connected = make_model(n)
    checks = 0
    for g in range(full + 1):
        z = missing_degrees(g)
        B = len(E) - g.bit_count()
        lost = 0
        ups = [0] * n
        for i, j in pairs:
            new = step(g, i, j)
            L = (new & ~g).bit_count()
            lost += L
            B2 = len(E) - new.bit_count()
            assert B2 - B == bool(g & bit[i][j]) - L
            assert B2 - B <= 1
            z2 = missing_degrees(new)
            for k in range(n):
                assert z2[k] - z[k] <= 1
                if z2[k] > z[k]:
                    assert k in (i, j) and g & bit[i][j]
                    ups[k] += 1
                if k not in (i, j) and not (g & bit[k][j]) and (g & bit[k][i]) and (g & bit[i][j]):
                    assert z2[k] == z[k] - 1
            checks += 1
        rhs = 2 * sum(sum(bool(g & bit[i][j]) and bool(g & bit[i][k]) for i in range(n)) for j, k in E if not (g & bit[j][k]))
        assert lost == rhs
        assert all(ups[k] <= 2 * (n - 1 - z[k]) for k in range(n))
    return full + 1, checks


def verify_rational_words(n, words, corank_one=False):
    E, bit, pairs, full, step, _, _ = make_model(n)
    def run(word):
        G = [[F(1) if i == j else -F(1, n-1 if corank_one else 2*n) for j in range(n)] for i in range(n)]
        g = full
        for i, j in word:
            if corank_one and g.bit_count() == 1:
                assert G[i][j]**2 == G[i][i]*G[j][j] if g & bit[i][j] else G[i][j] == 0
                continue
            assert G[i][j]**2 < G[i][i]*G[j][j]
            new = [row[:] for row in G]
            c = G[i][j] / G[i][i]
            for k in range(n):
                if k != j:
                    new[j][k] = new[k][j] = G[j][k] - c * G[i][k]
            new[j][j] = G[j][j] - c * G[i][j]
            G = new
            g = step(g, i, j)
            assert all(G[k][k] > 0 for k in range(n))
            assert all(G[k][l] <= 0 for k, l in E)
            assert all(bool(G[k][l]) == bool(g & bit[k][l]) for k, l in E)
    count = 0
    for word in words:
        run(word)
        count += 1
    return count


def canonical_map(n):
    E, bit, pairs, full, step, _, _ = make_model(n)
    perm_bits = [tuple(bit[p[i]][p[j]] for i, j in E) for p in permutations(range(n))]
    canon = [-1] * (full + 1)
    reps = []
    for g in range(full + 1):
        if canon[g] >= 0:
            continue
        reps.append(g)
        used = [q for q in range(len(E)) if g >> q & 1]
        for pb in perm_bits:
            h = sum(pb[q] for q in used)
            assert canon[h] in (-1, g)
            canon[h] = g
    return canon, reps


def bareiss_solve(A, b):
    """Integer fraction-free elimination and exact rational back substitution."""
    N = len(b)
    if N == 0:
        return []
    U = [list(row) + [rhs] for row, rhs in zip(A, b)]
    prev = 1
    for k in range(N - 1):
        if U[k][k] == 0:
            p = next(p for p in range(k + 1, N) if U[p][k])
            U[k], U[p] = U[p], U[k]
        pivot = U[k][k]
        for i in range(k + 1, N):
            for j in range(k + 1, N + 1):
                v = U[i][j] * pivot - U[i][k] * U[k][j]
                q, r = divmod(v, prev)
                assert not r
                U[i][j] = q
            U[i][k] = 0
        prev = pivot
    x = [F(0)] * N
    for i in range(N - 1, -1, -1):
        x[i] = (F(U[i][-1]) - sum(U[i][j] * x[j] for j in range(i + 1, N))) / U[i][i]
    assert all(sum(a * y for a, y in zip(row, x)) == rhs for row, rhs in zip(A, b))
    return x


def exact_expectations(n):
    E, bit, pairs, full, step, _, connected = make_model(n)
    canon, reps = canonical_map(n)
    # Reachable unlabeled states from the complete graph.
    todo = deque([full]); trans = {}
    while todo:
        g = todo.popleft()
        if g in trans:
            continue
        counts = Counter(canon[step(g, i, j)] for i, j in pairs)
        trans[g] = counts
        todo.extend(h for h in counts if h not in trans)
    M = len(pairs)
    def solve(stop):
        states = sorted(g for g in trans if not stop(g))
        I = {g: j for j, g in enumerate(states)}
        A = []
        for g in states:
            row = [0] * len(states)
            row[I[g]] = M
            for h, c in trans[g].items():
                if h in I:
                    row[I[h]] -= c
            A.append(row)
        vals = bareiss_solve(A, [M] * len(states))
        return vals[I[full]], len(states)
    first, a = solve(lambda g: not connected(g))
    absorption, b = solve(lambda g: g == 0)
    return len(reps), len(trans), a, b, first, absorption


if __name__ == '__main__':
    total_g = total_s = 0
    for n in range(2, 7):
        g, s = verify_all_graphs(n)
        total_g += g; total_s += s
        print(f'n={n}: all {g} labeled graphs, {s} exact transition identities', flush=True)
    print(f'PASS total {total_g} graphs, {total_s} transitions', flush=True)
    _, _, pairs, _, _, _, _ = make_model(4)
    print('PASS rational Gram words n=4:', verify_rational_words(4, product(pairs, repeat=4)), flush=True)
    print('PASS simplex rational Gram words n=4:', verify_rational_words(4, product(pairs, repeat=4), True), flush=True)
    rng = random.Random(151204)
    _, _, pairs, _, _, _, _ = make_model(6)
    print('PASS rational Gram words n=6:', verify_rational_words(6, (tuple(rng.choice(pairs) for _ in range(8)) for _ in range(500))), flush=True)
    for n in range(2, 7):
        alln, reach, a, b, first, absorption = exact_expectations(n)
        print(f'n={n}: classes={alln}, reachable={reach}, transient={a}/{b}, E first={first} ({float(first):.12g}), E absorb={absorption} ({float(absorption):.12g})', flush=True)
