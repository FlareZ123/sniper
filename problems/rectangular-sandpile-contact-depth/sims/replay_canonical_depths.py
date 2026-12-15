#!/usr/bin/env python3
"""Independent canonical-lift verification of the four reported e=3 primes.

Lemma 4.13 of arXiv:2612.16423 says five iterations of F_p^p, starting
from any residue-field lift, recover the canonical lift modulo p^6.
"""
from __future__ import annotations


def n_p_at_integer(p, x):
    """Evaluate N_p(x) mod p using its binomial-coefficient recurrence."""
    h = (p - 1) // 2
    binomial = 1
    x_power = 1
    value = 0
    for k in range(h):
        if k % 2 == (h - 1) % 2:
            value = (value - binomial * pow(2 * k + 1, -1, p) * x_power) % p
        if k + 1 < h:
            denominator = (2 * k + 2) * (2 * k + 1)
            binomial = (
                binomial * (h + k + 1) * (h - k) * pow(denominator, -1, p)
            ) % p
        x_power = x_power * x % p
    return value


def n_p_mod_quadratic_61():
    """Evaluate N_61(X) in F_61[X]/(X^2+26)."""
    p, h = 61, 30
    binomial = 1
    x_power = (1, 0)
    value = (0, 0)
    for k in range(h):
        if k % 2 == (h - 1) % 2:
            coefficient = -binomial * pow(2 * k + 1, -1, p) % p
            value = (
                (value[0] + coefficient * x_power[0]) % p,
                (value[1] + coefficient * x_power[1]) % p,
            )
        if k + 1 < h:
            denominator = (2 * k + 2) * (2 * k + 1)
            binomial = (
                binomial * (h + k + 1) * (h - k) * pow(denominator, -1, p)
            ) % p
        x_power = (
            (-26 * x_power[1]) % p,
            x_power[0] % p,
        )
    return value


def add(u, v, modulus, d):
    return ((u[0] + v[0]) % modulus, (u[1] + v[1]) % modulus)


def neg(u, modulus, d):
    return ((-u[0]) % modulus, (-u[1]) % modulus)


def sub(u, v, modulus, d):
    return add(u, neg(v, modulus, d), modulus, d)


def mul(u, v, modulus, d):
    a, b = u
    c, e = v
    return ((a * c - d * b * e) % modulus, (a * e + b * c) % modulus)


def lucas_v(n, t, modulus, d):
    two = (2 % modulus, 0)
    a, b = two, t
    for bit in bin(n)[2:]:
        even = sub(mul(a, a, modulus, d), two, modulus, d)
        odd = sub(mul(a, b, modulus, d), t, modulus, d)
        if bit == "0":
            a, b = even, odd
        else:
            a, b = odd, sub(mul(b, b, modulus, d), two, modulus, d)
    return a


def f_p(p, x, modulus, d):
    two = (2 % modulus, 0)
    return sub(two, lucas_v(p, sub(two, x, modulus, d), modulus, d), modulus, d)


def canonical_lift(p, residue, modulus, d):
    """Five iterations of F_p^p give the canonical lift modulo p^6."""
    value = residue
    for _ in range(5):
        for __ in range(p):
            value = f_p(p, value, modulus, d)
    return value


def valuation_at_least(value, p, exponent):
    divisor = p**exponent
    return value[0] % divisor == 0 and value[1] % divisor == 0


def check_linear_row(p, roots):
    modulus = p**6
    contacts = []
    for root in roots:
        assert root not in (0, 4 % p, (-4) % p)
        assert n_p_at_integer(p, root) == 0, (p, root, "not a root of N_p")
        plus = canonical_lift(p, (root % modulus, 0), modulus, 0)
        minus = canonical_lift(p, ((-root) % modulus, 0), modulus, 0)
        contact = add(plus, minus, modulus, 0)
        assert valuation_at_least(contact, p, 3), (p, root, contact)
        assert not valuation_at_least(contact, p, 4), (p, root, contact)
        contacts.append(contact[0])
    assert len(set(contacts)) == 1
    return contacts[0]


def check_quadratic_row_61():
    # X^2+26 is irreducible modulo 61, so this is an unramified quadratic ring.
    p = 61
    assert pow((-26) % p, (p - 1) // 2, p) == p - 1
    assert n_p_mod_quadratic_61() == (0, 0), "X^2+26 does not divide N_61"
    modulus = p**6
    x = (0, 1)
    minus_x = neg(x, modulus, 26)
    plus = canonical_lift(p, x, modulus, 26)
    minus = canonical_lift(p, minus_x, modulus, 26)
    contact = add(plus, minus, modulus, 26)
    assert valuation_at_least(contact, p, 3), contact
    assert not valuation_at_least(contact, p, 4), contact
    return contact


def main():
    certificates = {
        41: check_linear_row(41, (20, 21)),
        101: check_linear_row(101, (31, 70)),
        39103: check_linear_row(39103, (12100, 27003)),
    }
    quadratic = check_quadratic_row_61()
    for p, contact in certificates.items():
        assert contact % (p**3) == 0 and contact % (p**4) != 0
        print(f"p={p}: contact mod p^6 = {contact}; (contact/p^3) mod p = {(contact // p**3) % p}")
    print(f"p=61: contact mod p^6 = {quadratic}; (constant/p^3) mod p = {(quadratic[0] // 61**3) % 61}")
    print("PASS: canonical lifts modulo p^6 give exact depth 3 at p=41,61,101,39103")


if __name__ == "__main__":
    main()
