#!/usr/bin/env python3
"""Independent exact regression for closed-form path thresholds and cycles.

No finite experiment is used as a premise of the general proofs.
"""
from itertools import permutations
from bisect import bisect_right


def greedy(r, q):
    m = 1 << (q - 2)
    assert r > m
    distances = []
    gaps = []
    while True:
        # B(L) is the prefix sum of the literal integer weights of offsets.
        prefix = [0]
        for i in range(1, m):
            prefix.append(prefix[-1] + (1 << bisect_right(distances, r-i)))
        largest = bisect_right(prefix, m-1)
        candidates = [L for L in range(largest, 0, -1)
                      if 1 + bisect_right(distances, r-L) <= q-1]
        if not candidates:
            return gaps
        L = candidates[0]
        distances = [L] + [L+d for d in distances if L+d <= r]
        gaps.append(L)
        assert len(gaps) <= m*r


def ceil_log2(n):
    return (n-1).bit_length()


def widths_for_order(n, order):
    rank = [0]*n
    for k, v in enumerate(order):
        rank[v] = k
    # Distinct weak endpoints are recorded by their first witnessing radius.
    maxwidth = [1]*n
    for v in range(n):
        first = [n]*n
        first[v] = 0
        for direction in (-1, 1):
            low = rank[v]
            for k in range(1, n):
                w = (v+direction*k) % n
                if rank[w] < low:
                    low = rank[w]
                    first[w] = min(first[w], k)
        hits = [0]*n
        for d in first:
            if d < n:
                hits[d] += 1
        count = 0
        for r in range(n):
            count += hits[r]
            maxwidth[r] = max(maxwidth[r], count)
    return maxwidth


def median_order(v):
    if not v:
        return []
    i = len(v)//2
    return [v[i]] + median_order(v[:i]) + median_order(v[i+1:])


def main():
    cases = 0
    for q in range(2, 12):
        m = 1 << (q-2)
        powers = [1 << j for j in range(q-3,-1,-1)]
        powers.insert(0,m)
        for e in range(m//2+1):
            r = 2*m-e
            expected = sorted(powers+([e] if e else []),reverse=True)
            actual = greedy(r,q)
            assert actual == expected, (q,r,actual,expected)
            assert 2*sum(actual)+2 == 8*m-2*r
            cases += 1
    print('Closed-form path trace checks:',cases,flush=True)
    cycle_cases = 0
    orders = 0
    for n in range(3,10):
        best = [n]*n
        for rest in permutations(range(1,n)):
            w = widths_for_order(n, (0,)+rest)
            best = [min(x,y) for x,y in zip(best,w)]
            orders += 1
        for r in range(1,n):
            # For each q with r > 2^(q-2), the two-arc obstruction is exact.
            for q in range(3, 7):
                m = 1 << (q-2)
                if r > m:
                    assert (best[r] <= q) == (n <= 2*m), (n,r,q,best[r])
                    cycle_cases += 1
            if r == 1:
                assert best[r] == 3
            if r == 2:
                assert best[r] == (3 if n == 3 or n%2 == 0 else 4)
    print('Exact cycle cases:',cycle_cases,'orders:',orders,flush=True)
    constructions = 0
    for n in range(3,51):
        order = [0]+median_order(list(range(1,n)))
        w = widths_for_order(n,order)
        for r in range(1,n):
            assert w[r] <= 1+ceil_log2(n),(n,r)
            constructions += 1
    print('Direct cycle upper-order checks:',constructions,flush=True)


if __name__ == '__main__':
    main()
