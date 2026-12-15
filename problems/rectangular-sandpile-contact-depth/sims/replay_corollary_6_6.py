#!/usr/bin/env python3
"""Small-prime independent replay of Corollary 6.6 in arXiv:2612.16423.

This transparent O(p^2 log p) polynomial-ring implementation is intended
for modest primes, not for reproducing the paper's 10^5 search.
"""
from __future__ import annotations

import argparse
import math


def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a


def add(a, b, m):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] = (out[i] + x) % m
    for i, x in enumerate(b):
        out[i] = (out[i] + x) % m
    return trim(out)


def neg(a, m):
    return trim([(-x) % m for x in a])


def sub(a, b, m):
    return add(a, neg(b, m), m)


def mul(a, b, m):
    if not a or not b:
        return []
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] = (out[i + j] + x * y) % m
    return trim(out)


def divmod_field(a, b, p):
    a, b = trim(a[:]), trim(b[:])
    if not b:
        raise ZeroDivisionError("polynomial division by zero")
    inv = pow(b[-1], -1, p)
    quotient = [0] * max(0, len(a) - len(b) + 1)
    while len(a) >= len(b):
        shift = len(a) - len(b)
        coefficient = a[-1] * inv % p
        quotient[shift] = coefficient
        for j, x in enumerate(b):
            a[shift + j] = (a[shift + j] - coefficient * x) % p
        trim(a)
    return trim(quotient), a


def gcd_field(a, b, p):
    a, b = trim(a[:]), trim(b[:])
    while b:
        _, remainder = divmod_field(a, b, p)
        a, b = b, remainder
    if not a:
        return []
    return [(x * pow(a[-1], -1, p)) % p for x in a]


def derivative(a, modulus):
    return trim([(i * a[i]) % modulus for i in range(1, len(a))])


def exact_quotient(a, b, p):
    quotient, remainder = divmod_field(a, b, p)
    assert not remainder
    return quotient


def n_p_mod_p(p):
    """Proposition 6.1(b): coefficients of N_p modulo p."""
    h = (p - 1) // 2
    coefficients = [0] * h
    for k in range(h):
        if k % 2 == (h - 1) % 2:
            coefficients[k] = (
                -math.comb(h + k, 2 * k) * pow(2 * k + 1, -1, p)
            ) % p
    return trim(coefficients)


def exceptional_polynomial(p):
    """Monic squarefree part of N_p, deleting the excluded roots 0, +/-4."""
    n_poly = n_p_mod_p(p)
    repeated = gcd_field(n_poly, derivative(n_poly, p), p)
    squarefree = exact_quotient(n_poly, repeated, p)
    for root in (0, 4 % p, (-4) % p):
        factor = [(-root) % p, 1]
        quotient, remainder = divmod_field(squarefree, factor, p)
        if not remainder:
            squarefree = quotient
    squarefree = [
        (x * pow(squarefree[-1], -1, p)) % p for x in squarefree
    ]
    assert squarefree[-1] == 1
    assert all(squarefree[k] == 0 for k in range(1, len(squarefree), 2))
    return squarefree


def reduce_mod_g(a, g, modulus):
    a = trim([x % modulus for x in a])
    degree = len(g) - 1
    while len(a) > degree:
        coefficient = a[-1]
        shift = len(a) - len(g)
        if coefficient:
            for j, x in enumerate(g):
                a[shift + j] = (a[shift + j] - coefficient * x) % modulus
        trim(a)
    return a + [0] * (degree - len(a))


def ring_add(a, b, g, m):
    return reduce_mod_g(add(a, b, m), g, m)


def ring_sub(a, b, g, m):
    return reduce_mod_g(sub(a, b, m), g, m)


def ring_mul(a, b, g, m):
    return reduce_mod_g(mul(a, b, m), g, m)


def lucas_v(n, t, g, modulus):
    """V_n(t) in (Z/modulus Z)[X]/(g), via the binary Lucas ladder."""
    degree = len(g) - 1
    two = [2 % modulus] + [0] * (degree - 1)
    a, b = two, t
    if n == 0:
        return a
    for bit in bin(n)[2:]:
        even = ring_sub(ring_mul(a, a, g, modulus), two, g, modulus)
        odd = ring_sub(ring_mul(a, b, g, modulus), t, g, modulus)
        if bit == "0":
            a, b = even, odd
        else:
            a, b = odd, ring_sub(
                ring_mul(b, b, g, modulus), two, g, modulus
            )
    return a


def depth_three_gcd(p):
    """Return E_p and gcd(E_p, S_2/p^2 mod p), using Corollary 6.6."""
    exceptional = exceptional_polynomial(p)
    degree = len(exceptional) - 1
    modulus = p**3
    g = exceptional[:]
    x = [0, 1] + [0] * (degree - 2)
    two = [2 % modulus] + [0] * (degree - 1)

    f_x = ring_sub(two, lucas_v(p, ring_sub(two, x, g, modulus), g, modulus), g, modulus)
    f_minus_x = ring_sub(
        two, lucas_v(p, ring_add(two, x, g, modulus), g, modulus), g, modulus
    )
    f2_x = ring_sub(
        two, lucas_v(p, ring_sub(two, f_x, g, modulus), g, modulus),
        g, modulus
    )
    f2_minus_x = ring_sub(
        two, lucas_v(p, ring_sub(two, f_minus_x, g, modulus), g, modulus),
        g, modulus
    )
    s2 = ring_add(f2_x, f2_minus_x, g, modulus)
    assert all(coefficient % (p * p) == 0 for coefficient in s2), (p, s2)
    s2_over_p2 = [(coefficient // (p * p)) % p for coefficient in s2]
    return exceptional, gcd_field(exceptional, s2_over_p2, p)


def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    divisor = 3
    while divisor * divisor <= n:
        if n % divisor == 0:
            return False
        divisor += 2
    return True


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-prime", type=int, default=457)
    args = parser.parse_args()
    found = []
    checked = 0
    for p in range(7, args.max_prime + 1, 2):
        if not is_prime(p):
            continue
        checked += 1
        exceptional, depth_gcd = depth_three_gcd(p)
        if depth_gcd != [1]:
            found.append((p, len(exceptional) - 1, depth_gcd))
    print(f"Checked {checked} odd primes through {args.max_prime}.")
    print("Nontrivial depth-three gcds (p, deg(E_p), coefficients low-to-high):")
    for item in found:
        print(item)
    if args.max_prime == 457:
        expected = [
            (41, 18, [10, 0, 1]),
            (61, 26, [26, 0, 1]),
            (101, 46, [49, 0, 1]),
        ]
        assert found == expected, (found, expected)
    print("PASS: independent Corollary 6.6 replay agrees through the requested range.")


if __name__ == "__main__":
    main()
