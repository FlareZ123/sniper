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
        assert gcd(A, B) == 1
        assert gcd(A, M) == 1
        assert gcd(B, M) == 1
        assert A % M == (c-t) % M
        assert B % M == (c-t) % M
        checked += 1

    print(f"opposite-sign coprime factor cases: {checked}")


if __name__ == "__main__":
    main()
