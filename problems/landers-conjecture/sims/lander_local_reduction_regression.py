#!/usr/bin/env python3
"""Finite arithmetic regression for the one-prime Lander reduction.

This checks only the parameter-level consequences of
    p^e | (k^2 - n), p^a || n, a < e.
It is not a proof of the algebraic-number-theory argument or of Lander's
conjecture. All calculations use exact integers.
"""
from math import isqrt


def primes_up_to(n):
    out = []
    for x in range(2, n + 1):
        if all(x % d for d in range(2, isqrt(x) + 1)):
            out.append(x)
    return out


def valuation(n, p):
    assert n > 0 and p > 1
    a = 0
    while n % p == 0:
        n //= p
        a += 1
    return a


def squarefree_part(n):
    d = 1
    for p in primes_up_to(isqrt(n)):
        if n % p == 0:
            odd = 0
            while n % p == 0:
                n //= p
                odd ^= 1
            if odd:
                d *= p
    return d * n


def check_parameter_implication():
    cases = 0
    for p in primes_up_to(23):
        for e in range(2, 9):
            pe = p**e
            for a in range(1, e):
                pa = p**a
                for n in range(1, 5001):
                    if n % pa or n % (pa * p) == 0:
                        continue
                    for k in range(1, 301):
                        if (k * k - n) % pe == 0:
                            assert a % 2 == 0, (p, e, a, k, n)
                            assert valuation(k, p) == a // 2, (p, e, a, k, n)
                            cases += 1
    assert cases > 0
    return cases


def check_split_consequence():
    cases = 0
    for p in (q for q in primes_up_to(31) if q > 2):
        for e in range(2, 8):
            for a in range(2, e, 2):
                b = a // 2
                pe = p**e
                pa = p**a
                for n in range(1, 2001):
                    if n % pa or n % (pa * p) == 0:
                        continue
                    d = squarefree_part(n)
                    if d == 1 or d % p == 0:
                        continue
                    for k in range(1, 101):
                        if valuation(k, p) != b or (k * k - n) % pe:
                            continue
                        residue = (n // (p ** (2 * b))) % p
                        root = (k // (p**b)) % p
                        assert residue == (root * root) % p
                        assert pow(d % p, (p - 1) // 2, p) == 1
                        cases += 1
    assert cases > 0
    return cases


def main():
    n1 = check_parameter_implication()
    n2 = check_split_consequence()
    for p in (q for q in primes_up_to(101) if q > 2):
        assert p * (p - 1) > 2 * (p - 1)
    print(f"parameter implication cases: {n1}")
    print(f"quadratic splitting cases: {n2}")
    print("exact arithmetic regression: PASS")
    print("scope: finite checks only; not a proof of the global theorem")


if __name__ == "__main__":
    main()
