#!/usr/bin/env python3
"""Construct the exact integral-SOS multiplier spectrum of f_m.

Polynomials are integer coefficient tuples in ascending degree order.
An SOS certificate is a list of (nonnegative multiplicity, polynomial) pairs.
The universal proof is in petrov-multiplier-spectrum.md.
"""

from __future__ import annotations

import argparse
import json


def square(poly: tuple[int, ...]) -> tuple[int, ...]:
    out = [0] * (2 * len(poly) - 1)
    for i, a in enumerate(poly):
        for j, b in enumerate(poly):
            out[i + j] += a * b
    return tuple(out)


def interval_certificate(m: int, n: int, s: int):
    """Certificate of 2*n*f_m in a directly covered interval."""
    d = m * m - 1
    h = n - 2 * (m - 1) * s
    assert 1 <= h <= 4 * s - 1
    assert 2 * n >= s * s
    if h <= 2 * s:
        t, neighbor = h, m - 1
    else:
        t, neighbor = 4 * s - h, m + 1
    return [
        (t, (m, 1)),
        (2 * s - t, (neighbor, 1)),
        (1, (-s * d - 1, 0, s)),
        (t - 1, (1,)),
        (2 * n - s * s, (-d, 0, 1)),
    ]


def certificate(m: int, multiplier: int):
    """Return a certificate, or None iff the multiplier is inadmissible."""
    if m < 2:
        raise ValueError("m must be at least two")
    if multiplier <= 0 or multiplier % 2:
        return None
    n = multiplier // 2
    c = (m + 1) // 2
    lower = 2 * (m - 1) * c + 1
    minimum = 2 * m - 1
    if n >= lower:
        k, r = divmod(n - lower, minimum)
        result = interval_certificate(m, lower + r, c)
        if k:
            result += [
                (k * multiplicity, poly)
                for multiplicity, poly in interval_certificate(m, minimum, 1)
            ]
        return [(a, p) for a, p in result if a]
    for s in range(1, c):
        if 2 * (m - 1) * s + 1 <= n <= 2 * (m + 1) * s - 1:
            return [(a, p) for a, p in interval_certificate(m, n, s) if a]
    return None


def verify(m: int, multiplier: int, cert) -> bool:
    if cert is None:
        return False
    actual = [0] * 5
    for multiplicity, poly in cert:
        if not isinstance(multiplicity, int) or multiplicity < 0:
            return False
        if len(poly) > 3 or not all(isinstance(x, int) for x in poly):
            return False
        for i, coefficient in enumerate(square(poly)):
            actual[i] += multiplicity * coefficient
    d = m * m - 1
    expected = [multiplier * (d * d + m), multiplier,
                -2 * multiplier * d, 0, multiplier]
    return actual == expected


def self_test():
    # Each tuple targets a distinct proof boundary or construction branch.
    cases = [
        (2, 4, False), (2, 6, True), (2, 8, True), (2, 10, True),
        (3, 10, True), (3, 12, True), (3, 14, True),
        (3, 16, False), (3, 18, True),
        (4, 18, True), (4, 20, False), (4, 24, False), (4, 26, True),
        (5, 22, True), (5, 24, False), (5, 34, True),
        (5, 42, True), (5, 46, True), (5, 48, False), (5, 50, True),
        (6, 60, False), (6, 62, True),
        (50, 4900, False), (50, 4902, True),
        (50, 10**30, True), (50, 10**30 + 1, False),
    ]
    for m, n, admissible in cases:
        cert = certificate(m, n)
        assert (cert is not None) == admissible, (m, n, admissible)
        if admissible:
            assert verify(m, n, cert), (m, n, cert)
    return {"focused_cases": len(cases), "status": "PASS"}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("m", type=int, nargs="?")
    parser.add_argument("multiplier", type=int, nargs="?")
    args = parser.parse_args()
    if args.m is None and args.multiplier is None:
        print(json.dumps(self_test()))
        return
    if args.m is None or args.multiplier is None:
        parser.error("supply both m and multiplier, or neither for focused tests")
    cert = certificate(args.m, args.multiplier)
    print(json.dumps({
        "m": args.m,
        "multiplier": args.multiplier,
        "admissible": cert is not None,
        "certificate": cert,
        "coefficient_identity_verified": verify(args.m, args.multiplier, cert),
    }))


if __name__ == "__main__":
    main()
