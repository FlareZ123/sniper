#!/usr/bin/env python3
"""Exact binary polynomial checks. Bits are coefficients, no field libraries."""
from itertools import product


def deg(a):
    return a.bit_length() - 1


def mul(a, b):
    c = 0
    while b:
        if b & 1:
            c ^= a
        a <<= 1
        b >>= 1
    return c


def rem(a, b):
    assert b
    while a and deg(a) >= deg(b):
        a ^= b << (deg(a) - deg(b))
    return a


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def span(bs):
    out = [0]
    for b in bs:
        out += [a ^ b for a in out]
    assert len(set(out)) == 2 ** len(bs)
    return out[1:]


def good_gcd(n, bs):
    v = span(bs)
    return all(max(deg(a), deg(b)) - deg(gcd(a, b)) >= n
               for i, a in enumerate(v) for b in v[:i])


def good_product(n, bs):
    # Independent direct-product test, no gcd or reduced-ratio routine.
    seen = set()
    for b in span(bs):
        for a in range(1, 1 << n):
            c = mul(a, b)
            if c in seen:
                return False
            seen.add(c)
    return True


def graph(f, h):
    return [1, f, (f << 1) ^ 4, (f << 2) ^ h]


BASE = [(5, [1, 32, 86, 146]), (6, graph(98, 20)),
        (7, graph(158, 26)), (8, graph(418, 20))]
BASE += [(n, graph(f, 6)) for n, f in enumerate(
    [706, 1546, 2618, 4698, 8482, 16842, 33138, 65538,
     131122, 262458, 524794, 1048698, 2097578], 9)]


def correction(p):
    return (4 if p & 2 else 0) ^ (6 if p & 4 else 0)


def value(f, p, c):
    return mul(f, p) ^ correction(p) ^ c


def crt_check():
    M = 7017352
    assert deg(M) == 22
    W = set()
    cases = 0
    for p in range(1, 8):
        for q in range(1, p):
            for c, d in product(range(2), repeat=2):
                w = mul(p, correction(q) ^ d) ^ mul(q, correction(p) ^ c)
                assert w and rem(M, w) == 0
                assert deg(gcd(value(706, p, c), value(706, q, d))) <= max(deg(p), deg(q))
                W.add(w)
                cases += 1
    print('CRT determinant cases:', cases, 'distinct:', len(W), 'modulus degree:', deg(M))
    for n in range(22, 33):
        f = 706 ^ (M << (n - 22))
        assert good_gcd(n, graph(f, 6))


def insert_zero(a, low):
    return a % (1 << low) + (a >> low << (low + 1))


def obstruction():
    counts = []
    for low in range(4):
        count = 0
        for a in range(1 << low):
            for b, c, d in product(range(8), repeat=3):
                bs = [(1 << low) + a, 16 + insert_zero(b, low),
                      32 + insert_zero(c, low), 64 + insert_zero(d, low)]
                assert not good_product(4, bs)
                assert not good_gcd(4, bs)
                count += 1
        counts.append(count)
    assert counts == [512, 1024, 2048, 4096]
    print('Obstruction counts by lower pivot:', counts, 'total:', sum(counts))


if __name__ == '__main__':
    for n, bs in BASE:
        assert [deg(b) for b in bs] == [0, n, n + 1, n + 2]
        assert good_gcd(n, bs)
        if n <= 10:
            assert good_product(n, bs)
    print('Base cases:', len(BASE))
    crt_check()
    witness = [1, 16, 42, 132]
    assert good_gcd(4, witness) and good_product(4, witness)
    obstruction()
    print('PASS')
