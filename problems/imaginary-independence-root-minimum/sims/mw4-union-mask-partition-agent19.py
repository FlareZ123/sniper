#!/usr/bin/env python3
"""Exhaustive integer-partition check for the MW4 union/join mask lemma."""


def partitions(n, maximum=None):
    if n == 0:
        yield ()
        return
    if maximum is None:
        maximum = n
    for first in range(min(n, maximum), 0, -1):
        for tail in partitions(n - first, first):
            yield (first,) + tail


def subset_sums(parts):
    sums = {0}
    for part in parts:
        sums |= {s + part for s in tuple(sums)}
    return sums


def small_split(parts, cutoff):
    n = sum(parts)
    if len(parts) < 2:
        return False
    if n <= cutoff:
        return True
    if max(parts) > cutoff:
        # The oversized component is unique; all other children form a small group.
        return parts.count(max(parts)) == 1 and n - max(parts) <= cutoff
    return any(n - cutoff <= s <= cutoff for s in subset_sums(parts))


checked = 0
for n in range(19, 29):
    for parts in partitions(n):
        if len(parts) < 2:
            continue
        checked += 1
        assert small_split(parts, 18), (n, parts)
print(f"PASS: cutoff 18 admits a valid two-block split for all {checked} partitions of orders 19..28.")

bad = (10, 8, 8)
assert not small_split(bad, 13)
first_bad = next(parts for parts in partitions(26)
                 if len(parts) >= 2 and not small_split(parts, 13))
assert first_bad == (12, 12, 2), first_bad
print("COUNTEREXAMPLE for cutoff 13, budget 26:", bad)
print("Another counterexample in descending partition order:", first_bad)
print("Neither has a submultiset of size 13, so two groups of size <=13 are impossible.")
