#!/usr/bin/env python3
"""Finite alternating-case certificate for the all-degree generation theorem.

The analytic proof handles all nonalternating exponents and even n >= 38.
Every row below specifies an irreducible field modulus and explicit curve point.
No random search or enumeration is required to verify the certificates.
"""

ROWS = [
    (6, 0x43, 0x3b, 0x3, 0x12, 0x1),
    (8, 0x11b, 0xbd, 0x2, 0xb7, 0xbd),
    (10, 0x409, 0xed, 0x7, 0x352, 0xec),
    (12, 0x1009, 0x48, 0xb, 0xb7e, 0x49),
    (14, 0x4021, 0x13f3, 0x3, 0xb1c, 0x1),
    (16, 0x1002b, 0x733, 0x2, 0x98d8, 0x732),
    (18, 0x40009, 0x9209, 0x3, 0x3cae9, 0x9208),
    (20, 0x100009, 0xc5deb, 0x7, 0x254dc, 0x1),
    (22, 0x400003, 0x210d17, 0x3, 0x3c1a52, 0x210d16),
    (24, 0x100001b, 0x104e, 0x6, 0x10537e, 0x1),
    (26, 0x400001b, 0x217b531, 0x2, 0x3575277, 0x217b530),
    (28, 0x10000003, 0x121d57b, 0x6, 0x143ca86, 0x121d57a),
    (30, 0x40000003, 0x2159df4a, 0x3, 0x316ec8f5, 0x2159df4a),
    (32, 0x10000008d, 0x54fd1265, 0x3, 0x75b20f41, 0x54fd1264),
    (34, 0x40000001b, 0x2663758bc, 0x2, 0x20af76a77, 0x2663758bd),
    (36, 0x1000000035, 0x40001011b, 0x2, 0x3f7bd4ddd, 0x1),
]


def pgcd(a, b):
    while b:
        while a and a.bit_length() >= b.bit_length():
            a ^= b << (a.bit_length()-b.bit_length())
        a, b = b, a
    return a


def mul(a, b, mod):
    n = mod.bit_length()-1
    p = 0
    while b:
        if b & 1:
            p ^= a
        b >>= 1
        a <<= 1
        if a >> n:
            a ^= mod
    return p


def powr(a, e, mod):
    b = 1
    while e:
        if e & 1:
            b = mul(b, a, mod)
        a = mul(a, a, mod)
        e >>= 1
    return b


def irreducible(mod):
    n = mod.bit_length()-1
    x = p = 2
    for i in range(1, n+1):
        p = mul(p, p, mod)
        if i <= n//2 and n % i == 0 and pgcd(p ^ x, mod) != 1:
            return False
    return p == x


def psum(S, e, mod):
    p = 0
    for x in S:
        p ^= powr(x, e, mod)
    return p


def check(n, mod, omega, s, t, value):
    Q = 1 << n
    N = Q-1
    assert mod.bit_length()-1 == n and irreducible(mod)
    assert all(0 < x < Q for x in [omega, s, t, value])
    assert mul(omega, omega, mod) ^ omega ^ 1 == 0
    assert mul(mul(s, t, mod), s ^ t, mod) == 1
    r = mul(s, s, mod) ^ mul(s, t, mod) ^ mul(t, t, mod)
    S = [r] + [powr(a, N-1, mod) ^ u for a in [s, t, s ^ t]
               for u in [1, omega, omega ^ 1]]
    assert len(set(S)) == 10 and 0 not in S
    assert all(psum(S, (1 << d)-1, mod) == 0 for d in range(1, n))
    assert psum(S, N//3, mod) == value
    print(n, 'PASS', hex(mod), hex(s), hex(t), hex(value))


def check_n4():
    mod = 0x13
    assert irreducible(mod)
    S = [x for x in range(1, 16) if powr(x, 5, mod) != 1]
    assert len(S) == 10
    assert all(psum(S, (1 << d)-1, mod) == 0 for d in range(1, 4))
    assert psum(S, 5, mod) == 1
    print(4, 'PASS', hex(mod), 'A=C=0, B=1')


def check_n11_single_orbit():
    n = 11
    mod = 0x805
    N = (1 << n)-1
    assert irreducible(mod)
    assert len({powr(2, j, mod) for j in range(N)}) == N
    logs = [246,247,379,664,771,911,1005,1063,1194,1708]
    S = [powr(2, j, mod) for j in logs]
    assert all(psum(S, (1 << d)-1, mod) == 0 for d in range(1, n))
    h = pgcd((1 << N)|1, sum(1 << j for j in logs))
    assert h.bit_length()-1 == n*(n-1)+1
    print(11, 'PASS single cyclic orbit, generator degree', h.bit_length()-1)


if __name__ == '__main__':
    check_n4()
    for row in ROWS:
        check(*row)
    check_n11_single_orbit()
