#!/usr/bin/env python3
"""Independent finite stress tests for the two structural lemmas used by A18.

These are exact rational/integer tests, not substitutes for the all-real proofs.
"""
from fractions import Fraction as F
from math import gcd


def largest_gap(m: int, p: int, n: int) -> int:
    points = sorted((j * p) % m for j in range(n))
    return max(b - a for a, b in zip(points, points[1:] + [points[0] + m]))


def farey_envelope():
    checked = 0
    for m in range(2, 81):
        for p in range(1, m):
            if gcd(p, m) != 1:
                continue
            h = [largest_gap(m, p, j) for j in range(1, m + 1)]
            for k in range(2, m + 1):
                for j in range(1, k):
                    assert h[j - 1] - h[k - 1] <= F(m * (k - j), k), (
                        m, p, j, k, h[j - 1], h[k - 1]
                    )
                    checked += 1
    return checked


def active_prefix_geometry():
    checked = 0
    for den in range(2, 31):
        for ip in range(1, den):
            phi = F(ip, den)
            for hd in range(2, 21):
                for ih in range(1, hd):
                    h = F(ih, hd)
                    if phi <= h:
                        continue
                    n = next(k for k in range(1, den + 2)
                             if (k * phi) % 1 <= k * h)
                    points = [(j * phi) % 1 for j in range(n)]
                    assert len(set(points)) == n, (phi, h, n)
                    gaps = []
                    for j in range(n):
                        gap = min((points[k] - points[j]) % 1
                                  for k in range(n) if k != j)
                        gaps.append(gap)
                    assert all(gaps[j - 1] >= gaps[j]
                               for j in range(1, n)), (phi, h, n, gaps)
                    assert len(set(gaps)) <= 2, (phi, h, n, gaps)
                    checked += 1
    return checked


def main():
    a = farey_envelope()
    b = active_prefix_geometry()
    print(f"PASS Farey largest-gap envelope: {a} exact inequalities")
    print(f"PASS active-prefix monotone/two-level geometry: {b} exact rational cases")


if __name__ == "__main__":
    main()
