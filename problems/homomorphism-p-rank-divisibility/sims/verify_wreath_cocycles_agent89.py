#!/usr/bin/env python3
"""Exhaustive check of the regular-action nonabelian cocycle count.

For A=S3 and B=J=C_b (b=2,3), enumerate every normalized cocycle
z:J -> A^B satisfying z(gh)_w = z(g)_w z(h)_{g^{-1}w}.
Compare the complete set with the principal cocycles
z(g)_w = d_w d_{g^{-1}w}^{-1}, d_0=1.
This is a finite sanity check for the general proof, not a proof of it.
"""
from itertools import permutations, product


A = list(permutations(range(3)))
IDENTITY = tuple(range(3))


def multiply(p, q):
    """Composition p after q."""
    return tuple(p[q[i]] for i in range(3))


def inverse(p):
    return tuple(p.index(i) for i in range(3))


def check_regular_cocycles(b):
    group = range(b)
    coordinates = range(b)
    nonidentity = list(range(1, b))
    count = 0

    # z(0) is forced to be the identity tuple; enumerate all other values.
    for values in product(A, repeat=len(nonidentity) * b):
        z = {0: tuple(IDENTITY for _ in coordinates)}
        offset = 0
        for g in nonidentity:
            z[g] = tuple(values[offset + i] for i in coordinates)
            offset += b

        is_cocycle = True
        for g in group:
            for h in group:
                for w in coordinates:
                    lhs = z[(g + h) % b][w]
                    rhs = multiply(z[g][w], z[h][(w - g) % b])
                    if lhs != rhs:
                        is_cocycle = False
                        break
                if not is_cocycle:
                    break
            if not is_cocycle:
                break
        if is_cocycle:
            count += 1

    principal = set()
    for free_values in product(A, repeat=b - 1):
        d = (IDENTITY,) + free_values
        z = []
        for g in group:
            z.append(
                tuple(
                    multiply(d[w], inverse(d[(w - g) % b]))
                    for w in coordinates
                )
            )
        principal.add(tuple(z))

    expected = len(A) ** (b - 1)
    assert count == expected == len(principal)
    return count, expected, len(principal)


if __name__ == "__main__":
    for order in (2, 3):
        count, expected, principal = check_regular_cocycles(order)
        print(
            f"B=C{order}, A=S3: cocycles={count}, formula={expected}, "
            f"distinct_principal={principal}, exact=True"
        )
