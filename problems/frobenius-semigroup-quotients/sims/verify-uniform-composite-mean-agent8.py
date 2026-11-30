#!/usr/bin/env python3
"""Exact finite corroboration for the all-modulus mean and branch bounds."""
from math import sqrt


def prime_powers(n):
    factors = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            exponent = 0
            while n % d == 0:
                n //= d
                exponent += 1
            factors.append((d, exponent))
        d = 3 if d == 2 else d + 2
    if n > 1:
        factors.append((n, 1))
    return factors


def local_root_max(q, exponent):
    if q == 2:
        if exponent == 0:
            return 1
        if exponent == 1:
            return 2
        return 2 ** ((exponent + 1) // 2)
    if exponent % 2 == 0:
        return q ** (exponent // 2)
    return 2 * q ** ((exponent - 1) // 2)


def branch_root_max(p):
    result = 1
    for q, exponent in prime_powers(p):
        result *= local_root_max(q, exponent)
    return result


def scan_values_and_pairs(p):
    values = []
    pairs = set()
    for r in range(p):
        target = (r * r - r - 1) % p
        for i in range(p):
            j = (target - i * r) % p
            if j <= i:
                values.append(i)
                pairs.add((i, j))
                break
        else:
            raise AssertionError(("missing terminal hit", p, r))
    return values, pairs


def verify_discriminant_injection(max_t=100):
    for t in range(max_t + 1):
        discriminants = [
            (i + 1) ** 2 + 4 * (j + 1)
            for i in range(t + 1)
            for j in range(i + 1)
        ]
        assert len(discriminants) == len(set(discriminants)), t


def verify_root_transform(max_modulus=40, max_i=20):
    for p in range(3, max_modulus + 1):
        for i in range(max_i + 1):
            n = i + 1
            delta = n % 2
            for j in range(i + 1):
                z = (n * n + 4 * (j + 1) - delta) // 4
                original = sum(
                    (r * r - n * r - (j + 1)) % p == 0
                    for r in range(p)
                )
                transformed = sum(
                    (u * u + delta * u - z) % p == 0
                    for u in range(p)
                )
                assert original == transformed, (p, i, j, original, transformed)


def verify_period_masses(max_modulus=100):
    for p in range(3, max_modulus + 1):
        for delta in (0, 1):
            total = sum(
                sum((u * u + delta * u - z) % p == 0 for u in range(p))
                for z in range(p)
            )
            assert total == p, (p, delta, total)


def verify_local_root_maxima(max_modulus=100):
    for p in range(3, max_modulus + 1):
        observed = 0
        for delta in (0, 1):
            histogram = [0] * p
            for u in range(p):
                histogram[(u * u + delta * u) % p] += 1
            observed = max(observed, max(histogram))
        assert observed == branch_root_max(p), (p, observed, branch_root_max(p))


def main():
    verify_discriminant_injection()
    verify_root_transform()
    verify_period_masses()
    verify_local_root_maxima()

    for p in range(3, 501):
        values, pairs = scan_values_and_pairs(p)
        assert sum(values) <= p * (5 + 2 * sqrt(84 * p)) + 1e-9, p

        histogram = [0] * p
        for value in values:
            histogram[value] += 1
        tail = p
        for t in range(p - 1):
            tail -= histogram[t]
            if t >= 4:
                assert tail * t * t <= 84 * p * p, (p, t, tail)

        M = branch_root_max(p)
        assert len(pairs) * M >= p, (p, len(pairs), M)
        assert 16 * len(pairs) ** 2 >= 6 * p, (p, len(pairs))

    print(
        "PASS: discriminant injection, root transform, period masses, "
        "local root maxima, mean/tail bounds and branch bound for p=3..500"
    )


if __name__ == "__main__":
    main()
