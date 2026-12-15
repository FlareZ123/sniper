#!/usr/bin/env python3
"""Irreducible terminal-state and parent-mixture ULC scan."""
from argparse import ArgumentParser
from collections import Counter
from math import comb
from terminal_ulc_component_scan_agent68 import admissible, defect_polynomial


def irreducible_states(order, previous=1, prefix=()):
    if len(prefix) == order:
        yield prefix
        return
    rank = len(prefix) + 1
    upper = 1 if rank == 1 else rank - 1
    for value in range(previous, upper + 1):
        yield from irreducible_states(order, value, prefix + (value,))


def ulc_failure(coefficients, degree):
    for d in range(1, degree):
        a = coefficients[d - 1] if d - 1 < len(coefficients) else 0
        b = coefficients[d] if d < len(coefficients) else 0
        c = coefficients[d + 1] if d + 1 < len(coefficients) else 0
        if b * b * comb(degree, d - 1) * comb(degree, d + 1) < a * c * comb(degree, d) ** 2:
            return d, (a, b, c)
    return None


def scan(order):
    states = b_checks = c_checks = e_checks = 0
    b_failures = c_failures = e_failures = domination_failures = 0
    first_ratio_failure = None
    for H in irreducible_states(order):
        states += 1
        B = defect_polynomial(H)
        A = defect_polynomial(H[:-1])
        C = tuple((B[j + 1] if j + 1 < len(B) else 0)
                  - (A[j + 1] if j + 1 < len(A) else 0)
                  for j in range(max(0, len(B) - 1)))
        if ulc_failure(B, order - 1) is not None:
            b_failures += 1
        b_checks += order - 2

        if ulc_failure(C, order - 2) is not None:
            c_failures += 1
        c_checks += order - 3

        M = H[-1]
        D = 0
        for value, multiplicity in Counter(H).items():
            if multiplicity < 2:
                continue
            K = list(H)
            K.remove(value)
            K.remove(value)
            if admissible(tuple(K)):
                D += (order - M) * (multiplicity - 1)
        E = tuple(D * (A[j] if j < len(A) else 0)
                  - (C[j] if j < len(C) else 0)
                  for j in range(max(len(A), len(C))))
        if any(value < 0 for value in E):
            domination_failures += 1
        if ulc_failure(E, order - 2) is not None:
            e_failures += 1
        e_checks += order - 3

        for j in range(1, min(len(A), len(C))):
            a0, a1 = A[j - 1], A[j]
            c0, c1 = C[j - 1], C[j]
            if a0 > 0 and a1 > 0 and c1 * a0 > c0 * a1:
                if first_ratio_failure is None:
                    first_ratio_failure = (H, A, C, j)
                break
    return (states, b_checks, b_failures, c_checks, c_failures,
            e_checks, e_failures, domination_failures, first_ratio_failure)


def main():
    parser = ArgumentParser()
    parser.add_argument('--max-order', type=int, default=14)
    args = parser.parse_args()
    for order in range(4, args.max_order + 1):
        print(order, scan(order))


if __name__ == '__main__':
    main()
