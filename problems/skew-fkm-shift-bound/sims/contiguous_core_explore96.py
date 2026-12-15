#!/usr/bin/env python3
"""Exact exploratory DP for contiguous positive cores in the FKM cut sum.

This tests an unproved sign conjecture. It does not certify the conjecture
outside the explicitly enumerated finite ranges.
"""
from fractions import Fraction
from itertools import product
from math import factorial


def full_cut_coefficient(profile: list[int]) -> int:
    q = len(profile) - 1
    total = sum(profile) + q + 1
    dp = [Fraction(0) for _ in range(q + 2)]
    dp[0] = Fraction(1)
    for j in range(1, q + 2):
        for i in range(1, j + 1):
            mass = sum(profile[i - 1:j])
            length = j - i + 1
            dp[j] += dp[i - 1] * (-1) ** (length - 1) * Fraction(
                factorial(length), factorial(mass + length)
            )
    value = dp[-1] * factorial(total)
    assert value.denominator == 1
    return value.numerator


def core_boundary_sum(core: tuple[int, ...], left: int, right: int) -> Fraction:
    """Signed interval-partition sum with boundary zeros absorbed into edge groups."""
    m = len(core)
    dp = [Fraction(0) for _ in range(m + 1)]
    dp[0] = Fraction(1)
    for j in range(1, m + 1):
        for i in range(1, j + 1):
            mass = sum(core[i - 1:j])
            length = j - i + 1
            extended = length + (left if i == 1 else 0) + (right if j == m else 0)
            dp[j] += dp[i - 1] * (-1) ** (length - 1) * Fraction(
                factorial(extended), factorial(mass + extended)
            )
    return dp[-1]


def boundary_reduction(core: tuple[int, ...], left: int, right: int) -> Fraction:
    """Full coefficient divided by N!, reduced by zero-run cancellation."""
    if left >= 1 and right >= 1:
        return (-1) ** (left + right) * (
            core_boundary_sum(core, left, right)
            - core_boundary_sum(core, left - 1, right)
            - core_boundary_sum(core, left, right - 1)
            + core_boundary_sum(core, left - 1, right - 1)
        )
    if left == 0 and right >= 1:
        return (-1) ** right * (
            core_boundary_sum(core, 0, right) - core_boundary_sum(core, 0, right - 1)
        )
    if right == 0 and left >= 1:
        return (-1) ** left * (
            core_boundary_sum(core, left, 0) - core_boundary_sum(core, left - 1, 0)
        )
    raise ValueError("The experiment assumes at least one exterior zero block")


def check_core_determinant(core: tuple[int, ...]) -> None:
    """Verify the Hessenberg determinant representation by exact expansion."""
    m = len(core)
    matrix = [[Fraction(0) for _ in range(m)] for _ in range(m)]
    for i in range(m):
        for j in range(i, m):
            length = j - i + 1
            mass = sum(core[i:j + 1])
            matrix[i][j] = Fraction(factorial(length), factorial(mass + length))
        if i:
            matrix[i][i - 1] = Fraction(1)

    def det(a: list[list[Fraction]]) -> Fraction:
        if not a:
            return Fraction(1)
        total = Fraction(0)
        for j, entry in enumerate(a[0]):
            if entry:
                minor = [row[:j] + row[j + 1:] for row in a[1:]]
                total += (-1) ** j * entry * det(minor)
        return total

    assert det(matrix) == core_boundary_sum(core, 0, 0)


def main() -> None:
    cases = 0
    mixed_checks = 0
    one_sided_checks = 0
    for m in range(1, 6):
        for core in product((1, 2, 3), repeat=m):
            core = tuple(core)
            check_core_determinant(core)
            for left in range(0, 5):
                for right in range(0, 5):
                    if left + right == 0:
                        continue
                    q = m + left + right - 1
                    profile = [0] * left + list(core) + [0] * right
                    direct = Fraction(full_cut_coefficient(profile), factorial(sum(profile) + q + 1))
                    reduced = boundary_reduction(core, left, right)
                    assert direct == reduced, (core, left, right, direct, reduced)
                    if left and right:
                        assert reduced != 0 and (reduced > 0) == ((left + right) % 2 == 0), (
                            core, left, right, reduced
                        )
                        mixed_checks += 1
                    else:
                        assert reduced != 0 and (reduced > 0) == ((left + right - 1) % 2 == 0), (
                            core, left, right, reduced
                        )
                        one_sided_checks += 1
                    cases += 1
    print(f"PASS: {cases} full-DP vs boundary-reduction profiles (m<=5, core masses 1..3, left/right<=4)")
    print(f"PASS: {mixed_checks} strict interior mixed-difference sign checks")
    print(f"PASS: {one_sided_checks} strict endpoint one-sided-difference sign checks")
    print("NOTE: finite evidence only; the contiguous-core sign pattern remains conjectural")


if __name__ == "__main__":
    main()
