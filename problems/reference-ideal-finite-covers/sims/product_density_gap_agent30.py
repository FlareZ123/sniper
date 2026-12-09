#!/usr/bin/env python3
"""Finite diagnostics for the sharp physical product density-gap examples.

Uses only exact integer comparisons and finite transitive closures. The
infinite-poset proof does not depend on these tests.
"""
from itertools import product
from fractions import Fraction


def model(k, n, kind, half, extras):
    lengths = [2 * half + 1] * k + [n] * kind + [n - 1] * extras
    labels = []
    size = 0
    for length in lengths:
        labels.append(list(range(size, size + length)))
        size += length
    reach = [0] * size
    for label in labels:
        for u, v in zip(label, label[1:]):
            reach[u] |= 1 << v
    a, b = labels[0][half], labels[1][half]
    if kind == 0:
        reach[a] |= 1 << b
    elif kind == 1:
        p = labels[k]
        reach[p[0]] |= (1 << a) | (1 << b)
        reach[a] |= 1 << p[-1]
    else:
        p, q = labels[k:k + 2]
        reach[p[0]] |= (1 << a) | (1 << q[-1])
        reach[a] |= 1 << p[-1]
        reach[q[0]] |= 1 << b
        reach[b] |= 1 << q[-1]
    for t in range(size):
        for i in range(size):
            if reach[i] >> t & 1:
                reach[i] |= reach[t]
    assert all(not (reach[i] >> i & 1) for i in range(size))
    return labels, reach


def ideals_and_sectors(k, n, kind, half, extras):
    labels, reach = model(k, n, kind, half, extras)
    num = den = 0
    for cuts in product(*[(0, len(label)) if i < k else range(len(label) + 1)
                          for i, label in enumerate(labels)]):
        # Avoid the bounded window around the bridge anchor index. On either
        # sign, all allowed finite cuts are independent of the depth.
        included = sum(1 << x for label, c in zip(labels, cuts) for x in label[:c])
        excluded = sum(1 << x for label, c in zip(labels, cuts) for x in label[c:])
        valid = all(not (reach[x] & included)
                    for x in range(len(reach)) if excluded >> x & 1)
        positive = [c > 0 for c in cuts[:k]]
        if kind == 0:
            expected = positive[0] or not positive[1]
        elif kind == 1:
            p = cuts[k]
            expected = ((1 <= p <= n) if positive[0] else (0 <= p < n))
            expected &= not (p == 0 and positive[1])
        else:
            p, q = cuts[k:k + 2]
            expected = ((1 <= p <= n) if positive[0] else (0 <= p < n))
            expected &= ((1 <= q <= n) if positive[1] else (0 <= q < n))
            expected &= not (p == 0 and q == n)
        assert valid == expected, (k, n, kind, cuts)
        num += valid
        den += 1
    baseline = 2 ** k * n ** (kind + extras)
    wanted = 1 - Fraction(1, 4 * n ** kind)
    assert Fraction(num, baseline) == wanted
    return den


def thick_rank(k, n, kind, half, extras):
    labels, reach = model(k, n, kind, half, extras)
    size = len(reach)
    comp = [(1 << i) | reach[i] | sum(1 << j for j in range(size)
            if reach[j] >> i & 1) for i in range(size)]
    lm = [0] * size
    for l, label in enumerate(labels):
        for i in label:
            lm[i] = 1 << l
    chains = []

    def generate(last, left, mask, forbidden, labelmask):
        if not left:
            chains.append((mask, forbidden, labelmask))
            return
        available = ((1 << size) - 1) if last is None else reach[last]
        while available:
            bit = available & -available
            available ^= bit
            i = bit.bit_length() - 1
            generate(i, left - 1, mask | bit, forbidden | comp[i], labelmask | lm[i])

    generate(None, n, 0, 0, 0)

    def exists(start, left, forbidden, labelmask):
        if left == 0:
            return True
        if len(labels) - labelmask.bit_count() < left:
            return False
        for pos in range(start, len(chains)):
            mask, bad, used = chains[pos]
            if not (forbidden & mask or labelmask & used):
                if exists(pos + 1, left - 1, forbidden | bad, labelmask | used):
                    return True
        return False

    assert exists(0, k, 0, 0)
    assert not exists(0, k + 1, 0, 0), (k, n, kind, half, extras)
    return len(chains)


def main():
    sector_checks = chain_checks = rank_cases = 0
    for k in range(2, 6):
        for n in range(2, 13):
            for kind in (0, 1, 2):
                if kind == 2 and n == 2:
                    continue
                for extras in (0, 1):
                    sector_checks += ideals_and_sectors(k, n, kind, 2, extras)
    for k in (2, 3):
        for n in range(2, 5 if k == 2 else 4):
            for kind in (0, 1, 2):
                if kind == 2 and n == 2:
                    continue
                chain_checks += thick_rank(k, n, kind, n if kind == 0 else (n + 1) // 2, 0)
                rank_cases += 1
    print(f"PASS: {sector_checks:,} exact sector/cut checks; {rank_cases} thick-rank cases with {chain_checks:,} enumerated N-chains")


if __name__ == "__main__":
    main()
