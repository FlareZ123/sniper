#!/usr/bin/env python3
"""Exact enumeration and independent closed-form checks for the width-6/B=32 path-signature universe.

A path record is (unordered endpoints, set of live internal labels, total edge length).
A signature is an unordered vertex-disjoint collection of at most three such records,
with total sum(length+2) <= 32. This script proves no graph theorem.
"""
from __future__ import annotations
from itertools import combinations, combinations_with_replacement
from math import comb, factorial, prod

W, B = 6, 32


def pcode(path):
    a, b, internal, length = path
    if a > b:
        a, b = b, a
    return length | (internal << 6) | (a << 12) | (b << 15)


def path_records():
    out = []
    for a, b in combinations(range(W), 2):
        available = [x for x in range(W) if x not in (a, b)]
        for r in range(len(available) + 1):
            for I in combinations(available, r):
                mask = sum(1 << x for x in I)
                for length in range(r + 1, B - 1):
                    out.append((a, b, mask, length))
    assert len(out) == 6720
    assert len({pcode(p) for p in out}) == len(out)
    return out


def perfect_matchings(items):
    items = tuple(items)
    if not items:
        yield ()
        return
    a = items[0]
    for j in range(1, len(items)):
        b = items[j]
        rest = items[1:j] + items[j + 1:]
        for tail in perfect_matchings(rest):
            yield ((a, b),) + tail


def signatures():
    paths = path_records()
    sigs = {(): 0}
    by_k = [1, 0, 0, 0]
    for p in paths:
        sig = (pcode(p),)
        sigs[sig] = 1
        by_k[1] += 1
    for i, p in enumerate(paths):
        used_p = p[2] | (1 << p[0]) | (1 << p[1])
        for q in paths[i + 1:]:
            used_q = q[2] | (1 << q[0]) | (1 << q[1])
            if used_p & used_q or p[3] + q[3] + 4 > B:
                continue
            sig = tuple(sorted((pcode(p), pcode(q))))
            assert sig not in sigs
            sigs[sig] = 2
            by_k[2] += 1

    # Three components force a perfect matching of all six labels.
    triples = 0
    for matching in perfect_matchings(range(W)):
        for x in range(24):
            for y in range(24 - x):
                for z in range(24 - x - y):
                    lengths = (1 + x, 1 + y, 1 + z)
                    records = tuple(sorted(
                        pcode((a, b, 0, length))
                        for (a, b), length in zip(matching, lengths)
                    ))
                    assert sum(length + 2 for length in lengths) <= B
                    assert records not in sigs
                    sigs[records] = 3
                    triples += 1
    by_k[3] = triples
    assert len(sigs) == sum(by_k) == 184411
    return sigs, by_k


def compositions(total, k, minimum=2):
    if k == 0:
        if total == 0:
            yield ()
        return
    for first in range(minimum, total - minimum * (k - 1) + 1):
        for tail in compositions(total - first, k - 1, minimum):
            yield (first,) + tail


def closed_form_counts():
    counts = []
    for k in range(1, 4):
        total = 0
        for S in range(2 * k, W + 1):
            for sizes in compositions(S, k):
                ordered_used = factorial(W) // (
                    factorial(W - S) * prod(factorial(s) for s in sizes)
                )
                endpoint_choices = prod(comb(s, 2) for s in sizes)
                length_choices = comb(B - S, k)
                numerator = ordered_used * endpoint_choices * length_choices
                assert numerator % factorial(k) == 0
                total += numerator // factorial(k)
        counts.append(total)
    return counts


def bucket_formula(e, i, k):
    pairings = factorial(2 * k) // (2 ** k * factorial(k))
    total = 0
    for j in range(min(i, 2 * k) + 1):
        endpoints = comb(i, j) * comb(e - i, 2 * k - j)
        inner = 0
        for r in range(i - j + 1):
            inner += (
                comb(i - j, r) * (k ** r) * comb(B - 2 * k - r, k)
            )
        total += endpoints * inner
    return pairings * total


def compatible(sig, deficits):
    for record in sig:
        internal = (record >> 6) & 63
        a = (record >> 12) & 7
        b = (record >> 15) & 7
        if deficits[a] > 2 or deficits[b] > 2:
            return False
        for v in range(W):
            if (internal >> v) & 1 and deficits[v] > 1:
                return False
    return True


def main():
    sigs, by_k = signatures()
    closed = closed_form_counts()
    assert by_k[1:] == closed == [6720, 138690, 39000]

    # Independently check all 84 sorted deficit buckets against the formula.
    buckets = list(combinations_with_replacement(range(4), W))
    assert len(buckets) == 84
    compatible_counts = [0, 0, 0, 0]
    for d in buckets:
        e = sum(x <= 2 for x in d)
        i = sum(x <= 1 for x in d)
        for k in range(1, 4):
            predicted = bucket_formula(e, i, k) if e >= 2 * k else 0
            observed = sum(
                1 for sig, n in sigs.items()
                if n == k and compatible(sig, d)
            )
            assert observed == predicted, (d, k, observed, predicted)
            if predicted:
                compatible_counts[k] += 1
    assert compatible_counts[1:] == [80, 64, 28]

    triples = [s for s, n in sigs.items() if n == 3]
    assert len(triples) == 39000
    assert all(all(((p >> 6) & 63) == 0 for p in s) for s in triples)
    print("width=6 budget=32")
    print("signature counts by components:", by_k)
    print("total signatures:", len(sigs))
    print("sorted deficit buckets:", len(buckets))
    print("endpoint-compatible buckets k=1,2,3:", compatible_counts[1:])
    print("three-component max total path length:", max(sum(p & 63 for p in s) for s in triples))
    print("PASS: enumeration, closed forms, all 84 bucket counts, and matching constraint")


if __name__ == "__main__":
    main()
