#!/usr/bin/env python3
"""Exact regression for the fixed-divisor even-dyadic shell theorem.

For M=T^2 with T=2^k, a fixed odd divisor a contributes:
  * exactly one second-shell point v=T-a once T>2a and 2T-1>a^2;
  * a first-shell parity determined by roots of x^2=T^2 (mod a)
    in the interval [(a+1)/2, T-(a+1)/2].
For a>1 that parity is periodic in k with period ord_a(2).
"""
from math import isqrt


def multiplicative_order_two(a):
    if a == 1:
        return None
    x = 2 % a
    for order in range(1, a * a + 1):
        if x == 1:
            return order
        x = (2 * x) % a
    raise AssertionError(f"failed to find ord_{a}(2)")


def first_shell_direct(a, k):
    T = 1 << k
    if 4 * T <= a * a + 1:
        raise ValueError("first-shell interval threshold not reached")
    lo = (a + 1) // 2
    hi = T - lo
    first_odd = lo if lo % 2 else lo + 1
    return sum(
        1 for v in range(first_odd, hi + 1, 2)
        if (T * T - v * v) % a == 0
    ) % 2


def first_shell_root_formula(a, k):
    T = 1 << k
    lo = (a + 1) // 2
    hi = T - lo
    modulus = 2 * a
    roots = [
        s for s in range(modulus)
        if s % 2 == 1 and (s * s - T * T) % a == 0
    ]
    # Count each odd residue class in the closed interval [lo, hi].
    return sum(
        (hi - s) // modulus - (lo - 1 - s) // modulus
        for s in roots
    ) % 2


def second_shell_values_for_a(a, k):
    T = 1 << k
    M = T * T
    values = []
    for v in range(1, isqrt(M - 1) + 1, 2):
        second = (
            v * v + 2 * a * v < M
            and v * v + 2 * a * a <= M + 2 * a * v
            and M < v * v + 2 * a * a + 2 * a * v
        )
        if second and (M - v * v) % a == 0:
            values.append(v)
    return values


def check_fixed_divisor_theorem():
    for a in range(1, 64, 2):
        k0 = 3
        while (1 << k0) <= max(2 * a, (a * a + 1) // 2 + 1):
            k0 += 1
        for k in range(k0, k0 + 3):
            T = 1 << k
            assert first_shell_direct(a, k) == first_shell_root_formula(a, k), (a, k)
            assert second_shell_values_for_a(a, k) == [T - a], (
                a, k, second_shell_values_for_a(a, k), T - a
            )
        if a == 1:
            assert all(first_shell_direct(a, k) == 0 for k in range(k0, k0 + 3))
        else:
            period = multiplicative_order_two(a)
            for k in range(k0, k0 + 3):
                assert first_shell_root_formula(a, k) == first_shell_root_formula(
                    a, k + period
                ), (a, k, period)


def check_growing_small_divisor_range():
    # For every odd a^2 <= 2T-1 and T >= 8, the second shell has
    # exactly the one point v=T-a.
    for k in range(3, 10):
        T = 1 << k
        for a in range(1, isqrt(2 * T - 1) + 1, 2):
            assert second_shell_values_for_a(a, k) == [T - a], (
                k, a, second_shell_values_for_a(a, k), T - a
            )


def main():
    check_fixed_divisor_theorem()
    check_growing_small_divisor_range()
    print("PASS: fixed-divisor first-shell formula and eventual periods")
    print("PASS: exactly one second-shell point for every odd a^2 <= 2T-1")
    print("Scope: exact finite regressions; the moving large-divisor tail remains open.")


if __name__ == "__main__":
    main()
