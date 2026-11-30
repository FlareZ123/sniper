#!/usr/bin/env python3
"""Exact finite corroboration for the all-modulus mean-scan theorem."""
from math import sqrt


def scan_values(p):
    values = []
    for r in range(p):
        target = (r * r - r - 1) % p
        for i in range(p):
            j = (target - i * r) % p
            if j <= i:
                values.append(i)
                break
        else:
            raise AssertionError(("missing terminal hit", p, r))
    return values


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
            a = (n - delta) // 2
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


def main():
    verify_discriminant_injection()
    verify_root_transform()
    verify_period_masses()

    for p in range(3, 501):
        values = scan_values(p)
        assert sum(values) <= p * (5 + 2 * sqrt(84 * p)) + 1e-9, p

        histogram = [0] * p
        for value in values:
            histogram[value] += 1
        tail = p
        for t in range(p - 1):
            tail -= histogram[t]
            if t >= 4:
                assert tail * t * t <= 84 * p * p, (p, t, tail)

    print(
        "PASS: discriminant injectivity, exact root transform, period masses, "
        "tail bounds and mean upper bound for p=3..500"
    )


if __name__ == "__main__":
    main()
