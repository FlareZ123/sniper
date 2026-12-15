#!/usr/bin/env python3
"""Exact finite stress test for Agent 108's rolling Pascal collapse.

For arbitrary deterministic integer-valued kernels K, verify the defining
binomial convolution U and its two-branch recurrence. This isolates the
Pascal reindexing from the Stirling-specific kernel recurrence.
"""
from functools import lru_cache
from hashlib import sha256
from math import comb

BOUND = 20
SEEDS = (108, 1729, 65537)


def make_kernel(seed):
    @lru_cache(maxsize=None)
    def kernel(a, c, r):
        if a < 2 * r:
            return 0
        payload = f"{seed}:{a}:{c}:{r}".encode("ascii")
        return int.from_bytes(sha256(payload).digest()[:16], "big") + 1
    return kernel


def odd_fall(b, t):
    if t < 0 or 2 * t > b:
        return 0
    value = 1
    for i in range(t):
        value *= b - 2 * i - 1
    return value


def check_seed(seed):
    kernel = make_kernel(seed)

    @lru_cache(maxsize=None)
    def U(a, b, r, k):
        if min(a, b, r, k) < 0 or a < 2 * r:
            return 0
        total = 0
        for e in range(min(k, r) + 1):
            t = k - e
            if 2 * t <= b:
                total += (comb(k, e) * odd_fall(b, t)
                          * kernel(a - 2 * e, b - 2 * t, r - e))
        return total

    checked = 0
    for a in range(BOUND + 1):
        for b in range(BOUND + 1):
            for r in range(BOUND + 1):
                assert U(a, b, r, 0) == kernel(a, b, r)
                for k in range(1, BOUND + 1):
                    left = U(a, b, r, k)
                    external = U(a - 2, b, r - 1, k - 1) if a >= 2 and r >= 1 else 0
                    local = (b - 1) * U(a, b - 2, r, k - 1) if b >= 2 else 0
                    assert left == external + local, (
                        seed, a, b, r, k, left, external, local
                    )
                    checked += 1

    # The odd-fall recurrence is also checked independently at every index.
    for b in range(BOUND + 1):
        for t in range(1, BOUND + 1):
            if 2 * t <= b:
                assert odd_fall(b, t) == (b - 1) * odd_fall(b - 2, t - 1)
    return checked, U.cache_info().currsize


def main():
    total = 0
    for seed in SEEDS:
        checked, cached = check_seed(seed)
        total += checked
        print(f"PASS seed={seed} recurrence_cases={checked} cached_U={cached}")
    print(f"PASS total={total} exact Pascal-collapse cases, bound={BOUND}")


if __name__ == "__main__":
    main()
