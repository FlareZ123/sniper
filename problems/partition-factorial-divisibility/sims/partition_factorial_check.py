#!/usr/bin/env python3
"""Finite exact checks for Kourovka Notebook Problem 21.89; requires SymPy."""
from __future__ import annotations
import argparse
from sympy import factorint


def partition_numbers(limit: int) -> list[int]:
    p = [0] * (limit + 1)
    p[0] = 1
    for n in range(1, limit + 1):
        total, k = 0, 1
        while True:
            g1 = k * (3 * k - 1) // 2
            if g1 > n:
                break
            sign = 1 if k % 2 else -1
            total += sign * p[n - g1]
            g2 = k * (3 * k + 1) // 2
            if g2 <= n:
                total += sign * p[n - g2]
            k += 1
        p[n] = total
    return p


def factorial_valuation(n: int, prime: int) -> int:
    total = 0
    while n:
        n //= prime
        total += n
    return total


def divides_factorial(m: int, n: int, factors: dict[int, int]) -> bool:
    return all(prime <= n and exponent <= factorial_valuation(n, prime)
               for prime, exponent in factors.items())


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-n", type=int, default=300)
    args = parser.parse_args()
    if args.max_n < 40:
        parser.error("--max-n must be at least 40")
    p = partition_numbers(args.max_n)
    rows = []
    for n in range(40, args.max_n + 1):
        factors = factorint(p[n])
        largest = max(factors)
        rows.append((n, p[n], largest, factors))
        if divides_factorial(p[n], n, factors):
            raise SystemExit(f"COUNTEREXAMPLE: n={n}, p(n)={p[n]}, factors={factors}")
    closest = min(rows, key=lambda row: row[2] - row[0])
    first = rows[0]
    print(f"checked n=40..{args.max_n}: {len(rows)} values; no p(n) divides n!")
    print(f"first: n={first[0]}, p(n)={first[1]}, factors={first[3]}")
    print(f"smallest gap: n={closest[0]}, P(p(n))={closest[2]}, gap={closest[2]-closest[0]}")
    print("all cases had P(p(n)) > n")


if __name__ == "__main__":
    main()
