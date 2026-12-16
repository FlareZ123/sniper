#!/usr/bin/env python3
"""Mutual cross-overlap-two pairs in rank-three sparse paving.

New exact local lemmas for arbitrary actual multiplicities. With distinct
outgoing fillers, either one specified row is corrected in <=3 swaps, both
in <=6 swaps, or a five-triple core lock holds (only for distinct incoming
fillers). Reversal is incompatible with every core lock. The both-shared
filler case uses the analytic unit-cut saving theorem, not this table.
Python 3.10+, standard library, assertions enabled.
"""
from itertools import combinations as comb, product
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import hashlib, json
from discrepancy_two_unrestricted32 import mask, bits, elems, fill, known_basis


def renamed(t, perm):
    return mask(perm[e] for e in elems(t))


def lock_families():
    base = frozenset(map(mask, ((0, 2, 3), (1, 3, 5), (2, 4, 5), (1, 2, 6), (3, 4, 6))))
    families = set()
    for sa, sb, sw in product((False, True), repeat=3):
        p = list(range(8))
        if sa:
            p[0], p[1] = p[1], p[0]
        if sb:
            p[2], p[3] = p[3], p[2]
        if sw:
            q = (2, 3, 0, 1, 5, 4, 7, 6)
            p = [q[x] for x in p]
        families.add(frozenset(renamed(t, p) for t in base))
    return tuple(sorted(families, key=lambda x: tuple(sorted(x))))


LOCKS = lock_families()


def reverse_check():
    assert len(LOCKS) == 8
    p = (2, 3, 0, 1, 6, 7, 4, 5)
    for F in LOCKS:
        for G in LOCKS:
            R = {renamed(t, p) for t in G}
            assert any(a != b and (a & b).bit_count() >= 2 for a in F for b in R)
    return 64


def profiles():
    # Old filler labels 4,5 distinct; new fillers 6,7 distinct or both 6.
    A, B = mask((0, 1, 4)), mask((2, 3, 5))
    for same in (False, True):
        g, h = 6, (6 if same else 7)
        N = h + 1
        T = (mask((2, 3, g)), mask((0, 1, h)))
        if not same:
            # A single exterior row holds both missing labels.
            for z in [x for x in range(N) if x not in (g, h)] + [N]:
                yield 'joint-distinct', (A, B, mask((g, h, z))), T
        # Otherwise choose separate donors. For a common missing label these
        # are two different row indices, possibly equal actual triples.
        for p, n in fill(2, N, (g, h)):
            D = mask((g, *p))
            for q, m in fill(2, n, (g, h)):
                E = mask((h, *q))
                yield ('separate-shared' if same else 'separate-distinct'), (A, B, D, E), T


def neighbors(s, F):
    for i, j in comb(range(len(s)), 2):
        for x in bits(s[i] & ~s[j]):
            for y in bits(s[j] & ~s[i]):
                p, q = s[i] ^ x ^ y, s[j] ^ x ^ y
                if p in F or q in F:
                    continue
                z = list(s)
                z[i], z[j] = p, q
                yield (i, j, x.bit_length() - 1, y.bit_length() - 1, p, q), tuple(z)


def find(rows, targets, F, K, budget, mode):
    """Search for a positive path only. Heuristic bounds are not proof rules."""
    memo = {}

    def lb(s):
        ds = [(t & ~s[i]).bit_count() for i, t in targets]
        if len(targets) == 1:
            return ds[0]
        if mode == 1:
            (i, a), (j, b) = targets
            q0 = ((s[i] & ~a) & b).bit_count()
            q1 = ((s[j] & ~b) & a).bit_count()
            return max(max(ds), sum(ds) - min(q0, q1))
        return max(max(ds), (sum(ds) + 1) // 2)

    def go(s, b):
        d = lb(s)
        if not d:
            return ()
        if d > b or memo.get(s, -1) >= b:
            return None
        memo[s] = b
        opts = []
        for m, z in neighbors(s, F):
            ll = lb(z)
            if ll > b - 1:
                continue
            dd = sum((t & ~z[i]).bit_count() for i, t in targets)
            if mode == 0 and dd >= sum((t & ~s[i]).bit_count() for i, t in targets):
                continue
            uncertainty = sum(not known_basis(K, F, v) for v in m[4:])
            opts.append((ll, dd, uncertainty, m, z))
        for _, _, _, m, z in sorted(opts):
            p = go(z, b - 1)
            if p is not None:
                return (m,) + p
        return None

    return go(rows, budget)


def targets_for(T):
    return (((0, T[0]),), ((1, T[1]),), ((0, T[0]), (1, T[1])))


BUDGETS = (3, 3, 6)


def cert(item):
    kind, rows, T = item
    K = frozenset((*rows, *T))
    allowed = LOCKS if kind == 'separate-distinct' else ()
    targets = targets_for(T)
    nodes, memo = [], {}

    def rec(F):
        if F in memo:
            return memo[F]
        if any(L <= F for L in allowed):
            memo[F] = len(nodes)
            nodes.append((tuple(sorted(F)), -1, (), ()))
            return memo[F]
        P = None
        for mode in (0, 1, 2):
            for oi, (tg, b) in enumerate(zip(targets, BUDGETS)):
                P = find(rows, tg, F, K, b, mode)
                if P is not None:
                    break
            if P is not None:
                break
        assert P is not None, ('uncertified profile', kind, tuple(elems(r) for r in rows), tuple(elems(f) for f in sorted(F)))
        U = {v for m in P for v in m[4:] if not known_basis(K, F, v)}
        ch = tuple((t, rec(F | {t})) for t in sorted(U))
        memo[F] = len(nodes)
        nodes.append((tuple(sorted(F)), oi, tuple(m[:4] for m in P), ch))
        return memo[F]

    root = rec(frozenset())
    return nodes, root


def replay(item, nodes, root):
    """Independent literal-set verification, including allowed lock terminals."""
    kind, rows, T = item
    K = {frozenset(elems(t)) for t in (*rows, *T)}
    targets = targets_for(T)
    for j, (fs, oi, moves, ch) in enumerate(nodes):
        FF = {frozenset(elems(f)) for f in fs}
        assert not K & FF and all(len(f) == 3 for f in FF)
        assert all(len(f & g) <= 1 for f, g in comb(FF, 2))
        if oi == -1:
            assert kind == 'separate-distinct' and any(L <= set(fs) for L in LOCKS)
            assert not moves and not ch
            continue
        assert 0 <= oi < 3 and len(moves) <= BUDGETS[oi]
        S = [set(elems(r)) for r in rows]
        U = set()
        for i, l, x, y in moves:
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
        assert all(mask(S[i]) == t for i, t in targets[oi])
        assert all(any(a == t and 0 <= h < j and set(nodes[h][0]) <= set(fs) | {t} for a, h in ch) for t in U)
    assert 0 <= root < len(nodes) and not nodes[root][0]


def certify(item):
    n, r = cert(item)
    replay(item, n, r)
    return item, n, r


def main():
    count, N, L = Counter(), Counter(), Counter()
    dg = hashlib.sha256()
    with ProcessPoolExecutor(max_workers=5) as ex:
        for item, nodes, root in ex.map(certify, profiles(), chunksize=2):
            kind = item[0]
            count[kind] += 1
            N[kind] += len(nodes)
            L[kind] += sum(oi == -1 for _, oi, _, _ in nodes)
            dg.update((json.dumps((item, nodes, root), separators=(',', ':')) + '\n').encode())
    assert count == {'joint-distinct': 7, 'separate-distinct': 541, 'separate-shared': 541}
    assert N == {'joint-distinct': 279, 'separate-distinct': 15753, 'separate-shared': 9857}
    assert L == {'joint-distinct': 0, 'separate-distinct': 326, 'separate-shared': 0}
    assert dg.hexdigest() == '31ef82a62d5734530fa686dcd5312081e66b4d18ebda36ded1c22f648457c7ea'
    print('PASS', dict(count), 'nodes', dict(N), 'lock terminals', dict(L), 'reverse conflicts', reverse_check(), 'sha256', dg.hexdigest())


if __name__ == '__main__':
    main()
