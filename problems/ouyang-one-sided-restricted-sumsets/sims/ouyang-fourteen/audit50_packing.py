#!/usr/bin/env python3
"""Independent exact packing and receipt checker for Ouyang issue #6333.

Colors are B-element indices; masks belong to distinct candidate row IDs.
Empty masks may occur repeatedly. Nonempty masks cannot be used twice in
any disjoint solution. Python assertions must be enabled.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement
import argparse
import csv
import hashlib
import random
import re
from pathlib import Path


def _pivot_min_cost(masks, available, limit):
    """Return minimum cost for exactly k nonempty pairwise disjoint masks.

    masks: iterable (nonzero mask, cost) pairs, each distinct mask retained
    at its cheapest cost. No row identity can appear with two distinct masks.
    Only states of the available color set are memoized; chosen masks cannot
    be used again because each contains a deleted color.
    """
    masks = tuple(masks)
    inf = 10**9

    @lru_cache(None)
    def go(S):
        active = [(M, w) for M, w in masks if M & S == M]
        if not active:
            return (0,) + (inf,) * limit
        # Any color in the union is valid; choose least frequent for pruning.
        union = 0
        for M, _ in active:
            union |= M
        bits = [1 << i for i in range(union.bit_length()) if union >> i & 1]
        c = min(bits, key=lambda b: sum(bool(M & b) for M, _ in active))
        best = list(go(S ^ c))
        for M, w in active:
            if M & c:
                tail = go(S ^ M)
                for k in range(1, limit + 1):
                    best[k] = min(best[k], w + tail[k-1])
        return tuple(best)

    return go(available)


def capacity(row_masks, available):
    """Exact number of selectable distinct rows with disjoint omissions."""
    eligible = [M for M in row_masks if M & available == M]
    empty = eligible.count(0)
    single = 0
    for M in eligible:
        if M and not M & (M-1):
            single |= M
    available ^= single
    # Retain one representative of each inclusion-minimal nonempty mask.
    keep = []
    for M in sorted(set(eligible) - {0}, key=lambda q: (q.bit_count(), q)):
        if M & available == M and not any(K & M == K for K in keep):
            keep.append(M)
    limit = available.bit_count() // 2
    costs = _pivot_min_cost(((M, 0) for M in keep), available, limit)
    return empty + single.bit_count() + max(k for k, w in enumerate(costs) if w == 0)


def compulsory_feasible(rows, available, need):
    """Exact relaxation of an incomplete X-search state.

    Each distinct row has mandatory omitted colors M and a lower bound l on
    its total omissions. Ignore which additional colors are geometrically
    possible. Choosing need rows in this relaxed model is possible iff their
    M's are disjoint and their l's sum to at most popcount(available).
    """
    if need <= 0:
        return True
    budget = available.bit_count()
    empty, cheapest = [], {}
    for M, lower in rows:
        assert 0 <= M and M.bit_count() <= lower
        if M & available != M or lower > budget:
            continue
        if not M:
            empty.append(lower)
        else:
            cheapest[M] = min(cheapest.get(M, budget+1), lower)
    empty.sort()
    prefix = [0]
    for w in empty[:need]:
        prefix.append(prefix[-1] + w)
    # Cost-dominance of nonempty masks; a subset representative cannot be
    # another chosen row, since both would use one of its mandatory colors.
    keep = []
    for M, w in sorted(cheapest.items(), key=lambda q: (q[0].bit_count(), q[0])):
        if not any(K & M == K and v <= w for K, v in keep):
            keep.append((M, w))
    limit = min(need, budget)
    costs = _pivot_min_cost(keep, available, limit)
    return any(0 <= need-k < len(prefix) and w + prefix[need-k] <= budget
               for k, w in enumerate(costs))


def _literal_reference(masks, available):
    # Independent row-by-row 0/1 subset DP, preserving all row identities.
    dp = {0: 0}
    for M in masks:
        if M & available != M:
            continue
        nxt = dp.copy()
        for S, n in dp.items():
            if not S & M:
                nxt[S | M] = max(nxt.get(S | M, 0), n+1)
        dp = nxt
    return max(dp.values())


def _compulsory_reference(rows, available, need):
    # Independent row-by-row DP tracking all cardinalities and min total cost.
    dp = {(0, 0): 0}
    for M, lower in rows:
        if M & available != M:
            continue
        nxt = dp.copy()
        for (S, n), cost in dp.items():
            if n < need and not S & M:
                key = (S | M, n+1)
                nxt[key] = min(nxt.get(key, 10**9), cost+lower)
        dp = nxt
    return any(n == need and cost <= available.bit_count() for (_, n), cost in dp.items())


def self_test():
    count = 0
    # Exhaust every multiset of <=6 rows over three colors, every used-color set.
    for n in range(7):
        for masks in combinations_with_replacement(range(8), n):
            for S in range(8):
                assert capacity(masks, S) == _literal_reference(masks, S), (masks, S)
                count += 1
    rng = random.Random(633350)
    for _ in range(5000):
        q = rng.randrange(1, 8)
        masks = [rng.randrange(1 << q) for _ in range(rng.randrange(20))]
        S = rng.randrange(1 << q)
        assert capacity(masks, S) == _literal_reference(masks, S), (masks, S)
        rows = [(M, rng.randrange(M.bit_count(), q+1)) for M in masks]
        need = rng.randrange(len(rows)+2)
        assert compulsory_feasible(rows, S, need) == _compulsory_reference(rows, S, need), (rows, S, need)
        count += 1
    # The published sum-of-smallest lower bound can pass when forced labels
    # clash; this concrete abstract state is rejected by the new relaxation.
    rows = [(1, 1), (1, 1), (2, 1)]
    assert sum(sorted(l for _, l in rows)[:3]) <= 3
    assert not compulsory_feasible(rows, 7, 3)
    print(f"PACKING SELFTEST PASS {count} literal cases, 5000 compulsory cases", flush=True)


PRIMES = (53,59,61,67,71,73,79,83,89,97,101)


def shape_stats(p, B):
    w = Counter(min((b-a)%p, (a-b)%p) for i,a in enumerate(B) for b in B[i+1:])
    assert 0 not in w and sum(w.values()) == 105
    return len(w), max(w.values()), w[1]


def expected_keys(source):
    keys = set()
    for line in Path(source).read_text().splitlines():
        if not line:
            continue
        a = line.split()
        assert a[0] == "SURV" and len(a) == 20, line
        p, w, r, live = map(int, a[1:5]); B = tuple(sorted(map(int,a[5:])))
        assert p in PRIMES and len(B) == len(set(B)) == 15 and 0 <= B[0] <= B[-1] < p
        assert shape_stats(p,B) == (r,w,w), (p,B,w,r)
        assert 0 < live < 1<<12
        for m in range(15,27):
            if live >> (m-15) & 1:
                assert m+30 <= p and m <= p-m-11
                keys.add((p,m,B))
    return keys


CASE = re.compile(r"CASE (\d+) (\d+) B=((?:\d+,){15})(.*) found=0")


def returned_keys(receipt):
    counts = Counter()
    for line in Path(receipt).read_text().splitlines():
        match = CASE.fullmatch(line)
        assert match, f"Malformed or nonzero receipt: {line}"
        p,m = map(int,match.group(1,2))
        B = tuple(sorted(map(int,match.group(3).rstrip(',').split(','))))
        counts[p,m,B] += 1
    return counts


def key_audit(source, receipt, expected_count=None):
    expect = expected_keys(source)
    got = returned_keys(receipt)
    missing = expect - got.keys(); unexpected = got.keys() - expect
    duplicates = {k:n for k,n in got.items() if n != 1}
    assert not (missing or unexpected or duplicates), (len(missing),len(unexpected),len(duplicates))
    if expected_count is not None:
        assert len(expect) == expected_count, (len(expect),expected_count)
    h = hashlib.sha256()
    for p,m,B in sorted(expect):
        h.update(f"{p},{m},".encode() + ','.join(map(str,B)).encode() + b'\n')
    print(f"EXACT KEYS PASS count={len(expect)} sha256={h.hexdigest()}", flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--self-test', action='store_true')
    parser.add_argument('--keys', nargs=2, metavar=('SURVIVORS','RECEIPT'))
    parser.add_argument('--expected-count', type=int)
    args = parser.parse_args()
    if args.self_test:
        self_test()
    if args.keys:
        key_audit(*args.keys, args.expected_count)
    assert args.self_test or args.keys
