#!/usr/bin/env python3
"""Exact support for the global first-tail companion to MO511146."""

from fractions import Fraction
from math import comb, prod
import json


def source_y(N, a, b):
    C = comb(2 * N, N)
    if b <= N:
        B = Fraction(C * 2 ** (2 * N - a - b + 1) * (b - a) ** 2
                     * comb(N, a) * comb(N, b), (N + 1 - a) * (N + 1 - b))
    else:
        assert b == N + 1
        B = Fraction(C * 2 ** (N - a) * comb(N, a) * (N + 1 - a), N + 1)
    return B * prod(2 * N + 2 - i for i in range(N + 2) if i not in (a, b))


def integral(L):
    return sum((Fraction((-1) ** (L - 1 - j) * 2 ** j * comb(L - 1, j),
                         (L + j) * (L + j + 1)) for j in range(L)), Fraction(0))


def run():
    rows = []
    pair_terms = 0
    for N in range(1, 21):
        L = N + 1
        direct = Fraction(0)
        local = []
        for a in range(L):
            tail = Fraction(0)
            for b in range(a + 1, L + 1):
                tail += (-1) ** (b - a - 1) * source_y(N, a, b)
                pair_terms += 1
            direct += tail
            local.append(tail)
        predicted = Fraction(comb(2 * N, N) * prod(range(L, 2 * L + 1)), L) * integral(L)
        assert direct == predicted
        assert (direct == 0) == (N == 1)
        assert direct >= 0
        if N <= 8:
            rows.append({'N': N, 'global_tail': str(direct),
                         'negative_individual_first_tails': sum(x < 0 for x in local),
                         'integral': str(integral(L))})
    for L in range(2, 101):
        value = integral(L)
        assert value >= 0 and ((value == 0) == (L == 2))
    return {
        'status': 'pass',
        'arithmetic': 'exact integers and fractions.Fraction',
        'source_N_range': [1, 20],
        'source_pair_terms': pair_terms,
        'exact_identity_cases': 20,
        'integral_L_range': [2, 100],
        'integral_sign_cases': 99,
        'unique_equality_N': 1,
        'small_rows': rows,
        'scope': 'Finite support for the proved general integral identity; no exhaustive-proof claim.'
    }


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
