#!/usr/bin/env python3
"""Exact integer checks for the Kneser lambda_2 proof and edge-scramble cutoff.

These finite checks corroborate the inequalities; the manuscript contains the
uniform proofs.
"""
from math import comb


def edge_saturation_threshold(k: int) -> int:
    n = 2 * k + 1
    while 2 * (comb(n - k, k) - 1) < comb(n - 1, k):
        n += 1
    return n


def main() -> None:
    for k in range(2, 101):
        f = edge_saturation_threshold(k)
        assert 2 * (comb(f - k, k) - 1) >= comb(f - 1, k)
        assert 2 * (comb(f - k - 1, k) - 1) < comb(f - 2, k)
        if k == 2:
            assert f == 6

        # Check the s=k+1 spectral inequality over a broad exact range.
        for n in range(2 * k + 1, 2 * k + 101):
            N = comb(n, k)
            d = comb(n - k, k)
            theta2 = comb(n - k - 2, k - 2)
            assert (d - theta2) * (k + 1) * (N - k - 1) >= 2 * (d - 1) * N

            if n < 3 * k:
                # Mantel + concavity endpoint at s=k, multiplied by 2.
                assert 2 * k * d - k * k >= 4 * d - 4
            elif k >= 3:
                # Strong spectral estimate at s=3 for n>=3k.
                assert 3 * (d - theta2) * (N - 3) >= 2 * d * N

        print(f"k={k:3d} edge-saturation f_E(k)={f}")


if __name__ == "__main__":
    main()
