#!/usr/bin/env python3
"""Finite local lemmas for unrestricted-multiplicity discrepancy-two correction.

No multiplicity restriction is imposed. Adaptive forbidden-packing certificate
method adapted from discrepancy_two_max2_66.py (Agent66). This script builds
and replays new profiles only; global aggregation is analytic in the proof.
Run Python 3.10+ without -O. No third-party dependencies.
"""
from itertools import combinations
from collections import Counter
import hashlib, json


def mask(xs):
    return sum(1 << x for x in set(xs))


def bits(x):
    while x:
        y = x & -x
        yield y
        x ^= y


def elems(x):
    return tuple(y.bit_length() - 1 for y in bits(x))


A, B = mask((0, 1, 2)), mask((0, 3, 4))


def known_basis(K, F, t):
    return t in K or (t not in F and any((t & f).bit_count() >= 2 for f in F))


def find(rows, B, K, F, budget=3, guaranteed=False):
    """Find a witness avoiding forced nonbases; search is not part of trust base."""
    n = len(rows)
    memo = {}

    def go(S, b):
        w = (B & ~S[0]).bit_count()
        if not w:
            return ()
        if w > b or memo.get(S, -1) >= b:
            return None
        memo[S] = b
        opts = []
        for i, j in combinations(range(n), 2):
            if i and w == b:
                continue
            u, v = S[i], S[j]
            for x in bits(u & ~v):
                for y in bits(v & ~u):
                    U, V = u ^ x ^ y, v ^ x ^ y
                    if U in F or V in F:
                        continue
                    nw = (B & ~(U if i == 0 else S[0])).bit_count()
                    if nw > b - 1:
                        continue
                    uncertainty = int(not known_basis(K, F, U)) + int(not known_basis(K, F, V))
                    if guaranteed and uncertainty:
                        continue
                    opts.append((nw, uncertainty, i, j, x, y, U, V))
        for _, _, i, j, x, y, U, V in sorted(opts):
            Z = list(S)
            Z[i], Z[j] = U, V
            p = go(tuple(Z), b - 1)
            if p is not None:
                return ((i, j, x.bit_length() - 1, y.bit_length() - 1),) + p
        return None

    return go(rows, budget)


def fill(n, nextlabel, forbid=()):
    """All n-sets of existing labels and arbitrary fresh distinct labels."""
    pool = [x for x in range(nextlabel) if x not in forbid]
    for k in range(n + 1):
        for old in combinations(pool, k):
            new = tuple(range(nextlabel, nextlabel + n - k))
            yield old + new, nextlabel + len(new)


def profiles():
    # Joint donor: c=0, outgoing labels 1,2; incoming labels 3,4.
    yield 'joint-common', (A, B)
    for z in (1, 2, 5):
        D = mask((3, 4, z))
        N = 6 if z == 5 else 5
        T = mask((1, 2, 5)) if z == 5 else mask((1, 2))
        for h, _ in fill(3, N):
            H = mask(h)
            if (H & T).bit_count() < (2 if z == 5 else 1):
                yield ('joint-external' if z == 5 else 'joint-outgoing'), (A, D, H)
    # Separate donors. D holds a=3, but neither outgoing label 1,2.
    # D cannot hold b=4. E holds b, not a. Filler pairs unrestricted.
    for p, n in fill(2, 5, (1, 2, 3, 4)):
        D = mask((3, *p))
        for q, m in fill(2, n, (3, 4)):
            E = mask((4, *q))
            T = mask(q)
            rows = (A, D, E)
            total = sum((r & T).bit_count() for r in rows)
            if total < (5 if T & 1 else 4):
                yield 'separate-sparse', rows
            else:
                for h, _ in fill(3, m):
                    H = mask(h)
                    if not H & T:
                        yield 'separate-buffer', (*rows, H)


def cert(rows):
    K = frozenset((*rows, B))
    nodes = []
    memo = {}

    def rec(F):
        if F in memo:
            return memo[F]
        P = find(rows, B, K, F, guaranteed=True)
        if P is None:
            P = find(rows, B, K, F)
        assert P is not None, ('no witness', tuple(elems(r) for r in rows), tuple(elems(f) for f in sorted(F)))
        S = list(rows)
        U = set()
        for i, j, x, y in P:
            a, b = 1 << x, 1 << y
            assert a & S[i] and not a & S[j] and b & S[j] and not b & S[i]
            S[i] ^= a | b
            S[j] ^= a | b
            for t in (S[i], S[j]):
                assert t not in F
                if not known_basis(K, F, t):
                    U.add(t)
        assert S[0] == B and len(P) <= 3
        ch = [(t, rec(F | {t})) for t in sorted(U)]
        memo[F] = len(nodes)
        nodes.append((tuple(sorted(F)), P, ch))
        return memo[F]

    root = rec(frozenset())
    return nodes, root


def replay(rows, nodes, root):
    """Independent set replay: path validity and exhaustive first-failure branch."""
    K = {frozenset(elems(t)) for t in (*rows, B)}
    for j, (fs, pp, ch) in enumerate(nodes):
        FF = {frozenset(elems(f)) for f in fs}
        assert not K & FF
        assert all(len(f) == 3 for f in FF)
        assert all(len(f & g) <= 1 for f, g in combinations(FF, 2))
        S = [set(elems(t)) for t in rows]
        U = set()
        assert len(pp) <= 3
        for i, l, x, y in pp:
            assert 0 <= i < l < len(S)
            assert x in S[i] - S[l] and y in S[l] - S[i]
            S[i].remove(x)
            S[i].add(y)
            S[l].remove(y)
            S[l].add(x)
            for r in (S[i], S[l]):
                t = frozenset(r)
                assert len(t) == 3 and t not in FF
                if t not in K and all(len(t & f) < 2 for f in FF):
                    U.add(mask(t))
        assert mask(S[0]) == B
        for t in U:
            assert any(t == a and 0 <= h < j and set(nodes[h][0]) <= set(fs) | {t} for a, h in ch)
    assert 0 <= root < len(nodes) and not nodes[root][0]


def main():
    count, N = Counter(), Counter()
    dg = hashlib.sha256()
    for kind, rows in profiles():
        nodes, root = cert(rows)
        replay(rows, nodes, root)
        count[kind] += 1
        N[kind] += len(nodes)
        dg.update((json.dumps((kind, rows, nodes, root), separators=(',', ':')) + '\n').encode())
    assert count == {'joint-common': 1, 'joint-outgoing': 16, 'joint-external': 29, 'separate-sparse': 15, 'separate-buffer': 246}
    assert N == {'joint-common': 3, 'joint-outgoing': 162, 'joint-external': 250, 'separate-sparse': 159, 'separate-buffer': 2919}
    assert dg.hexdigest() == '7eef4659a0deeee2143ab8b885ea3d4590925f3d8b1095762b4db5a168be60ce'
    print('PASS', dict(count), 'nodes', dict(N), 'total', sum(count.values()), sum(N.values()), 'sha256', dg.hexdigest())


if __name__ == '__main__':
    main()
