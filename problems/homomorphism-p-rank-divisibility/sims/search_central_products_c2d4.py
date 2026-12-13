#!/usr/bin/env python3
"""Enumerate Hom(C2^4,H) for selected central products of dihedral/quaternion groups."""
from itertools import product


def mod(a, n):
    return a % n


def central_product(type_a, n_a, type_b, n_b=4):
    elements = [
        (i, k, j, ell)
        for i in range(n_a // 2)
        for k in range(n_b)
        for j in range(2)
        for ell in range(2)
    ]
    identity = (0, 0, 0, 0)

    def mul(x, y):
        i, k, j, ell = x
        I, K, J, L = y
        ia = mod(i + (-I if j else I) + (n_a // 2 if j and J and type_a == "Q" else 0), n_a)
        kb = mod(k + (-K if ell else K) + (n_b // 2 if ell and L and type_b == "Q" else 0), n_b)
        ja, lb = (j + J) % 2, (ell + L) % 2
        if ia >= n_a // 2:
            ia -= n_a // 2
            kb = mod(kb + n_b // 2, n_b)
        return ia, kb, ja, lb

    return elements, mul, identity


def count_homs_c2d(elements, mul, identity, d=4):
    involutions = [x for x in elements if mul(x, x) == identity]
    commutes = {
        x: {y for y in involutions if mul(x, y) == mul(y, x)}
        for x in involutions
    }

    def extend(prefix):
        if len(prefix) == d:
            return 1
        allowed = set(involutions)
        for x in prefix:
            allowed.intersection_update(commutes[x])
        return sum(extend(prefix + [x]) for x in allowed)

    return len(involutions), extend([])


def vp2(n):
    v = 0
    while n % 2 == 0:
        n //= 2
        v += 1
    return v, n


def main():
    for type_a in ("D", "Q"):
        for n_a in (8, 16, 32):
            for type_b in ("D", "Q"):
                elements, mul, identity = central_product(type_a, n_a, type_b)
                involutions, count = count_homs_c2d(elements, mul, identity)
                v, unit = vp2(count)
                print(f"{type_a}{2*n_a}*{type_b}8 order={len(elements)} involutions={involutions} homs={count} v2={v} unit={unit}")


if __name__ == "__main__":
    main()
