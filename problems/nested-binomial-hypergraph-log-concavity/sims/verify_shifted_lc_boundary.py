#!/usr/bin/env python3
"""Finite corroboration for the shifted-LC boundary estimate.

This checks the first internal normalized log-concavity inequality for
even 4 <= t <= 100 and 3 <= d <= 60. It is not a proof for all parameters;
the accompanying mathematical argument supplies the uniform bounds.
"""

from math import comb


def first_supported_index(t: int, d: int) -> int:
    m = t
    while comb(m, t) < d:
        m += 1
    return m


def check() -> tuple[int, int, tuple[int, int]]:
    count = 0
    minimum_margin = None
    minimum_case = (0, 0)
    for t in range(4, 102, 2):
        for d in range(3, 61):
            m = first_supported_index(t, d)
            s = m - t
            e = t * (d - 1)
            w = t * d + 1

            a = comb(m, t)
            b = comb(m + 1, t)
            c = comb(m + 2, t)
            x = comb(a, d)
            y = comb(b, d)
            z = comb(c, d)

            h0 = x
            h1 = y - w * x
            h2 = z - w * y + comb(w, 2) * x
            assert h0 > 0 and h1 > 0 and h2 > 0, (t, d, s, h0, h1, h2)

            # Clear the positive binomial denominators in the strict
            # normalized LC inequality at index s+1.
            margin = (
                h1 * h1 * (s + 1) * (e - s - 1)
                - h0 * h2 * (s + 2) * (e - s)
            )
            assert margin > 0, (t, d, s, margin)
            count += 1
            if minimum_margin is None or margin < minimum_margin:
                minimum_margin = margin
                minimum_case = (t, d)

    assert count == 2842
    assert minimum_margin is not None
    return count, minimum_margin, minimum_case


if __name__ == "__main__":
    n, margin, case = check()
    print(f"PASS: {n} parameter pairs")
    print(f"minimum cleared margin: {margin} at (t,d)={case}")
