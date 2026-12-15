#!/usr/bin/env python3
"""Exact parameter checks for the two-residue laminar refinement (Agent 127)."""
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


def check_parameters(p: int, a: int) -> tuple[int, int, int]:
    assert p >= 1000 and p % 2 == 1
    q = p**a
    H = q // 2
    L = ceil_log2(p)
    if a == 1:
        assert L >= 50
        b, denominator = (2 * q) // 5, 4 * L
    else:
        b, denominator = q // 10, 50
    limit = q * p // denominator
    n = limit - ((limit - H) % q)
    k = q - 1

    assert n % q == H
    assert n >= k and b > 0
    low_h, high_h = H - b + 1, H
    assert (10 * low_h >= q) if a == 1 else (5 * low_h >= 2 * q)
    assert 2 * high_h <= q

    # The two selected subtree-size residues are q-1 and h+1.
    delta = min(q - 1, low_h + 1, low_h + 2, q - high_h - 2)
    assert (10 * delta >= q) if a == 1 else (5 * delta >= 2 * q)

    # c <= 2n/delta; the cap on n_* gives c <= p/10.
    assert (200 * n <= p * q) if a == 1 else (50 * n <= p * q)

    # U_(n-b)/G_n <= (n/k) * exp(-k*b/n) < 1.
    if a == 1:
        assert 3 * L * n <= p * k
        assert 2 * k * b >= 3 * L * n
        # exp(3L/2) > 2^(3L/2) >= p^(3/2), dominating p/(3L).
    else:
        assert 49 * n <= p * k
        assert k * b >= 4 * p * n
        # exp(4p) > 2^(4p) > p^4, so the ratio is < p^(-3)/49.
    return n, b, delta


def main() -> None:
    cases = 0
    # These odd inputs exercise the prime branch's numerical inequalities;
    # primality is irrelevant to this parameter-only regression.
    for p in (2**50 + 1, 2**51 + 1, 2**60 + 1, 2**100 + 1, 2**120 + 1):
        check_parameters(p, 1)
        cases += 1
    # Higher prime powers are tested at actual odd primes.
    for p in primes_up_to(20_000):
        if p < 1000:
            continue
        for a in range(2, 7):
            check_parameters(p, a)
            cases += 1
    print(f"PASS: {cases} exact parameter cases (5 large odd prime-branch inputs; p<=20000, 2<=a<=6 prime powers)")


if __name__ == "__main__":
    main()
