#!/usr/bin/env python3
"""Independent exact regression for the odd rigid-relay primitive.

This checker derives the relay response from the local residue equations,
rather than calling the author's bit-word enumerator for its expected value.
"""
from itertools import product

from agent49_odd_relay import primitives


def encode_meta(g0, s0, c0, g1, s1, c1):
    passive_sign = (s0 if s0 >= 0 else 0) ^ (s1 if s1 >= 0 else 0)
    fields = {
        "p": 1,
        "q": 1,
        "m": 1 - g0,
        "n": 1 - g1,
        "c": c0 ^ c1,
        "d": 0,
        "g": g0 * g1,
        "k": 2,
        "a": passive_sign,
        "b": passive_sign,
        "f": 0,
    }
    return (
        fields["p"] | (fields["q"] << 1) | (fields["m"] << 2)
        | (fields["n"] << 3) | (fields["c"] << 4) | (fields["d"] << 5)
        | (fields["g"] << 6) | (fields["k"] << 7)
        | (fields["a"] << 9) | (fields["b"] << 10) | (fields["f"] << 11)
    )


def derive_from_rigid_equations(g0, s0, c0, g1, s1, c1, nv):
    """Use b0=b1=z and the two consecutive relay residues directly."""
    rows = [0] * 16
    for z, leaf_bit in product(range(2), repeat=2):
        relay_residue = (1 + 2 * z + leaf_bit + 2 * nv) % 4
        left_port = z ^ (s0 if s0 >= 0 else 0)
        right_port = z ^ (s1 if s1 >= 0 else 0)
        for left_residue, right_residue in product(range(4), repeat=2):
            if g0 and left_residue == relay_residue:
                continue
            if g1 and right_residue == relay_residue:
                continue
            rows[4 * left_residue + right_residue] |= (
                1 << (4 * left_port + right_port)
            )
    return tuple(rows)


def main():
    # The leaf comparison forces equality of the two core incidence bits,
    # for both complementary negative-loop placements and all leaf bits.
    for nv, b0, b1, leaf_bit in product(range(2), repeat=4):
        relay = (1 + b0 + b1 + leaf_bit + 2 * nv) % 4
        leaf = (leaf_bit + 2 * (1 - nv)) % 4
        assert (relay != leaf) == (b0 == b1), (nv, b0, b1, leaf_bit)

    edge_types = [(1, -1, 1)] + [
        (0, sign, color) for sign, color in product(range(2), repeat=2)
    ]
    expected = []
    for (g0, s0, c0), (g1, s1, c1) in product(edge_types, repeat=2):
        if not (g0 or g1):
            continue
        key = encode_meta(g0, s0, c0, g1, s1, c1)
        for nv in range(2):
            expected.append(
                (key, derive_from_rigid_equations(
                    g0, s0, c0, g1, s1, c1, nv
                ))
            )

    actual = list(primitives())
    assert len(actual) == 18, len(actual)
    assert sorted(actual) == sorted(expected), "physical enumerator disagrees with relay equations"
    assert len(set(expected)) == 10, len(set(expected))

    # Exactly one genuine comparison makes the two complementary loop
    # placements equivalent; this accounts for the ten-mask quotient.
    for (g0, s0, c0), (g1, s1, c1) in product(edge_types, repeat=2):
        if g0 + g1 != 1:
            continue
        one = derive_from_rigid_equations(g0, s0, c0, g1, s1, c1, 0)
        two = derive_from_rigid_equations(g0, s0, c0, g1, s1, c1, 1)
        assert one == two

    print("PASS: 18 physical relay cases, 10 distinct exact masks, "
          "all residue equations and one-genuine loop quotient")


if __name__ == "__main__":
    main()
