#!/usr/bin/env python3
"""Enumerate Hom(C2^4,H) for cyclic central products of D/Q groups."""
from itertools import product


def central_cyclic(type_a, n_a, k):
    modulus = 2 ** k
    half = n_a // 2
    z = modulus // 2
    elements = [(i, e, j) for i in range(half) for e in range(modulus) for j in range(2)]
    identity = (0, 0, 0)

    def mul(x, y):
        i, e, j = x
        I, f, J = y
        ia = (i + (-I if j else I) + (half if j and J and type_a == "Q" else 0)) % n_a
        ee = (e + f) % modulus
        jj = (j + J) % 2
        if ia >= half:
            ia -= half
            ee = (ee + z) % modulus
        return ia, ee, jj

    return elements, mul, identity


def count_homs(elements, mul, identity, d=4):
    involutions = [x for x in elements if mul(x, x) == identity]
    commutes = {x: {y for y in involutions if mul(x, y) == mul(y, x)} for x in involutions}

    def extend(prefix):
        if len(prefix) == d:
            return 1
        allowed = set(involutions)
        for x in prefix:
            allowed.intersection_update(commutes[x])
        return sum(extend(prefix + [x]) for x in allowed)

    return len(involutions), extend([])


def valuation_2(n):
    v = 0
    while n % 2 == 0:
        n //= 2
        v += 1
    return v, n


def main():
    for type_a in ("D", "Q"):
        for n_a in (8, 16, 32):
            for k in (2, 3, 4):
                elements, mul, identity = central_cyclic(type_a, n_a, k)
                involutions, count = count_homs(elements, mul, identity)
                v, unit = valuation_2(count)
                print(f"{type_a}{2*n_a}*C{2**k} order={len(elements)} involutions={involutions} homs={count} v2={v} unit={unit}")


if __name__ == "__main__":
    main()
