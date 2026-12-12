#!/usr/bin/env python3
"""Exact rational checks for the canonical one-edge-subdivided K_{d+1} cap."""

from fractions import Fraction as F


def canonical_cap(d: int):
    if d < 4:
        raise ValueError("the cap calculation is intended for d >= 4")
    # Two target types: the two endpoints of the subdivided edge, and
    # the remaining d-1 clique vertices.
    j_endpoint = F(d * d + d - 4, 2 * d * (2 * d - 3))
    j_other = F(2 * d * d + 3 * d - 8, 2 * (d + 1) * (d * d - 2))
    j_plus = 2 * j_endpoint + (d - 1) * j_other

    j0 = (
        F(d + 3, 2 * d)
        + F((d - 1) * (2 * d + 5), 2 * (d + 1) ** 2)
    )
    loss = (
        F(d - 1, 2 * d * (2 * d - 3))
        + F((d - 1) * (d - 2), 2 * (d + 1) ** 2 * (d * d - 2))
    )
    assert j0 - j_plus == loss
    return j0, j_plus, loss, j_endpoint, j_other


def main():
    j0, j_plus, loss, j_endpoint, j_other = canonical_cap(8)
    assert j0 == F(689, 432)
    assert j_plus == F(1255, 806)
    assert loss == F(6587, 174096)
    assert j_endpoint == F(17, 52)
    assert j_other == F(4, 31)

    c8 = F(1156379, 17539800)
    m1 = F(-6129403, 38002900)
    h8 = F(1, 8) + c8
    assert 9 * h8 + m1 == j_plus

    print("d=8 canonical cap")
    print(f"J0       = {j0}")
    print(f"Jplus    = {j_plus}")
    print(f"loss     = {loss}")
    print(f"endpoint = {j_endpoint}")
    print(f"other    = {j_other}")
    print(f"9*h8+M1  = {9 * h8 + m1}")


if __name__ == "__main__":
    main()
