#!/usr/bin/env python3
"""Rank-frontier identities and exact small-profile diagnostics.

The tree search enumerates every prefix-free realization of the target
per-length weighted profile for K <= 5. Random checks are diagnostics,
not a proof of the general statements.
"""
from collections import Counter
from itertools import combinations
from math import comb
import random


def bcount(w):
    return w.count("b")


def is_prefix_free(P):
    return all(x == y or (not x.startswith(y) and not y.startswith(x))
               for i, x in enumerate(P) for y in P[i+1:])


def weight(w):
    return 1 << (len(w) - bcount(w))


def profile(P, K):
    return tuple(sum(weight(w) for w in P if len(w) == k)
                 for k in range(1, K+1))


def free_counts(P, K):
    free = []
    for i in range(1 << K):
        x = format(i, f"0{K}b").replace("0", "a").replace("1", "b")
        if x != "a"*K and not any(x.startswith(w) for w in P):
            free.append(x)
    return Counter(map(bcount, free))


def rank_census(P, K, j):
    """Number of free depth-K leaves with j b's, via disjoint cylinders."""
    blocked = sum(comb(K-len(w), j-bcount(w))
                  for w in P
                  if 0 <= j-bcount(w) <= K-len(w))
    return comb(K, j) - blocked


def frontier_code(K, r):
    """A chain-frontier prefix code with d=r and h=K-r+1."""
    P = []
    for j in range(1, r):
        for i in range(1, K-j+2):
            if i+j <= K:
                P.append("a"*(i-1) + "b"*j + "a")
            else:
                P.append("a"*(i-1) + "b"*j)
    assert is_prefix_free(P)
    return P


def random_prefix_code(K, rng):
    P = []
    def visit(w):
        if len(w) == K:
            if w != "a"*K and rng.random() < 0.62:
                P.append(w)
            return
        if "b" in w and rng.random() < 0.42:
            P.append(w)
            return
        visit(w+"a")
        visit(w+"b")
    visit("")
    return P


def check_rank_identities(K, P):
    assert is_prefix_free(P)
    assert all(0 < len(w) <= K and "b" in w for w in P)
    direct = free_counts(P, K)
    for j in range(1, K+1):
        assert direct[j] == rank_census(P, K, j), (
            K, P, j, direct[j], rank_census(P, K, j))
    d = next((j for j in range(1, K+1) if direct[j]), None)
    if d is None:
        return
    if d >= 2:
        b1 = [w for w in P if bcount(w) == 1]
        assert len(b1) == K
        trailing = {}
        for w in b1:
            i = w.index("b") + 1
            assert w == "a"*(i-1) + "b" + "a"*(len(w)-i)
            assert i not in trailing
            trailing[i] = len(w)-i
        assert set(trailing) == set(range(1, K+1))
        ssum = sum(trailing.values())
        b2 = sum(bcount(w) == 2 for w in P)
        if d == 2:
            assert direct[2] == ssum - b2
        if d >= 3:
            assert b2 == ssum


def profile_family(K, r):
    return profile(frontier_code(K, r), K)


def weighted_subsets(nodes, k, target):
    groups = {b: [] for b in range(1, k+1)}
    for w in nodes:
        b = bcount(w)
        if b:
            groups[b].append(w)
    def rec(b, rem, chosen):
        if b > k:
            if rem == 0:
                yield tuple(chosen)
            return
        wt = 1 << (k-b)
        arr = groups[b]
        for c in range(min(len(arr), rem//wt)+1):
            for sub in combinations(arr, c):
                yield from rec(b+1, rem-c*wt, chosen+list(sub))
    yield from rec(1, target, [])


def exact_small_search(K, target):
    """Enumerate all prefix codes with this level profile, reserving a^K."""
    states = 0
    best = None
    best_record = None
    def dfs(k, frontier, code):
        nonlocal states, best, best_record
        states += 1
        if k > K:
            free = [w for w in frontier if w != "a"*K]
            if not free:
                d, h, F = K+1, 0, 0
            else:
                ranks = list(map(bcount, free))
                d = min(ranks)
                h = ranks.count(d)
                F = max(1 << d, (1 << (d+1))-h)
            value = len(code)+F
            if best is None or value < best:
                best = value
                best_record = (len(code), d, h, F, tuple(code), tuple(free))
            return
        nodes = [u+"a" for u in frontier] + [u+"b" for u in frontier]
        for chosen in weighted_subsets(nodes, k, target[k-1]):
            if "a"*k in chosen:
                continue
            chosen_set = set(chosen)
            nxt = tuple(w for w in nodes if w not in chosen_set)
            dfs(k+1, nxt, code+list(chosen))
    dfs(1, ("",), [])
    return states, best, best_record


def main():
    rng = random.Random(781214)
    cases = 0
    d2 = d3 = 0
    for K in range(1, 11):
        for _ in range(500):
            P = random_prefix_code(K, rng)
            check_rank_identities(K, P)
            cases += 1
            counts = free_counts(P, K)
            d = next((j for j in range(1, K+1) if counts[j]), None)
            d2 += d == 2
            d3 += d is not None and d >= 3
    print(f"PASS: {cases} seeded random prefix trees, K=1..10; rank census and first two frontier identities")
    print(f"  d=2 cases: {d2}; d>=3 cases: {d3}")

    family_cases = 0
    for K in range(3, 15):
        for r in range(2, K):
            P = frontier_code(K, r)
            counts = free_counts(P, K)
            d = min(j for j in range(1, K+1) if counts[j])
            assert (d, counts[d]) == (r, K-r+1)
            family_cases += 1
    print(f"PASS: chain-frontier family formula on {family_cases} (K,r) pairs")

    for K, r in ((4, 2), (5, 3)):
        P = frontier_code(K, r)
        counts = free_counts(P, K)
        d = min(j for j in range(1, K+1) if counts[j])
        h = counts[d]
        F = max(1 << d, (1 << (d+1))-h)
        target = profile(P, K)
        states, best, record = exact_small_search(K, target)
        print(f"family K={K}, r={r}: |P|={len(P)}, d={d}, h={h}, F={F}, objective={len(P)+F}")
        print(f"  exact search: {states} states; minimum objective={best}; witness={record}")


if __name__ == "__main__":
    main()
