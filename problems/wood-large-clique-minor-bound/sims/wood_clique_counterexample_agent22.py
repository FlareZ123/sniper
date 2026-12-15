#!/usr/bin/env python3
"""Exact certificate for a stronger obstruction to Wood's Conjecture 20."""
from math import comb


def clique_count(t: int, m: int, k: int) -> int:
    if not (t >= 3 and 0 <= m and 3 * m <= t - 2):
        raise ValueError("invalid multipartite parameters")
    s, u = 2 * m + 1, t - 2 - 3 * m
    lo, hi = max(0, k - u), min(k, s)
    if lo > hi:
        return 0
    term = (2**lo) * comb(s, lo) * comb(u, k - lo)
    total = term
    for j in range(lo, hi):
        numerator = 2 * (s - j) * (k - j)
        denominator = (j + 1) * (u - k + j + 1)
        term, remainder = divmod(term * numerator, denominator)
        assert remainder == 0
        total += term
    return total


def test_small_recurrence() -> None:
    for t in range(5, 15):
        for m in range((t - 2) // 3 + 1):
            s, u = 2 * m + 1, t - 2 - 3 * m
            for k in range(t + m + 1):
                direct = sum(2**j * comb(s, j) * comb(u, k-j)
                             for j in range(max(0, k-u), min(k, s)+1))
                assert clique_count(t, m, k) == direct


def main() -> None:
    test_small_recurrence()
    t, m, k = 50_000, 2_500, 30_000
    n, s, u = t + m, 2 * m + 1, t - 2 - 3 * m
    c = s + u
    # Wood's complete-multipartite criterion: Hadwiger number t-1.
    assert n + c == 2 * t - 1
    assert min((n + c) // 2, n - 2 + 1) == t - 1
    assert u >= 0
    count = clique_count(t, m, k)
    bound_slope = comb(t - 2, k - 1)
    assert count > n * bound_slope
    assert k * count > bound_slope * (k*n - (k-1)*(t-1))
    print(f"PASS: H({t},{m}) is K_{t}-minor-free")
    print(f"parts: {s} of size 2, {u} of size 1; vertices={n}")
    print(f"k={k}; exact clique-count summands={min(k,s)-max(0,k-u)+1}")
    print(f"bit_length(clique_count)={count.bit_length()}")
    print(f"bit_length(n*binom(t-2,k-1))={(n*bound_slope).bit_length()}")
    print("PASS: exact integer inequality strictly violates Conjecture 20")


if __name__ == "__main__":
    main()
