#!/usr/bin/env python3
"""Exact certificate for the F_32 unrealizable-support example.

This verifies formal moment expansions and field identities, not an
enumeration of linear maps. The analytic proof is in the companion note.
"""

from collections import Counter
from itertools import product
import json


MODULUS = 0b100101  # X^5 + X^2 + 1
ORDER = 32


def polynomial_remainder(a, modulus):
    while a and a.bit_length() >= modulus.bit_length():
        a ^= modulus << (a.bit_length() - modulus.bit_length())
    return a


def polynomial_product(a, b):
    out = 0
    while b:
        if b & 1:
            out ^= a
        a <<= 1
        b >>= 1
    return out


def multiply(a, b):
    return polynomial_remainder(polynomial_product(a, b), MODULUS)


def power(a, exponent):
    out = 1
    while exponent:
        if exponent & 1:
            out = multiply(out, a)
        a = multiply(a, a)
        exponent >>= 1
    return out


def trace(a):
    out = 0
    for j in range(5):
        out ^= power(a, 2 ** j)
    return out


def formal_survivors(moment):
    """Expand product of Frobenius powers and retain x-exponents 0 mod 31."""
    bits = [i for i in range(moment.bit_length()) if moment >> i & 1]
    monomials = Counter()
    exponents = {}
    for indices in product(range(5), repeat=len(bits)):
        x_exponent = sum((2 ** i - 1) * 2 ** bit
                         for i, bit in zip(indices, bits))
        if x_exponent % 31:
            continue
        coefficient_exponents = [0] * 5
        for i, bit in zip(indices, bits):
            coefficient_exponents[i] += 2 ** bit
        monomial = tuple(coefficient_exponents)
        monomials[monomial] ^= 1
        exponents[monomial] = x_exponent
    return {monomial: exponents[monomial]
            for monomial, odd in monomials.items() if odd}


def main():
    # A reducible degree-five polynomial has an irreducible factor of degree <=2.
    assert polynomial_remainder(MODULUS, 0b10) == 1
    assert polynomial_remainder(MODULUS, 0b11) == 1
    assert polynomial_remainder(MODULUS, 0b111) == 1
    for a in range(1, ORDER):
        assert power(a, 31) == 1

    expected = {
        1: {(1, 0, 0, 0, 0): 0},
        3: {(3, 0, 0, 0, 0): 0, (0, 1, 0, 0, 2): 31},
        5: {(5, 0, 0, 0, 0): 0, (0, 0, 1, 4, 0): 31},
        7: {
            (7, 0, 0, 0, 0): 0,
            (1, 2, 0, 0, 4): 62,
            (2, 0, 1, 4, 0): 31,
            (4, 1, 0, 0, 2): 31,
            (0, 3, 0, 4, 0): 31,
            (0, 0, 1, 0, 6): 93,
        },
    }
    for moment, monomials in expected.items():
        assert formal_survivors(moment) == monomials

    theta = 2
    alpha = power(theta, 16)
    omitted = {0, 1, theta}
    support = set(range(ORDER)) - omitted
    assert alpha in support
    assert power(alpha, 2) == theta
    # C_V(T)=T^3+(1+theta)T^2+theta*T, so C_V'=T^2+theta.
    complement_polynomial = [0, theta, 1 ^ theta, 1]
    derivative = [complement_polynomial[1], 0, complement_polynomial[3]]
    assert derivative == [power(alpha, 2), 0, 1]
    weights = {a: (2 if a == alpha else 1) for a in support}
    assert sum(2 ** d - 1 for d in weights.values()) == 31
    for a, d in weights.items():
        multiplicity = 2 if a == alpha else 0
        assert multiplicity == 2 ** d - 2

    A = 1 ^ theta
    u = 1 ^ power(theta, 3) ^ power(A, 3)
    v = 1 ^ power(theta, 5) ^ power(A, 5)
    assert u == theta ^ power(theta, 2)
    assert v == theta ^ power(theta, 4)
    cycle_sum = (1 ^ power(theta, 7) ^ power(A, 7)
                 ^ multiply(A, power(u, 2))
                 ^ multiply(power(A, 2), v)
                 ^ multiply(power(A, 4), u))
    assert cycle_sum == 1 ^ power(theta, 4)
    assert cycle_sum != 0
    cycle_product = multiply(power(u, 3), v)
    cycle_sum_squared = power(cycle_sum, 2)
    assert cycle_sum_squared == power(theta, 3) ^ power(theta, 2)
    assert cycle_product == power(theta, 4) ^ power(theta, 3) ^ 1
    trace_argument = 1 ^ power(theta, 2)
    assert cycle_product == multiply(cycle_sum_squared, trace_argument)
    assert power(theta, 8) == 1 ^ power(theta, 2) ^ power(theta, 3)
    assert power(theta, 16) == 1 ^ theta ^ power(theta, 3) ^ power(theta, 4)
    assert trace(theta) == 0
    assert trace(trace_argument) == 1
    assert all(trace(power(z, 2) ^ z) == 0 for z in range(ORDER))
    assert not [z for z in range(ORDER) if power(z, 2) ^ z == trace_argument]

    print(json.dumps({
        "status": "PASS",
        "field_modulus_binary": bin(MODULUS),
        "support_size": len(support),
        "omitted_elements": sorted(omitted),
        "weight_two_element": alpha,
        "formal_moments_checked": sorted(expected),
        "cycle_sum": cycle_sum,
        "cycle_product": cycle_product,
        "trace_argument": trace_argument,
        "trace_obstruction": trace(trace_argument),
        "field_element_encoding": "bits are coefficients of 1,theta,...,theta^4",
    }, indent=2))


if __name__ == "__main__":
    main()
