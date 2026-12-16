#!/usr/bin/env python3
"""Exact diagnostics for binary-double-root-agent143.md; no unbounded claim."""

def even_high_bits(n):
    n >>= 2
    count = 0
    while n:
        count += n & 1
        n >>= 2
    return count


def check(limit=1_000_000):
    values = [0] * (limit + 1)
    values[1] = 1
    zeros = []
    prefix = 0
    for n in range(1, limit + 1):
        if n >= 2:
            values[n] = values[n - 1] - values[n // 2]
        a = values[n]
        if not a:
            zeros.append(n)
        t = (n & -n).bit_length() - 1
        u = n >> t
        tau = -1 if u.bit_count() & 1 else 1
        assert (a - (t - 1) * tau) % 4 == 0, (n, "mod4")
        if t % 4 == 1:
            assert (a - 4 * (t // 4 + (u >> 2).bit_count())) % 8 == 0, (n, "mod8")
        prefix += a
        if n <= 10_000:
            assert (prefix - (n.bit_count() & 1) + 2 * even_high_bits(n)) % 4 == 0, (n, "prefix")
    assert zeros == [2, 6, 42]
    assert values[1806] == 479354472128
    for n in zeros:
        assert values[n - 1] == values[n // 2] != 0
        assert values[n + 1] == -values[n // 2]
    print({"scan_limit": limit, "zeros": zeros,
           "a1806": values[1806],
           "max_absolute_bit_length": max(abs(a).bit_length() for a in values),
           "mod4_checks": limit, "mod8_and_prefix_checks": "PASS",
           "classification_beyond_scan": "UNPROVED"})


if __name__ == "__main__":
    check()
