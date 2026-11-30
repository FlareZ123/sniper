#!/usr/bin/env python3
"""Exact integer checks for the Kneser scramble threshold manuscript."""
from math import comb


def threshold(k: int) -> int:
    n = 2 * k + 1
    while 2 * (comb(n - k, k) - 1) < comb(n - 1, k):
        n += 1
    return n


def main() -> None:
    for k in range(2, 101):
        n = threshold(k)
        assert 2 * (comb(n - k, k) - 1) >= comb(n - 1, k)
        assert 2 * (comb(n - k - 1, k) - 1) < comb(n - 2, k)
        if k >= 3:
            assert n > 3 * k
            d = comb(n - k, k)
            N = comb(n, k)
            theta2 = comb(n - k - 2, k - 2)
            # Exact integer form of 4(d-theta2)(1-4/N) >= 2(d-1).
            assert 2 * (d - theta2) * (N - 4) >= (d - 1) * N
        print(f"k={k:3d} f(k)={n}")


if __name__ == "__main__":
    main()
