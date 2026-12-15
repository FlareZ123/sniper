#!/usr/bin/env python3
"""Exact parameter checks for the two-residue laminar refinement (Agent 127)."""
from math import isqrt


def primes_up_to(n: int) -> list[int]:
    sieve = bytearray(b"\\x01") * (n + 1)
    sieve[:2] = b"\\x00\\x00"
    for p in range(2, isqrt(n) + 1):
        if sieve[p]:
            sieve[p * p : n + 1 : p] = b"\\x00" * (((n - p * p) // p) + 1)
    return [p for p in range(3, n + 1, 2) if sieve[p]]


def ceil_log2(p: int) -> int:
    return (p - 1).bit_length()


def check_parameters(p: int, a: int) -> tuple[int, int, int]:
    assert p >= 1000 and p % 2 == 1
    q = p**a
    H, b = q // 2, q // 10
    L = ceil_log2(p)
    denominator = 20 * L if a == 1 else 50
    limit = q * p // denominator
    n = limit - ((limit - H) % q)
    k = q - 1

    assert n % q == H
    assert n >= k and b > 0
    low_h, high_h = H - b + 1, H
    assert 5 * low_h >= 2 * q
    assert 2 * high_h <= q

    # The two selected subtree-size residues are q-1 and h+1.
    # Leaf sizes and one-child residuals are all at least 2q/5.
    delta = min(q - 1, low_h + 1, low_h + 2, q - high_h - 2)
    assert 5 * delta >= 2 * q

    # c <= 2n/delta <= 5n/q <= p/10.
    assert 50 * n <= p * q

    # U_(n-b)/G_n <= (n/k) * exp(-k*b/n) < 1.
    if a == 1:
        assert 19 * L * n <= p * k
        assert 5 * k * b >= 9 * L * n
        # exp(9L/5) > 2^(9L/5) >= p^(9/5),
        # so the prefactor p/(19L) is dominated.
    else:
        assert 49 * n <= p * k
        assert k * b >= 4 * p * n
        # exp(4p) > 2^(4p) > p^4, so the ratio is < p^(-3)/49.
    return n, b, delta


def main() -> None:
    cases = 0
    for p in primes_up_to(20_000):
        if p < 1000:
            continue
        for a in range(1, 7):
            check_parameters(p, a)
            cases += 1
    print(f"PASS: {cases} exact prime-power parameter cases (1000 <= p <= 20000, 1 <= a <= 6)")


if __name__ == "__main__":
    main()
