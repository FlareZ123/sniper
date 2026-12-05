#!/usr/bin/env python3
"""Finite diagnostics for the general fixed-cycle-length cactus theorem.
No experimental premise is used by the theorem. Python stdlib only.
"""
from collections import defaultdict
from itertools import product
from bisect import bisect_left
import random


def rank_word(word, L, signs=None):
    z = 0
    for k, x in enumerate(word):
        z = L * z + (x if signs is None or signs[k] else L - 1 - x)
    return z


def inversion_max(edges):
    """Strict descending-weight subsequence at each cut; ties in right
    endpoints sorted by decreasing -weight to forbid equal-end chaining."""
    # The use of distinct global weights is not needed for this tie rule.
    best = 0
    for cut in range(1, max(r for _, r, _ in edges) + 1):
        active = sorted(((r, -w) for l, r, w in edges if l < cut <= r),
                        key=lambda z: (z[0], -z[1]))
        piles = []
        for _, negw in active:
            j = bisect_left(piles, negw)
            if j == len(piles):
                piles.append(negw)
            else:
                piles[j] = negw
        best = max(best, len(piles))
    return best


def labels(edges, nested=False):
    """Longest-chain labels in right↑/weight↓ or right↑/left↓/weight↓.
    Call on one active family (non-nested) or arbitrary intervals (nested).
    """
    lab = {}
    for i, (l, r, w) in sorted(edges.items(), key=lambda z: z[1][1]):
        lab[i] = 1 + max((lab[j] for j, (ll, rr, ww) in edges.items()
                          if j in lab and rr < r and ww > w and
                          (not nested or ll > l)), default=0)
    return lab


def check_instance(k, L, words, order):
    signs = list(product((False, True), repeat=k - 2))
    D = len(signs)
    d = L ** D
    P = [[s[j] for s in signs] for j in range(k - 2)]
    pos = {v: i for i, v in enumerate(order)}
    root = pos[None]
    m = len(words)
    # Distinct bands: the two spokes lower than every internal edge.
    edge = {}
    for i, word in enumerate(words):
        I = rank_word(word, L)
        weights = [I, *[(j + 2) * d + rank_word(word, L, P[j])
                         for j in range(k - 2)], d + (d - 1 - I)]
        vs = [None, *((i, j) for j in range(1, k)), None]
        for j in range(k):
            a, b = sorted((pos[vs[j]], pos[vs[j + 1]]))
            edge[i, j] = (a, b, weights[j])
    q = inversion_max(list(edge.values()))
    runs = defaultdict(list)
    for i in range(m):
        after = [j for j in range(1, k) if pos[i, j] > root]
        if not after:
            continue
        s = after[0]
        t = s
        while t + 1 < k and pos[i, t + 1] > root:
            t += 1
        runs[s, t].append(i)
    groups = 0
    largest = 0
    nested_pairs = 0
    for (s, t), ids in runs.items():
        f1 = {i: edge[i, s - 1] for i in ids}
        f2 = {i: edge[i, t] for i in ids}
        assert all(l <= root < r for l, r, _ in [*f1.values(), *f2.values()])
        a, b = labels(f1), labels(f2)
        assert max([*a.values(), *b.values()]) <= q
        partial = defaultdict(list)
        for i in ids:
            orient = tuple(pos[i, j] < pos[i, j + 1] for j in range(s, t))
            partial[a[i], b[i], orient].append(i)
        for (_, _, orient), members in partial.items():
            nest = [labels({i: edge[i, j] for i in members}, nested=True)
                    for j in range(s, t)]
            assert all(max(v.values()) <= q for v in nest)
            final = defaultdict(list)
            for i in members:
                final[tuple(v[i] for v in nest)].append(i)
            sig = [True] * (k - 2)
            if s > 1:
                sig[s - 2] = True  # left boundary rank increases
            if t < k - 1:
                sig[t - 1] = False  # right boundary rank decreases
            for j, o in zip(range(s, t), orient):
                sig[j - 1] = o
            h = signs.index(tuple(sig))
            for cells in final.values():
                groups += 1
                largest = max(largest, len(cells))
                projections = [words[i][:h] + words[i][h + 1:] for i in cells]
                assert len(projections) == len(set(projections)), (k, s, t, sig)
                for z, i in enumerate(cells):
                    for j in cells[z + 1:]:
                        for e in range(s, t):
                            l1, r1, w1 = edge[i, e]
                            l2, r2, w2 = edge[j, e]
                            assert not (r1 < r2 and l1 > l2 and w1 > w2)
                            assert not (r2 < r1 and l2 > l1 and w2 > w1)
                            nested_pairs += 1
    bad = sum(map(len, runs.values()))
    assert bad <= q*q*sum((k-h)*(2*q)**(h-1) for h in range(1, k))*L**(D-1)
    return bad, groups, largest, nested_pairs, len(runs)


def test_signs(max_k=9):
    """All possible run and internal-orientation patterns, including a
    singleton run, with a direct symbolic sign walk check."""
    tested = 0
    for k in range(3, max_k+1):
        for s in range(1, k):
            for t in range(s, k):
                for orient in product((False, True), repeat=t-s):
                    sig = [True] * (k-2)
                    if s > 1:
                        sig[s-2] = True
                    if t < k-1:
                        sig[t-1] = False
                    for j, o in zip(range(s, t), orient):
                        sig[j-1] = o
                    for mids in product((False, True), repeat=max(0, t-s-1)):
                        if s == t:
                            # Both labels would order the same endpoint oppositely.
                            tested += 1
                            continue
                        bits = (True, *mids, False)
                        assert len(bits) == t-s+1
                        # At least one true->false transition is forbidden.
                        assert any(u != v and sig[j-1] != (v if o else u)
                                   for j, o, u, v in zip(range(s,t), orient, bits, bits[1:]))
                        tested += 1
    return tested


def main():
    rng = random.Random(20261205)
    cases = 0
    bad = groups = maxgroup = nested_pairs = nruns = 0
    for k in range(3, 10):
        D = 2 ** (k - 2)
        L = 3
        for trial in range(100):
            # Include many exact coordinate lines, not merely unrelated tuples.
            words = set()
            for _ in range(12):
                v = [rng.randrange(L) for _ in range(D)]
                h = rng.randrange(D)
                for c in range(L):
                    v[h] = c
                    words.add(tuple(v))
            words = sorted(words)
            order = [None] + [(i, j) for i in range(len(words)) for j in range(1, k)]
            rng.shuffle(order)
            a, b, c, e, f = check_instance(k, L, words, order)
            cases += 1
            bad += a
            groups += b
            maxgroup = max(maxgroup, c)
            nested_pairs += e
            nruns += f
    print(f"PASS sign-walk configurations={test_signs()} instances={cases} bad_cycles={bad} groups={groups} max_group={maxgroup} nested_pair_checks={nested_pairs} run_classes={nruns}")

if __name__ == '__main__':
    main()
