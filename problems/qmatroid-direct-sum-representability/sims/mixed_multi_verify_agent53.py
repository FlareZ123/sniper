#!/usr/bin/env python3
"""Exact GF(2)[Y] certificates for the mixed multi-block endpoint.

No third-party packages. A polynomial is encoded by its bit coefficients.
Checks every admissible binary relation row space, not sampled relations.
"""
from itertools import combinations, permutations


def mul(x, y):
    z = 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
    return z


def rem(a, b):
    assert b
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def quo(a, b):
    z = 0
    while a.bit_length() >= b.bit_length():
        s = a.bit_length() - b.bit_length()
        z ^= 1 << s
        a ^= b << s
    assert not a
    return z


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def lcm(a, b):
    return mul(quo(a, gcd(a, b)), b)


def irreducible(f):
    n = f.bit_length() - 1
    if n == 1:
        return True
    if n < 1 or not f & 1:
        return False
    x = 2
    for i in range(1, n + 1):
        x = rem(mul(x, x), f)
        if i <= n // 2 and gcd(x ^ 2, f) != 1:
            return False
    return x == 2


def det(A):
    # In characteristic two the determinant is the permanent.
    z = 0
    for p in permutations(range(len(A))):
        v = 1
        for i, j in enumerate(p):
            v = mul(v, A[i][j])
        z ^= v
    return z


def result(p, q):
    # Homogeneous quadratic resultant, so a common root at infinity counts.
    a, b, c = p
    d, e, f = q
    return det([[a, b, c, 0], [0, a, b, c],
                [d, e, f, 0], [0, d, e, f]])


def add(u, v):
    return tuple(a ^ b for a, b in zip(u, v))


def prod(u, v):
    return (mul(u[0], v[0]), mul(u[0], v[1]) ^ mul(u[1], v[0]),
            mul(u[1], v[1]))


def support(x):
    return {i for i in range(3) if (x >> (2*i)) & 3}


def relations():
    # Each 2-space has three nonzero elements x,y,x+y; take its sorted first two.
    # Strict support: no relation on one block, and no whole 2-space on two.
    for x, y in combinations(range(1, 64), 2):
        if y > x ^ y:
            continue
        if min(len(support(v)) for v in (x, y, x ^ y)) < 2:
            continue
        if len(support(x) | support(y)) != 3:
            continue
        yield x, y


# Each pair of rows specifies two linear forms a(Y) X0 + b(Y) X1.
T4 = [((0, 1), (1, 1)), ((2, 1), (6, 8)), ((3, 1), (7, 6))]
T5 = [((0, 1), (1, 1)), ((8, 1), (9, 21)), ((22, 1), (6, 25))]


def certificate(T, modulus):
    assert irreducible(modulus)
    P = 1
    forms = [[(0, 0), u, v, add(u, v)] for u, v in T]
    for u, v in T:
        h = det([u, v])
        assert rem(h, modulus)
        P = lcm(P, h)
    pair_count = 0
    for i, j in combinations(range(3), 2):
        for a in range(1, 4):
            for b in range(1, 4):
                h = det([forms[i][a], forms[j][b]])
                assert rem(h, modulus)
                P = lcm(P, h)
                pair_count += 1
    triple_count = 0
    for x, y in relations():
        u = [forms[i][(x >> (2*i)) & 3] for i in range(3)]
        v = [forms[i][(y >> (2*i)) & 3] for i in range(3)]
        p = [add(prod(u[i], v[j]), prod(u[j], v[i]))
             for i, j in [(0, 1), (0, 2), (1, 2)]]
        c = []
        for mask in range(1, 8):
            z = (0, 0, 0)
            for i in range(3):
                if mask >> i & 1:
                    z = add(z, p[i])
            c.append(z)
        H = [result(a, b) for a, b in combinations(c, 2)]
        H = [h for h in H if rem(h, modulus)]
        assert H, (x, y, p)
        h = min(H, key=lambda h: (lcm(P, h).bit_length(), h.bit_length(), h))
        P = lcm(P, h)
        triple_count += 1
    assert (pair_count, triple_count) == (27, 387)
    return P


# Complete factorization of the certificate for T4; all factors monic irreducible.
FACTORS = [(0x2, 9), (0x3, 8), (0x7, 4), (0xb, 2), (0xd, 2),
           (0x19, 2), (0x1f, 2), (0x25, 1), (0x29, 1), (0x2f, 1),
           (0x37, 1), (0x3b, 1), (0x3d, 1), (0x49, 1), (0x57, 1),
           (0x5b, 1), (0x61, 1), (0x73, 1), (0x75, 1), (0x9d, 1),
           (0xa7, 1), (0xc1, 1), (0xe5, 1), (0xf1, 1), (0xfd, 1),
           (0x163, 1), (0x1f3, 1), (0x519, 1), (0x7f9, 1)]


def main():
    P = certificate(T4, 0x13)
    assert P == 0x2f3919a08eec961d4216ed35fb40f517d61ee18c58632b2600
    Q = 1
    for f, e in FACTORS:
        assert irreducible(f)
        for _ in range(e):
            Q = mul(Q, f)
    assert P == Q and max(f.bit_length()-1 for f, _ in FACTORS) == 10
    for b, p in [(4, 0x13), (6, 0x43), (7, 0x83), (8, 0x11b),
                 (9, 0x203), (10, 0x409)]:
        assert p.bit_length()-1 == b and irreducible(p) and rem(P, p)
    P5 = certificate(T5, 0x25)
    assert rem(P5, 0x25)
    print('PASS: 27 pair and 387 triple row spaces, two literal matrices')
    print('T4 certificate degree', P.bit_length()-1, 'max prime factor degree 10')
    print('T5 certificate degree', P5.bit_length()-1)
    print('All b >= 4 certified, including b = 5 separately.')


if __name__ == '__main__':
    main()
