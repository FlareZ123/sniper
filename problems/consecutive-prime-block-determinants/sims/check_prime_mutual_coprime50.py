#!/usr/bin/env python3
"""Exact regression for the coprime-factor reduction of opposite-sign pairs."""
from itertools import product
from math import gcd


def main():
    checked = 0
    for h, k, r, t in product(range(6, 258, 4), range(1, 25),
                              range(1, 100, 2), (-1, 1)):
        p = 1 + k*h
        q = 1 + (k+1)*h
        c = r*h + 2*t
        n = r*p + 2*t*k
        x = n*q + t
        M = c*h
        A = c*p - t
        B = c*q - t

        assert c >= 4 and A > 0 and B > 0
        assert B - A == M
        assert A*B == 1 + M*x
        assert x == r + (2*k+1)*(r*h+t) + k*(k+1)*h*c
        assert x >= 2*h*h-h-2
        assert gcd(A, B) == 1
        assert gcd(A, M) == 1
        assert gcd(B, M) == 1
        assert A % M == (c-t) % M
        assert B % M == (c-t) % M
        checked += 1

    print(f"opposite-sign coprime factor cases: {checked}")


    for h in (6, 10, 14, 18):
        assert (1 << (h//2)) < 2*h*h-h-2
    print("small-gap exclusions: 6, 10, 14, 18")

    # At h=22, k=1 makes q=45 composite and k=2 makes p=45 composite.
    # Thus k>=3, and the same lower bound exceeds 2^(22/2)=2048.
    assert (1 + 3*(22-2))*(1 + 4*22) - 1 > (1 << 11)
    print("prime-gap exclusion: h=22")


if __name__ == "__main__":
    main()
