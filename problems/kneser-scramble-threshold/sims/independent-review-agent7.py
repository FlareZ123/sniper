#!/usr/bin/env python3
"""Independent exact-integer replay for Agent 7's Kneser lambda_2 review.

This checks the displayed endpoint inequalities and edge-scramble crossing;
it is finite corroboration, not a proof of the universal theorem.
"""
from math import comb


def threshold(k: int) -> int:
    n = 2 * k + 1
    while 2 * (comb(n - k, k) - 1) < comb(n - 1, k):
        n += 1
    return n


def main() -> None:
    first = []
    for k in range(2, 151):
        for n in range(2 * k + 1, 2 * k + 201):
            N = comb(n, k)
            d = comb(n - k, k)
            theta2 = comb(n - k - 2, k - 2)
            assert (d - theta2) * (k + 1) * (N - k - 1) >= 2 * (d - 1) * N
            if n < 3 * k:
                assert 2 * k * d - k * k >= 4 * d - 4
            elif k >= 3:
                assert 3 * (d - theta2) * (N - 3) >= 2 * d * N
        f = threshold(k)
        assert 2 * (comb(f - k, k) - 1) >= comb(f - 1, k)
        assert 2 * (comb(f - k - 1, k) - 1) < comb(f - 2, k)
        if k <= 15:
            first.append(f)
    print("first thresholds:", first)
    print("PASS: exact endpoint and crossing checks for k=2..150")


if __name__ == "__main__":
    main()
