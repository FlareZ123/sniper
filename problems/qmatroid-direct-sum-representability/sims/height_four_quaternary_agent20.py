#!/usr/bin/env python3
"""Exact F_4 polynomial/field certificate for equal height four, Agent20."""
from itertools import product

def mul4(a, b):
    # F_2[w]/(w*w+w+1); digits 0,1,w,w+1.
    v = 0
    for j in range(2):
        if (b >> j) & 1:
            v ^= a << j
    if v & 4:
        v ^= 7
    return v

def inv4(a):
    assert a
    return next(b for b in range(1, 4) if mul4(a, b) == 1)

def degree(a):
    return (a.bit_length()-1)//2 if a else -1

def scale(a, b):
    v, i = 0, 0
    while a:
        v |= mul4(a & 3, b) << i
        a >>= 2
        i += 2
    return v

def pmul(a, b):
    v, i = 0, 0
    while b:
        v ^= scale(a, b & 3) << i
        b >>= 2
        i += 2
    return v

def rem(a, b):
    db = degree(b)
    ib = inv4((b >> (2*db)) & 3)
    while a and degree(a) >= db:
        da = degree(a)
        a ^= scale(b, mul4((a >> (2*da)) & 3, ib)) << (2*(da-db))
    return a

def normalize(a):
    assert a
    b = a
    while not (b & 3):
        b >>= 2
    return scale(a, inv4(b & 3))

def projective(basis):
    pts = set()
    for c in product(range(4), repeat=len(basis)):
        a = 0
        for b, x in zip(basis, c):
            a ^= scale(b, x)
        if a:
            pts.add(normalize(a))
    return pts

def check_products(a, b, modulus=None):
    aa, bb = projective(a), projective(b)
    assert len(aa) == len(bb) == 85
    values = set()
    for u in aa:
        for v in bb:
            w = pmul(u, v)
            if modulus is not None:
                w = rem(w, modulus)
            assert w
            w = normalize(w)
            assert w not in values
            values.add(w)
    assert len(values) == 7225
    return max(map(degree, values))

def main():
    f = 513983
    assert degree(f) == 9
    assert (f >> 18) == 1
    count = 0
    for d in range(1, 5):
        for c in range(4**d):
            assert rem(f, (1 << (2*d)) | c)
            count += 1
    assert count == 340
    a = (1, 4, 16, 64)
    b = (102, 259, 1059, 4110)
    assert check_products(a, b, f) <= 8
    assert check_products(a, b) == 9
    assert check_products(a, (1, 260, 1056, 4188)) == 9
    print("PASS: 340 trial divisors; 7225 degree-nine field products; two 7225-product polynomial witnesses")

if __name__ == "__main__":
    main()
