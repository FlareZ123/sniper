#!/usr/bin/env python3
"""Finite sanity checks for the sign identities used in the 3D two-hole proof.

This checks only the local Z_n sign algebra. It is not a proof of the
two-hole completion theorem.
"""
from itertools import product

SIGNS = (-1, 1)
for n in (3, 5, 7, 9, 11, 15, 25):
    for u, v in product(range(n), repeat=2):
        for su, sv, sw in product(SIGNS, repeat=3):
            if (su*u - 2*sv*v - sw*(u - 2*v)) % n == 0 and su != sv:
                assert u == 0 or v == 0

    for a, b in product(range(n), repeat=2):
        c = (-a-b) % n
        for sa, sb, sc in product(SIGNS, repeat=3):
            if (sa*a + sb*b + sc*c) % n == 0 and len({sa, sb, sc}) > 1:
                assert a == 0 or b == 0 or c == 0

    for a, b, c in product(range(n), repeat=3):
        if not (a and b and c):
            continue
        first = any(
            (s2*(c-b) - s3*(-c-a) - s1*(a-b)) % n == 0
            for s1, s2, s3 in product(SIGNS, repeat=3)
        )
        second = any(
            (t2*(c+b) - t3*(-c-a) - t1*(a+b)) % n == 0
            for t1, t2, t3 in product(SIGNS, repeat=3)
        )
        assert not (first and second)

    print(f"n={n}: all local sign checks passed")
