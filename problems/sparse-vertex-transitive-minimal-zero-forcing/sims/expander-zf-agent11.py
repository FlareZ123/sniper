#!/usr/bin/env python3
"""Independent exact diagnostics for Q4.6 and the conflict-graph bound.

Requires networkx; no floating point or solver. Proof does not depend on tests.
"""
from itertools import product
from math import gcd
import networkx as nx


def neighbors(G):
    n = len(G)
    G = nx.convert_node_labels_to_integers(G)
    return [sum(1 << j for j in G[i]) for i in range(n)]


def closure(N, B):
    U = (1 << len(N)) - 1
    while True:
        for i, adj in enumerate(N):
            if B >> i & 1:
                white = adj & (U ^ B)
                if white and white & (white - 1) == 0:
                    B |= white
                    break
        else:
            return B


def census(N):
    U = (1 << len(N)) - 1
    good = [closure(N, B) == U for B in range(U + 1)]
    return [B for B in range(U + 1) if good[B] and
            all(not good[B ^ (1 << i)] for i in range(len(N)) if B >> i & 1)]


def conflict(N):
    return [sum(1 << j for j, a in enumerate(N) if i != j and a & N[i])
            for i in range(len(N))]


def independent(J, S):
    return all(not (S >> i & 1 and adj & S) for i, adj in enumerate(J))


def verify_graph(N):
    n = len(N)
    U = (1 << n) - 1
    J = conflict(N)
    D = max(a.bit_count() for a in J)
    assert D >= 1
    b = max(1, D - 1)  # activity 1/b
    den = (b + 1) ** D
    num = den + b ** (D - 1)
    independent_sets = [S for S in range(U + 1) if independent(J, S)]
    for S in independent_sets:
        assert closure(N, U ^ S) == U
    # Subset zeta transform of integer weights b^(n-|I|).
    P = [0] * (U + 1)
    for S in independent_sets:
        P[S] = b ** (n - S.bit_count())
    for i in range(n):
        for S in range(U + 1):
            if S >> i & 1:
                P[S] += P[S ^ (1 << i)]
    for M in range(U + 1):
        k = M.bit_count()
        assert P[U ^ M] * num ** k <= P[U] * den ** k
    minimal = census(N)
    z = min(s.bit_count() for s in minimal)
    assert len(minimal) * den ** z >= num ** z
    # Independent exhaustive balanced-separator check.
    sep = n
    for a in range(U + 1):
        forbidden = a
        for i, adj in enumerate(N):
            if a >> i & 1:
                forbidden |= adj
        remaining = U ^ forbidden
        # All C subsets of remaining have no edge to A.
        for csize in (a.bit_count() - 1, a.bit_count(), a.bit_count() + 1):
            if 0 <= csize <= remaining.bit_count():
                sep = min(sep, n - a.bit_count() - csize)
    assert z >= sep
    return U + 1, len(independent_sets), len(minimal)


def blowup(m, t):
    return [sum(1 << (j * t + k) for j in {(i - 1) % m, (i + 1) % m}
                for k in range(t)) for i in range(m) for _ in range(t)]


def main():
    graphs = masks = independent_sets = minimal = 0
    for G in nx.graph_atlas_g():
        if len(G) == 0 or min(dict(G.degree()).values()) < 2:
            continue
        x, y, z = verify_graph(neighbors(G))
        graphs += 1
        masks += x
        independent_sets += y
        minimal += z
    cases = seeds = sets = 0
    for m, t in [(m, 1) for m in range(3, 10)] + [(m, 2) for m in range(3, 9)] + [(m, 3) for m in range(3, 6)]:
        N = blowup(m, t)
        actual = census(N)
        g = gcd(m, 2)
        expect_size = 2 if t == 1 else m * (t - 1) + g
        expect_count = m if t == 1 else (m // g) ** g * t ** (m - g)
        assert len(actual) == expect_count
        assert all(B.bit_count() == expect_size for B in actual)
        cases += 1
        seeds += 1 << (m * t)
        sets += len(actual)
    print(f'atlas: {graphs} graphs, {masks} subset tests, {independent_sets} independent sets, {minimal} minimal sets PASS')
    print(f'cycles: {cases} cases, {seeds} seeds, {sets} minimal sets PASS')


if __name__ == '__main__':
    main()
