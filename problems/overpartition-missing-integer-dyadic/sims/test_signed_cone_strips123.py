#!/usr/bin/env python3
"""Independent exact regression for the signed-cone divisor-strip identity."""
from math import isqrt


def divisors(n):
    out = []
    for a in range(1, isqrt(n) + 1):
        if n % a == 0:
            out.append((a, n // a))
    return out


def literal_signed_count(m):
    """Count the original signed, ordered odd triples exactly."""
    M = 1 << m
    total = 0
    for v in range(1, isqrt(M - 1) + 1, 2):
        N = M - v * v
        for a, b in divisors(N):
            if a & 1 and b & 1:
                total += 0 < 2 * v + a < 2 * b
                total += 0 < -2 * v + a < 2 * b
                if a != b:
                    total += 0 < 2 * v + b < 2 * a
                    total += 0 < -2 * v + b < 2 * a
    return total


def divisor_strip_count(m):
    """Count the two reduced strips on strict unordered factor pairs."""
    M = 1 << m
    total = 0
    for v in range(1, isqrt(M - 1) + 1, 2):
        N = M - v * v
        for a, b in divisors(N):
            if a == b:
                continue
            first = a <= 2 * v and 2 * v + a < 2 * b
            second = (
                2 * v < b
                and 2 * a <= b + 2 * v
                and b < 2 * a + 2 * v
            )
            total += first + second
    return total


def single_divisor_shell_count(m):
    """Count the same parity using all divisors and quadratic M-windows."""
    M = 1 << m
    total = 0
    for v in range(1, isqrt(M - 1) + 1, 2):
        N = M - v * v
        for small, large in divisors(N):
            for a in {small, large}:
                first = a <= 2 * v and 2 * M > 2 * v * v + 2 * a * v + a * a
                second = (
                    v * v + 2 * a * v < M
                    and v * v + 2 * a * a <= M + 2 * a * v
                    and M < v * v + 2 * a * v + 2 * a * a
                )
                total += first + second
    return total


def check_local_identity():
    for v in range(1, 20):
        for a in range(1, 48):
            for b in range(a, 64):
                original = (
                    (2 * v + a < 2 * b)
                    + (2 * v < a and a < 2 * b + 2 * v)
                    + (2 * v + b < 2 * a)
                    + (2 * v < b and b < 2 * a + 2 * v)
                )
                reduced = (
                    (a <= 2 * v and 2 * v + a < 2 * b)
                    + (
                        2 * v < b
                        and 2 * a <= b + 2 * v
                        and b < 2 * a + 2 * v
                    )
                )
                assert original % 2 == reduced % 2, (v, a, b, original, reduced)



def check_shell_windows():
    for v in range(1, 32):
        for a in range(1, 48):
            upper = v * v + 2 * a * v + 2 * a * a
            if a <= 2 * v:
                lower = v * v + 2 * a * v
                assert 5 * upper <= 13 * lower
            else:
                lower = v * v + 2 * a * a - 2 * a * v
                assert 5 * upper <= 13 * lower
            for M in range(1, 1000):
                shell = (
                    v * v + 2 * a * v < M
                    and v * v + 2 * a * a <= M + 2 * a * v
                    and M < upper
                )
                window = (
                    lower < M < upper
                    if a <= 2 * v
                    else lower <= M < upper
                )
                assert shell == window, (v, a, M, shell, window)

def main():
    check_local_identity()
    check_shell_windows()
    for m in range(3, 23):
        literal = literal_signed_count(m)
        reduced = divisor_strip_count(m)
        shell = single_divisor_shell_count(m)
        assert literal % 2 == reduced % 2, (m, literal, reduced)
        assert reduced % 2 == shell % 2, (m, reduced, shell)
        print(f"m={m:2d}: signed={literal}, strips={reduced}, shells={shell}, parity={literal % 2}")
    print("All local, shell-window, divisor-strip, and single-divisor shell checks passed.")


if __name__ == "__main__":
    main()
