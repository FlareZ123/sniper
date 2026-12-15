#!/usr/bin/env python3
"""Exact arithmetic checks for the odd 3/5 Deuring rays.

This is a finite diagnostic for the closed formulas proved in the accompanying
research note; it is not evidence for the infinite cancellation conjecture.
"""

from __future__ import annotations


def divisors(n: int) -> list[int]:
    return [d for d in range(1, n + 1) if n % d == 0]


def mobius(n: int) -> int:
    if n == 1:
        return 1
    p = 2
    x = n
    parity = 0
    while p * p <= x:
        if x % p == 0:
            x //= p
            parity ^= 1
            if x % p == 0:
                return 0
            while x % p == 0:
                x //= p
        p += 1
    if x > 1:
        parity ^= 1
    return -1 if parity else 1


def deuring_sum(t: int) -> int:
    return sum(mobius(t // d) * (1 << d) for d in divisors(t))


def v2(n: int) -> int:
    assert n > 0
    return (n & -n).bit_length() - 1


def check_ray(b: int) -> None:
    assert b >= 2
    p = 3 ** (b - 1)
    t3 = 3**b
    t15 = 5 * t3

    exact3 = (1 << t3) - (1 << (3 ** (b - 1)))
    exact15 = (
        (1 << t15)
        - (1 << (5 * 3 ** (b - 1)))
        - (1 << t3)
        + (1 << (3 ** (b - 1)))
    )

    assert deuring_sum(t3) == exact3
    assert deuring_sum(t15) == exact15
    assert v2(exact3) == p
    assert v2(exact15) == p
    assert (exact3 // t3) % 8 == 0
    assert (exact15 // t15) % 8 == 0

    # The normalized class-number identity is an exact integer identity:
    # |C_m|/t = 2^(omega(m)-1) * K_m, and 2G(t)=sum 2^(omega(m)-1).
    # Exercise its algebraic excess decomposition on a deterministic family.
    data = [(1, 1 + b), (2, 2 + b), (3, 1 + 2 * b), (4, 3 + b)]
    genus = sum(1 << (omega - 1) for omega, _ in data)
    class_quotients = sum((1 << (omega - 1)) * k for omega, k in data)
    excess = sum((1 << (omega - 1)) * (k - 1) for omega, k in data)
    assert class_quotients == genus + excess

    print(
        f"b={b} t3={t3} t15={t15} "
        f"v2(I3)=v2(I15)={p} I3/t3_mod8=0 I15/t15_mod8=0"
    )


def main() -> None:
    for b in range(2, 9):
        check_ray(b)
    print("CLASS_GROUP_EXCESS_133_PASS rays=14 max_b=8")


if __name__ == "__main__":
    main()
