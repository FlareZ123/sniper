#!/usr/bin/env python3
"""Literal exact certificates for U_{1,4}(3) + U_{1,4}(3).
Run with ordinary Python 3 (assertions enabled); no external dependencies.
Coefficients use least-significant-first base-three integer coding.
"""
from itertools import product

Q = 3
MODULUS = (1, 0, 1, 2, 0, 0, 0, 0, 0, 1)


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return a


def decode(x):
    a = []
    while x:
        a.append(x % Q)
        x //= Q
    return a


def encode(a):
    return sum(c * Q**i for i, c in enumerate(a))


def add(a, b):
    aa, bb = decode(a), decode(b)
    n = max(len(aa), len(bb))
    aa += [0] * (n - len(aa))
    bb += [0] * (n - len(bb))
    return encode([(x + y) % Q for x, y in zip(aa, bb)])


def scale(a, c):
    return encode([(c*x) % Q for x in decode(a)])


def remainder(a, b):
    a = trim(a)
    b = trim(b)
    assert b
    inv = pow(b[-1], -1, Q)
    while len(a) >= len(b):
        k = len(a) - len(b)
        c = a[-1] * inv % Q
        for i, x in enumerate(b):
            a[k+i] = (a[k+i] - c*x) % Q
        a = trim(a)
    return a


def mul(a, b, mod=None):
    aa, bb = decode(a), decode(b)
    if not aa or not bb:
        return 0
    z = [0] * (len(aa) + len(bb) - 1)
    for i, x in enumerate(aa):
        for j, y in enumerate(bb):
            z[i+j] = (z[i+j] + x*y) % Q
    return encode(remainder(z, mod) if mod else z)


def lines(basis):
    v = [0]
    for x in basis:
        v = [add(a, scale(x, c)) for a in v for c in range(Q)]
    assert len(set(v)) == 81 and 0 in v
    return {projective(a) for a in v if a}


def projective(a):
    assert a
    c = next(x for x in decode(a) if x)
    return scale(a, pow(c, -1, Q))


def check(A, B, mod=None):
    aa, bb = lines(A), lines(B)
    assert len(aa) == len(bb) == 40
    prod = [projective(mul(a, b, mod)) for a in aa for b in bb]
    assert len(prod) == len(set(prod)) == 1600
    return prod


def main():
    # Any reducible degree-nine polynomial has a monic factor of degree <= 4.
    candidates = [list(c) + [1] for d in range(1, 5)
                  for c in product(range(Q), repeat=d)]
    assert len(candidates) == 120
    assert all(remainder(MODULUS, f) for f in candidates)
    check([1, 15231, 3897, 675], [1, 5160, 2952, 9801], MODULUS)
    print('degree 9: irreducibility and 1600 distinct projective products PASS')
    p = check([1, 3, 9, 27], [1, 114, 243, 3675])
    assert max(len(decode(a)) for a in p) - 1 == 10
    print('polynomial upper: 1600 distinct projective products, degree <= 10 PASS')


if __name__ == '__main__':
    main()
