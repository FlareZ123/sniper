#!/usr/bin/env python3
"""Exact standard-library certificate for k=4, r=2 in Agent 24's theorem.

No numerical roots, class-group oracle, or third-party dependency. Polynomials
are coefficient lists in ascending order. The proof in the companion manuscript
supplies the class-field and local Kummer implications of these checks.
"""
from fractions import Fraction
from math import isqrt

P = 3538841020417
K = 4
N = 32
Q0 = 11
I = 882607742463
A = [0, -1, 1]
B1 = [1040, -8, 1]
B2 = [1088, -16, 1]
PHI0 = [242715934523513923597004115507527319269181364224,
        3265474414992819409923339205148008404137295744,
        72135549930085770092274946698930219576337344,
        2890018816540370963641820997196833013141464]
H0 = [7319745023153, 7260309004767, 14307174899376,
      9362199666054, 29875446329851, 15830598886374,
      7097206361667, 7819793573429, 1]
T = 10**20


def trim(f):
    f = list(f)
    while f and f[-1] == 0:
        f.pop()
    return f


def add(f, g):
    z = [0] * max(len(f), len(g))
    for i, a in enumerate(f):
        z[i] += a
    for i, a in enumerate(g):
        z[i] += a
    return trim(z)


def scale(f, a):
    return trim([a * b for b in f])


def mul(f, g):
    if not f or not g:
        return []
    z = [0] * (len(f) + len(g) - 1)
    for i, a in enumerate(f):
        for j, b in enumerate(g):
            z[i + j] += a * b
    return trim(z)


def eval_at(f, x):
    v = 0
    for a in reversed(f):
        v = x * v + a
    return v


def rem_monic(f, g):
    assert g and g[-1] == 1
    f = trim(f)
    while len(f) >= len(g):
        z = f[-1]
        d = len(f) - len(g)
        for i, a in enumerate(g):
            f[d + i] -= z * a
        f = trim(f)
    return f


def mod(f, q):
    return trim([a % q for a in f])


def rem(f, g, q):
    f, g = mod(f, q), mod(g, q)
    assert g
    inv = pow(g[-1], -1, q)
    while len(f) >= len(g):
        z = f[-1] * inv % q
        d = len(f) - len(g)
        for i, a in enumerate(g):
            f[d + i] = (f[d + i] - z * a) % q
        f = trim(f)
    return f


def gcd(f, g, q):
    f, g = mod(f, q), mod(g, q)
    while g:
        f, g = g, rem(f, g, q)
    return mod(scale(f, pow(f[-1], -1, q)), q) if f else []


def powmod(f, e, g, q):
    z = [1]
    while e:
        if e & 1:
            z = rem(mul(z, f), g, q)
        f = rem(mul(f, f), g, q)
        e >>= 1
    return z


def prime(n):
    if n < 2 or (n % 2 == 0 and n != 2):
        return False
    return all(n % d for d in range(3, isqrt(n) + 1, 2))


def irreducible(f, q):
    f = mod(f, q)
    n = len(f) - 1
    assert n > 0 and f[-1] == 1
    prime_divs = [d for d in range(2, n + 1) if n % d == 0 and prime(d)]
    x = [0, 1]
    h = x
    for j in range(1, n + 1):
        h = powmod(h, q, f, q)
        if any(j == n // d for d in prime_divs):
            if gcd(f, add(h, [0, -1]), q) != [1]:
                return False
    return h == x


def rational_rem(f, g):
    f = trim([Fraction(a) for a in f])
    g = trim([Fraction(a) for a in g])
    assert g
    while len(f) >= len(g):
        z = f[-1] / g[-1]
        d = len(f) - len(g)
        for i, a in enumerate(g):
            f[d + i] -= z * a
        f = trim(f)
    return f


def derivative(f):
    return trim([j * f[j] for j in range(1, len(f))])


def sign(x):
    return (x > 0) - (x < 0)


def variations(s):
    s = [a for a in s if a]
    return sum(a != b for a, b in zip(s, s[1:]))


def sturm_infinite(f):
    seq = [f, derivative(f)]
    while True:
        h = rational_rem(seq[-2], seq[-1])
        if not h:
            break
        seq.append(scale(h, -1))
    plus = variations([sign(g[-1]) for g in seq])
    minus = variations([sign(g[-1]) * (-1)**(len(g) - 1) for g in seq])
    return minus, plus


def main():
    assert prime(P) and prime(Q0) and P % 4 == 1
    assert I * I % P == P - 1
    assert N == 2**5 and N > 4**2
    b = mul(B1, B2)
    w = mul(A, b)
    phi = add(PHI0, mul(b, add(H0, scale(w, P * Q0 * T))))
    f = add([P**K], mul(A, phi))
    assert len(phi) == 13 and phi[-1] == 1
    assert len(f) == 15 and f[-1] == 1
    assert [eval_at(f, a) for a in (0, 1)] == [P**K, P**K]
    assert rem_monic(add(f, [-1]), b) == []
    assert irreducible(phi, P)
    assert irreducible(f, Q0)
    assert all(eval_at(phi, a) % P != 0 for a in (0, 1))
    assert all(eval_at(b, a) % P != 0 for a in (0, 1))
    vminus, vplus = sturm_infinite(f)
    assert vminus == vplus
    inv = pow(N, -1, P)
    matrix = []
    for shift in (4, 8):
        row = []
        for a in (0, 1):
            t = (a - shift) * inv % P
            rad = (t - I) * pow(t + I, 3, P) % P
            assert rad
            row.append(pow(rad, (P - 1)//K, P))
        matrix.append(row)
    assert matrix[0][1] == matrix[1][0] == 1
    assert all(pow(matrix[j][j], 2, P) == P - 1 for j in (0, 1))
    print('PASS: p prime; Phi mod p and F mod 11 irreducible; exact branch-unit divisibility')
    print('PASS: F has degree 14, no real roots; Sturm variations', vminus, vplus)
    print('PASS: quartic residue matrix', matrix)
    print('Consequent theorem: two independent distinguished ideal classes of exact order 4.')


if __name__ == '__main__':
    main()
