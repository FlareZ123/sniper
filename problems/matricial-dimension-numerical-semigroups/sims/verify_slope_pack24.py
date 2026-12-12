#!/usr/bin/env python3
"""Exact ordered slope-packing certificate for Example II 4.6."""
from functools import lru_cache

F = 389
S = {0}
for n in range(1, F + 1):
    if any(n - g in S for g in (39, 40, 47)):
        S.add(n)
assert F not in S
S.remove(0)

@lru_cache(None)
def place(a, k, b):
    """Earliest possible final exponent of a residue-AP basis after a."""
    if a >= F:
        return F
    assert k > 0 and k % b == 0
    length = k // b
    end = a
    for r in range(b):
        n = a + 1 + (r - a - 1) % b
        while n + (length - 1) * b < F:
            if all(n + i * b in S for i in range(length)):
                end = max(end, n + (length - 1) * b)
                break
            n += b
        else:
            return F
    return end

# Worst greedy end among all ordered profiles of total size n, block cap 23.
D = [0]
for n in range(1, 37):
    D.append(max(place(D[n-k], k, b)
                 for k in range(1, min(23, n) + 1)
                 for b in range(1, k + 1) if k % b == 0))
assert D == [0,39,40,80,120,160,200,240,280,281,282,283,284,285,286,287,
             327,328,329,330,331,332,333,334,358,359,360,361,362,363,364,
             365,366,367,368,369,370]
assert max(D) < F

@lru_cache(None)
def tail(a, n):
    if n == 0:
        return a
    return max(tail(place(a, k, b), n-k)
               for k in range(1, n+1)
               for b in range(1, k+1) if k % b == 0)

# A unique large group, with l roots before and r roots after it.
# Map each potentially failing (k,b) to the minimum necessary r.
thresholds = {(24,1):8,(24,2):9,(24,3):8,
              (25,1):7,(25,5):7,(26,1):7,(26,2):7,
              (27,1):7,(27,3):7,(28,1):7,(28,2):7,(29,1):7,
              (32,1):0,(32,2):0,(32,4):0,(32,8):0,
              (33,1):0,(33,3):0,(34,1):0,(34,2):0,(35,1):0,
              (36,1):0,(36,2):0,(36,3):0,(36,4):0}
failures = {}
for k in range(24,37):
    for b in range(1,k+1):
        if k % b:
            continue
        for l in range(37-k):
            for r in range(37-k-l):
                bad = tail(place(D[l],k,b),r) >= F
                expected = (k,b) in thresholds and r >= thresholds[k,b]
                assert bad == expected, (k,b,l,r,bad,expected)
                if bad:
                    failures[(k,b)] = min(r, failures.get((k,b),r))
assert failures == thresholds
print('PASS: all ordered profiles of size <= 36; exact packing-failure threshold table')
print('D:', D)
print('thresholds:', thresholds)
