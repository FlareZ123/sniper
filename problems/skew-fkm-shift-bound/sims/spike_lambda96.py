#!/usr/bin/env python3
"""Exact regression for the single-spike cut-lattice coefficient theorem."""
from fractions import Fraction
from math import factorial


def zero_run_sum(n: int) -> int:
    values = [1] + [0] * n
    for length in range(1, n + 1):
        values[length] = sum(((-1) ** (k - 1)) * values[length - k]
                            for k in range(1, length + 1))
    return values[n]


def cut_coefficient(p: int, q: int, r: int) -> int:
    assert p >= 1 and q >= 1 and 0 <= r <= q
    total = p + q + 1
    ans = 0
    for left_absorbed in range(r + 1):
        for right_absorbed in range(q - r + 1):
            left_outside = r - left_absorbed
            right_outside = q - r - right_absorbed
            z = zero_run_sum(left_outside) * zero_run_sum(right_outside)
            if not z:
                continue
            k = left_absorbed + right_absorbed + 1
            term = factorial(total) * Fraction(factorial(k), factorial(p + k))
            assert term.denominator == 1
            ans += z * (-1) ** (k - 1) * term.numerator
    return ans


def predicted(p: int, q: int, r: int) -> int:
    if r == 0 or r == q:
        return (-1) ** (q - 1) * p * factorial(q)
    return (-1) ** q * p * (p + 1) * factorial(q - 1)


def main() -> None:
    for n in range(80):
        expected = 1 if n <= 1 else 0
        assert zero_run_sum(n) == expected, n
    cases = 0
    for p in range(1, 21):
        for q in range(1, 21):
            for r in range(q + 1):
                got, want = cut_coefficient(p, q, r), predicted(p, q, r)
                assert got == want, (p, q, r, got, want)
                cases += 1
    print(f"PASS: zero-run cancellation n=0..79; {cases} exact single-spike cases (1<=p,q<=20)")


if __name__ == "__main__":
    main()
