#!/usr/bin/env python3
"""Exact parameter regression for the digit-block Lucas/laminar family."""
from math import isqrt


def primes_up_to(n: int) -> list[int]:
    sieve = bytearray([1]) * (n + 1)
    sieve[:2] = bytes([0, 0])
    for p in range(2, isqrt(n) + 1):
        if sieve[p]:
            sieve[p * p : n + 1 : p] = bytes([0]) * (((n - p * p) // p) + 1)
    return [p for p in range(3, n + 1, 2) if sieve[p]]


def ceil_log2(p: int) -> int:
    return (p - 1).bit_length()


def check(p: int, a: int, m: int) -> None:
    assert p >= 1000 and p % 2 == 1 and a >= 2
    Q = p ** (a - 1)
    t, H, b = p // 50 - 1, Q // 2, Q // 10
    k, n = m * Q - 1, t * Q + H
    assert m % 2 == 1 and 3 <= m <= t
    assert n >= k and n < p * Q // 50 + 1
    assert Q >= 120

    low_h, high_h = H - b + 1, H
    assert 5 * low_h >= 2 * Q
    assert 2 * high_h <= Q
    delta = min(Q - 1, low_h + 1, low_h + 2, Q - high_h - 2)
    assert 5 * delta >= 2 * Q

    # c <= 5n/Q <= p/10.
    assert 50 * n <= p * Q

    # n/k <= p/(50(m-1)) and kb/n >= 4(m-1)Q/p.
    assert 50 * (m - 1) * n <= p * k
    assert p * k * b >= 4 * (m - 1) * Q * n

    if a == 2:
        assert m >= ceil_log2(p)
    else:
        assert Q >= p * p and m >= 3


def main() -> None:
    cases = 0
    for p in primes_up_to(20_000):
        if p < 1000:
            continue
        for a in range(2, 7):
            t = p // 50 - 1
            if a == 2:
                m = ceil_log2(p)
                if m % 2 == 0:
                    m += 1
                if m <= t:
                    check(p, a, m)
                    cases += 1
            else:
                for m in range(3, t + 1, 2):
                    check(p, a, m)
                    cases += 1
    print(f"PASS: {cases} exact digit-block parameter cases (1000 <= p <= 20000, 2 <= a <= 6)")


if __name__ == "__main__":
    main()
