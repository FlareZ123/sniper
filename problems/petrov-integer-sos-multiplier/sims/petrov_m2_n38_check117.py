#!/usr/bin/env python3
"""Exact certificate calculations for the N=38 four-square obstruction."""

import json
from math import isqrt
from petrov_first_interval_check117 import check_integral_polynomials


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def determinant(squared_v_norm):
    S = squared_v_norm
    assert S % 2 == 0
    return 38 * (S * (38 - 2 * S) - (19 - S) ** 2) - S * (S // 2) ** 2


def run():
    det_table = {S: determinant(S) for S in range(2, 20, 2)}
    assert det_table == {
        2: -8400, 4: -4006, 6: -548, 8: 1962, 10: 3512,
        12: 4090, 14: 3684, 16: 2282, 18: -128,
    }
    primes = {8: 109, 10: 439, 12: 409, 14: 307, 16: 163}
    assert {S for S, D in det_table.items() if D >= 0} == set(primes)
    obstructions = []
    for S, p in primes.items():
        D = det_table[S]
        assert prime(p)
        assert (38 * S) % p != 0
        assert D % p == 0 and D % (p * p) != 0
        residue = (-38 * S) % p
        euler = pow(residue, (p - 1) // 2, p)
        assert euler == p - 1
        obstructions.append({
            "S": S, "determinant": D, "prime": p,
            "cofactor": D // p, "residue": residue, "euler_test": euler,
        })

    # Each row is (quadratic coefficient in q, linear coefficient, q-basis constant).
    check_integral_polynomials(2, 38, [
        (0, 2, 5), (0, 1, 4), (2, -1, -3), (3, -1, -1), (5, 1, 1),
    ])
    check_integral_polynomials(2, 76, [
        (0, 0, 1), (1, -3, -8), (1, -2, -5), (5, 1, 4), (7, 0, -2),
    ])
    return {
        "complete_gram_parameter_table": det_table,
        "all_five_prime_nonresidue_obstructions": "PASS",
        "obstructions": obstructions,
        "five_square_identities_at_38_and_76": "PASS",
        "scope": "Exact arithmetic supporting the finite-field lemma and descent proved in the note.",
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
