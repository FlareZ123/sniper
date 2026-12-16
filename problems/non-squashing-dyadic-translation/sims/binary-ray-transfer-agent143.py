#!/usr/bin/env python3
"""Exact and finite-precision binary transfers; no original-recurrence scan."""

from functools import lru_cache


@lru_cache(maxsize=None)
def coefficient_rows(length, precision=None):
    modulus = None if precision is None else 1 << precision
    rows = [[1]]
    for r in range(length):
        new = [1] + [0] * (r + 1)
        for i, coefficient in enumerate(rows[r]):
            for j, lower in enumerate(rows[i]):
                new[j + 1] += coefficient * lower
                if modulus is not None:
                    new[j + 1] %= modulus
        rows.append(new)
    return tuple(tuple(row) for row in rows)


def starting_vector(rows, length, modulus=None):
    values = []
    for exponent in range(length):
        derivative = sum(j * c * (-1 if j % 2 == 0 else 1)
                         for j, c in enumerate(rows[exponent + 1]) if j)
        value = derivative if exponent % 2 == 0 else -derivative
        values.append(value if modulus is None else value % modulus)
    return values


def append_digit(values, digit, rows, modulus=None):
    """Consume a digit and one coordinate, using only exact identities."""
    if digit == "0":
        result = values[1:]
    else:
        result = [sum((-1 if (j + 1 - i) % 2 else 1)
                      * rows[j + 1][i] * values[i]
                      for i in range(j + 2))
                  for j in range(len(values) - 1)]
    return result if modulus is None else [x % modulus for x in result]


def exact_a(index):
    if index < 0:
        raise ValueError("nonnegative index required")
    if index == 0:
        return 0
    length = index.bit_length()
    rows = coefficient_rows(length)
    values = starting_vector(rows, length)
    for digit in bin(index)[3:]:
        values = append_digit(values, digit, rows)
    assert len(values) == 1
    return values[0]


def modular_state(index, precision):
    if index < 1 or precision < 2:
        raise ValueError("positive index and precision at least two required")
    modulus = 1 << precision
    length = 2 * precision
    rows = coefficient_rows(length, precision)
    values = starting_vector(rows, length, modulus)
    for digit in bin(index)[3:]:
        extended = values + [(values[-2] + 2) % modulus]
        values = append_digit(extended, digit, rows, modulus)
    return values


def modular_a(index, precision):
    if index < 0:
        raise ValueError("nonnegative index required")
    # This is the distinguished prestart/zero state, not B(0).
    return 0 if index == 0 else modular_state(index, precision)[0]


def ray_residue(odd_part, precision):
    if odd_part < 1 or odd_part % 2 == 0:
        raise ValueError("positive odd part required")
    start = 2 * precision - 1
    return (start - modular_state(odd_part, precision)[start]) % (1 << precision)


def check():
    known = {0: 0, 1: 1, 2: 0, 6: 0, 26: -40, 42: 0,
             1806: 479354472128}
    for index, expected in known.items():
        assert exact_a(index) == expected, index

    # Selected bit patterns, not a scan of any interval of original indices.
    selected = list(known) + [3 << 9, 21 << 17, (1 << 53) + (1 << 17) + 6,
                             1 << 65, (1 << 127) + (1 << 65) + (1 << 17) + 42]
    exact_values = {index: exact_a(index) for index in selected}
    comparisons = 0
    for precision in range(2, 11):
        modulus = 1 << precision
        for index, value in exact_values.items():
            assert modular_a(index, precision) == value % modulus, (index, precision)
            comparisons += 1

    boundaries = 0
    residues = {}
    for odd_part in (1, 3, 5, 21, 257):
        residues[odd_part] = {}
        for precision in range(2, 11):
            modulus = 1 << precision
            xi = ray_residue(odd_part, precision)
            residues[odd_part][precision] = xi
            if precision > 2:
                assert xi % (1 << (precision - 1)) == residues[odd_part][precision - 1]
            for exponent in (2 * precision - 2, 2 * precision - 1):
                left = modular_a(odd_part << (exponent + 2), precision)
                right = modular_a(odd_part << exponent, precision)
                assert (left - right - 2) % modulus == 0
                boundaries += 1
        assert residues[odd_part][2] == 1
        assert residues[odd_part][3] == (1 + 4 * (odd_part >> 2).bit_count()) % 8

    value = exact_values[1 << 65]
    assert value % 512 == 256
    print({"selected_indices": len(selected),
           "largest_index_binary_length": max(selected).bit_length(),
           "exact_vs_finite_transfer_comparisons": comparisons,
           "uniform_cutoff_diagnostics": boundaries,
           "xi_mod1024_by_odd_part": {q: r[10] for q, r in residues.items()},
           "a_at_2pow65_binary_length": abs(value).bit_length(),
           "a_at_2pow65_mod512": value % 512,
           "result": "PASS", "complete_zero_classification": "UNPROVED"})


if __name__ == "__main__":
    check()
