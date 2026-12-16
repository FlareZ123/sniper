#!/usr/bin/env python3
"""Short-row exact diagnostics for dyadic-two-adic-agent143.md.

Computes a_(2^m) via the already-proved dyadic polynomial row transfer,
never by scanning the original recurrence to 2^m.
"""


def rows_and_u(max_exponent, precision):
    modulus = 1 << precision
    rows = [[1]]
    u = []
    for n in range(max_exponent + 1):
        new = [1] + [0] * (n + 1)
        for i, coefficient in enumerate(rows[n]):
            for j, lower in enumerate(rows[i]):
                new[j + 1] = (new[j + 1] + coefficient * lower) % modulus
        rows.append(new)
        derivative = sum(j * c * (-1 if j % 2 == 0 else 1)
                         for j, c in enumerate(new) if j) % modulus
        u.append((derivative if n % 2 == 0 else -derivative) % modulus)
    return rows, u


def check():
    precision = 10
    max_exponent = 160
    rows, u = rows_and_u(max_exponent, precision)
    for n, row in enumerate(rows):
        for j in range(1, n):
            assert row[j] % (1 << min(j, precision)) == 0, (n, j)
    residues = {}
    checks = 0
    for k in range(2, precision + 1):
        modulus = 1 << k
        start = 2 * k - 1
        xi = (start - u[start]) % modulus
        residues[k] = xi
        if k > 2:
            assert xi % (1 << (k - 1)) == residues[k - 1]
        for m in range(2 * k - 2, max_exponent - 1):
            assert (u[m + 2] - u[m] - 2) % modulus == 0, (k, m)
            if m % 2:
                assert (u[m] - m + xi) % modulus == 0
            checks += 1
    assert [residues[k] for k in range(2, 10)] == [1, 1, 1, 1, 1, 65, 65, 321]
    assert u[65] % 512 == 256
    print({"dyadic_exponents_through": max_exponent,
           "maximum_modulus_bits": precision,
           "xi_residues": residues,
           "affine_law_diagnostics": checks,
           "a_at_2pow65_mod512": u[65] % 512,
           "result": "PASS",
           "complete_zero_classification": "UNPROVED"})


if __name__ == "__main__":
    check()
