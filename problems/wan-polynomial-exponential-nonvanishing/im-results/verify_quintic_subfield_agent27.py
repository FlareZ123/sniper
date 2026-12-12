#!/usr/bin/env python3
"""Exact scalar checks for the low-order Dickson-quintic p-adic expansion."""
from fractions import Fraction


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def mod_fraction(x: Fraction, p: int) -> int:
    den = x.denominator % p
    if den == 0:
        raise AssertionError(f"denominator divisible by p={p}: {x}")
    return (x.numerator % p) * pow(den, -1, p) % p


def log_coeff(c: int, j: int) -> Fraction:
    if j == 1:
        return Fraction(1, c)
    if j == 2:
        return -Fraction(1, 2 * c**2 * (c + 1))
    if j == 3:
        return Fraction(2, 3 * c**3 * (c + 1) * (c + 2))
    raise ValueError(j)


def log_coeffs_by_recurrence(c: int, nmax: int) -> list[Fraction]:
    """Compute log(H_c) coefficients independently by formal-series recurrence."""
    h = [Fraction(1)]
    rising = 1
    factorial = 1
    for n in range(1, nmax + 1):
        rising *= c + n - 1
        factorial *= n
        h.append(Fraction(1, rising * factorial))
    ell = [Fraction(0)] * (nmax + 1)
    # From n*h_n = sum_{k=1}^n k*ell_k*h_{n-k}.
    for n in range(1, nmax + 1):
        ell[n] = h[n] - sum(
            Fraction(k, n) * ell[k] * h[n - k] for k in range(1, n)
        )
    return ell


def check_prime(p: int) -> tuple[int, tuple[int, int, int]]:
    if p % 5 == 2:
        h = (p - 2) // 5
        assert 5 * h + 2 == p
        b = h + 1
        a = 2 * h + 2
        assert a == 2 * b
        lambdas = tuple(log_coeff(a, j) - log_coeff(b, j) for j in (1, 2, 3))
        assert lambdas[0] == -Fraction(1, 2 * b)
        assert lambdas[1] == Fraction(7 * b + 3, 8 * b**2 * (b + 1) * (2 * b + 1))
        assert mod_fraction(lambdas[2], p) == mod_fraction(Fraction(-509375, 741312), p)
        assert mod_fraction(Fraction(7 * b + 3, 1), p) == 36 * pow(5, -1, p) % p
        case = 1
    elif p % 5 == 3:
        h = (p - 3) // 5
        assert 5 * h + 3 == p
        b = h + 2
        a = 2 * h + 2
        assert a == 2 * (b - 1)
        lambdas = tuple(log_coeff(a, j) - log_coeff(b, j) for j in (1, 2, 3))
        assert lambdas[0] == Fraction(2 - b, 2 * b * (b - 1))
        num2 = 7 * b**3 - 21 * b**2 + 16 * b - 4
        den2 = 8 * b**2 * (b + 1) * (b - 1)**2 * (2 * b - 1)
        assert lambdas[1] == Fraction(num2, den2)
        assert mod_fraction(Fraction(num2, 1), p) == mod_fraction(Fraction(-444, 125), p)
        assert mod_fraction(lambdas[2], p) == mod_fraction(Fraction(2303125, 10075968), p)
        case = 2
    else:
        raise ValueError("p must be 2 or 3 modulo 5")

    assert p > 41
    assert Fraction(p + 1, 5) - 2 > 6
    assert a + 2 < p and b + 2 < p
    residues = tuple(mod_fraction(x, p) for x in lambdas)
    assert all(x != 0 for x in residues)
    return case, residues


def main() -> None:
    for c in range(1, 25):
        recurrence = log_coeffs_by_recurrence(c, 7)
        for j in range(1, 8):
            assert recurrence[j] == log_coeff(c, j), (c, j)
    checked = []
    for p in range(43, 10001):
        if is_prime(p) and p % 5 in (2, 3):
            checked.append((p, *check_prime(p)))
    assert checked
    print(f"PASS: {len(checked)} primes 43 <= p <= 10000, p = 2 or 3 (mod 5)")
    print("first 12 (p, case, lambda1, lambda2, lambda3 mod p):")
    for row in checked[:12]:
        print(row)


if __name__ == "__main__":
    main()
