#!/usr/bin/env python3
"""Exact Paley-neighborhood regularity checks for primes p == 3 (mod 4)."""
from math import isqrt


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    return all(n % d for d in range(2, isqrt(n) + 1))


def check_prime(p: int) -> None:
    assert p % 4 == 3 and is_prime(p), p
    squares = {x * x % p for x in range(1, p)}
    nonsquares = set(range(1, p)) - squares
    r = (p - 1) // 2
    target = (p - 3) // 4
    assert len(squares) == len(nonsquares) == r
    for x in squares:
        degree = sum(((y - x) % p) in squares for y in squares if y != x)
        assert degree == target, (p, x, degree, target)
    for x in nonsquares:
        degree = sum(((y - x) % p) in squares for y in nonsquares if y != x)
        assert degree == target, (p, x, degree, target)
    print(f"p={p}: r={r}, both induced neighborhoods {target}-regular")


def main() -> None:
    ps = [p for p in range(3, 300, 4) if is_prime(p)]
    for p in ps:
        check_prime(p)
    print(f"PASS: {len(ps)} primes p <= 299, p == 3 (mod 4)")


if __name__ == "__main__":
    main()
