#!/usr/bin/env python3
"""Exact small certificates for the rank-three sparse-paving one-slot cycle lemma.
No sampling, external libraries, or assumed matroid oracle.
"""
from itertools import combinations, product
from collections import Counter


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length() - 1
        x ^= y


def mask(xs):
    return sum(1 << x for x in set(xs))


def no_cuts(n, F):
    # F[i] consists of the cycle labels that cannot replace the moving label in row i.
    return (all(F[i] >> j & 1 or F[j] >> i & 1
                for i, j in combinations(range(n), 2))
            and (n == 3 or all(F[j] >> i & 1 or F[l] >> j & 1 or F[i] >> l & 1
                    for i, j, l in combinations(range(n), 3))))


def rejection_masks(n):
    opts = []
    for i in range(n):
        must = {(i + 1) % n} if n == 3 else {(i + 1) % n, (i + 2) % n}
        other = set(range(n)) - {i, (i - 1) % n} - must
        opts.append([mask(must | set(extra)) for t in range(4 - len(must))
                     for extra in combinations(sorted(other), t)])
    return [F for F in product(*opts) if no_cuts(n, F)]


def profiles(n, F):
    """All fixed-pair profiles, up to renaming outside-cycle labels.
    At each row, new outside labels receive the next consecutive names.
    """
    def rec(Ps, ext, forced, known):
        i = len(Ps)
        if i == n:
            yield tuple(Ps), frozenset(forced), frozenset(known)
            return
        f = list(bits(F[i]))
        for k in range(max(0, len(f) - 1), min(2, len(f)) + 1):
            for t in combinations(f, k):
                for e in combinations(range(n, n + ext + 2 - k), 2 - k):
                    new = set(e) - set(range(n, n + ext))
                    if new and new != set(range(n + ext, max(new) + 1)):
                        continue
                    p = mask(t + e)
                    fs = {p | (1 << j) for j in bits(F[i] & ~p)}
                    ks = {p | (1 << j) for j in range(n) if not F[i] >> j & 1}
                    if fs & known or ks & forced or fs & ks:
                        continue
                    if any((a & b).bit_count() >= 2 and a != b
                           for a in fs for b in forced):
                        continue
                    yield from rec(Ps + [p], ext + len(new), forced | fs, known | ks)
    yield from rec([], 0, set(), set())


def neighbors(S, F):
    for i, j in combinations(range(len(S)), 2):
        A, B = S[i], S[j]
        for a in bits(A & ~B):
            for b in bits(B & ~A):
                delta = (1 << a) | (1 << b)
                C, D = A ^ delta, B ^ delta
                if C in F or D in F:
                    continue
                q = list(S)
                q[i], q[j] = C, D
                yield tuple(q)


def bounded_path(X, Y, F, limit):
    """Complete bidirectional breadth-first search, with total depth <= limit."""
    if X == Y:
        return [X]
    seen = [{X: None}, {Y: None}]
    fronts = [{X}, {Y}]
    for _ in range(limit):
        j = int(len(fronts[1]) < len(fronts[0]))
        new = set()
        for S in sorted(fronts[j]):
            for T in neighbors(S, F):
                if T in seen[j]:
                    continue
                seen[j][T] = S
                if T in seen[1-j]:
                    halves = []
                    for p in (0, 1):
                        q, half = T, []
                        while q is not None:
                            half.append(q)
                            q = seen[p][q]
                        halves.append(half)
                    return list(reversed(halves[0])) + halves[1][1:]
                new.add(T)
        fronts[j] = new
        if not new:
            return None
    return None


def states(P):
    n = len(P)
    return (tuple(p | (1 << i) for i, p in enumerate(P)),
            tuple(p | (1 << ((i - 1) % n)) for i, p in enumerate(P)))


def verify(P, forced, known, limit):
    """Adversarial branching on every possible new forbidden triple on a path."""
    X, Y = states(P)
    visited = set()
    lengths = Counter()
    def rec(Q):
        if Q in visited:
            return
        visited.add(Q)
        path = bounded_path(X, Y, Q, limit)
        assert path is not None, (P, Q, limit)
        assert len(path) <= limit + 1 and path[0] == X and path[-1] == Y
        assert all(B.bit_count() == 3 and B not in Q for S in path for B in S)
        assert all(T in set(neighbors(S, Q)) for S, T in zip(path, path[1:]))
        lengths[len(path) - 1] += 1
        triples = {p for S in path for p in S}
        for p in sorted(triples - known - Q):
            if any((p & q).bit_count() >= 2 for q in Q):
                continue
            rec(Q | {p})
    rec(forced)
    return len(visited), lengths


def check_example(P, F, exact):
    X, Y = states(P)
    assert all(x.bit_count() == 3 and x not in F for x in X + Y)
    assert all((a & b).bit_count() <= 1 for a, b in combinations(F, 2))
    assert bounded_path(X, Y, F, exact - 1) is None
    path = bounded_path(X, Y, F, exact)
    assert path is not None and len(path) == exact + 1
    print('exact example', len(P), exact, 'path', path)


def main():
    expected_masks = {3: 1, 4: 1, 5: 11, 6: 0, 7: 0}
    expected_profiles = {3: 81, 4: 169, 5: 0, 6: 0, 7: 0}
    for n in range(3, 8):
        FF = rejection_masks(n)
        count, nodes, hist = 0, 0, Counter()
        for F in FF:
            for P, forced, known in profiles(n, F):
                count += 1
                v, h = verify(P, forced, known, n)
                nodes += v
                hist.update(h)
        assert len(FF) == expected_masks[n] and count == expected_profiles[n]
        print('size', n, 'masks', len(FF), 'profiles', count,
              'branch nodes', nodes, 'path lengths', sorted(hist.items()))
    check_example((10, 20, 33), frozenset((19, 13, 38)), 3)
    check_example((18, 36, 17, 33), frozenset((25, 35, 44, 22)), 4)
    print('PASS: all one-slot residual cases and two exact obstructions')


if __name__ == '__main__':
    main()
