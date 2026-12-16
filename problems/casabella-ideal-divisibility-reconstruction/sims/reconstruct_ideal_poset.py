#!/usr/bin/env python3
"""Independent finite replay of the unlabeled-poset reconstruction algorithm.

No libraries beyond the Python standard library. Run:
    python3 reconstruct_ideal_poset.py --max-genus 10
    python3 reconstruct_ideal_poset.py --max-genus 21 --rank-polynomials
The latter tests a weaker invariant, not needed by the theorem.
"""
import argparse
from collections import defaultdict
from functools import lru_cache
from math import comb


def children(gaps):
    """All children in the numerical-semigroup tree, represented by gaps."""
    F = max(gaps, default=0)
    m = next(x for x in range(1, F + 2) if x not in gaps)
    for x in range(F + 1, F + m + 1):
        if not any(a not in gaps and x - a not in gaps
                   for a in range(m, x // 2 + 1)):
            yield gaps | {x}


def generations():
    gen = [frozenset()]
    while True:
        yield gen
        gen = [h for s in gen for h in children(s)]


def ideals_of_gaps(gaps):
    """Enumerate all upsets in the gap poset; bit i denotes gap i."""
    ideals = [0]
    G = sum(1 << x for x in gaps)
    for x in sorted(gaps, reverse=True):
        req = sum(1 << y for y in gaps if y > x and y - x not in gaps)
        ideals += [v | (1 << x) for v in ideals if v & req == req]
    return ideals, G


def div_relation(gaps):
    """Exact reflexive transitive divisibility relation from all Minkowski sums."""
    ideals, G = ideals_of_gaps(gaps)
    F = max(gaps, default=0)
    S = ((1 << (F + 1)) - 1) ^ G
    idx = {a: i for i, a in enumerate(ideals)}
    # Removing a smallest positive gap from an upset leaves an upset.
    prev = [(idx[k ^ (k & -k)], (k & -k).bit_length() - 1)
            for k in ideals[1:]]
    P = {}
    for i, a in enumerate(ideals):
        shifts = [((S | a) << k) & G for k in range(F + 1)]
        sums = [a]
        for j, k in prev:
            sums.append(sums[j] | shifts[k])
        P[i] = frozenset(idx[b] for b in sums)
    return P, ideals


def coheights(P):
    h = {}
    # Upper-set cardinality strictly decreases along every strict relation.
    for a in sorted(P, key=lambda x: len(P[x])):
        assert a in P[a]
        h[a] = max((h[b] + 1 for b in P[a] if b != a), default=0)
    return h


def reconstruct(P, check_all=True):
    """Uses vertex IDs only for indexing, never their arithmetic meaning."""
    h = coheights(P)
    g = max(h.values())
    if not g:
        return frozenset()
    rank = {a: g - h[a] for a in P}
    A = {q: max(rank[a] for a in P if a not in P[q])
         for q in P if rank[q] == 1}
    minA = min(A.values())
    d = g - 1 - minA
    assert 0 <= d <= g - 1
    if not d:
        return frozenset(range(1, g + 1))
    candidates = []
    for q in A:
        if A[q] != minA:
            continue
        interval = {a: P[a] for a in P[q]}
        assert all(P[a] <= P[q] for a in interval)
        U = reconstruct(interval, check_all)
        x = 0
        for _ in range(d + 1):
            x += 1
            while x in U:
                x += 1
        candidates.append(U | {x})
        if not check_all:
            break
    assert all(c == candidates[0] for c in candidates)
    return candidates[0]


def rank_poly(gaps):
    """Rank polynomial of all gap upsets; not assumed to be injective."""
    gs = sorted(gaps)
    g = len(gs)
    up = [1 << i for i in range(g)]
    down = up.copy()
    for i in range(g):
        for j in range(i + 1, g):
            if gs[j] - gs[i] not in gaps:
                up[i] |= 1 << j
                down[j] |= 1 << i

    @lru_cache(None)
    def rec(mask):
        if not mask:
            return (1,)
        n = mask.bit_count()
        choices, iso = [], 0
        for i in range(g):
            if mask >> i & 1:
                u, d = up[i] & mask, down[i] & mask
                if u == d:
                    iso |= 1 << i
                else:
                    choices.append((min(u.bit_count(), d.bit_count()),
                                    (u | d).bit_count(), u, d))
        if iso:
            r = rec(mask ^ iso)
            k = iso.bit_count()
            out = [0] * (n + 1)
            for i, a in enumerate(r):
                for j in range(k + 1):
                    out[i + j] += a * comb(k, j)
            return tuple(out)
        _, _, u, d = max(choices)
        a, b = rec(mask ^ d), rec(mask ^ u)
        out = [0] * (n + 1)
        for i, v in enumerate(a):
            out[i] += v
        for i, v in enumerate(b):
            out[i + u.bit_count()] += v
        return tuple(out)
    return rec((1 << g) - 1)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-genus", type=int, default=10)
    parser.add_argument("--rank-polynomials", action="store_true")
    args = parser.parse_args()
    total, vertices = 0, 0
    for g, semigroups in enumerate(generations()):
        if g > args.max_genus:
            break
        if args.rank_polynomials:
            buckets = defaultdict(list)
            for S in semigroups:
                buckets[rank_poly(S)].append(S)
                if g <= 10:
                    ideals, _ = ideals_of_gaps(S)
                    literal = [0] * (g + 1)
                    for a in ideals:
                        literal[a.bit_count()] += 1
                    assert tuple(literal) == rank_poly(S)
            coll = [v for v in buckets.values() if len(v) > 1]
            print(g, len(semigroups), len(buckets), "collisions", len(coll), flush=True)
            for group in coll[:5]:
                print([sorted(s) for s in group])
        else:
            for S in semigroups:
                P, ideals = div_relation(S)
                h = coheights(P)
                assert all(h[i] == g - ideals[i].bit_count() for i in P)
                assert reconstruct(P) == S
                total += 1
                vertices += len(P)
            print(g, len(semigroups), total, vertices, "PASS", flush=True)


if __name__ == "__main__":
    main()
