#!/usr/bin/env python3
"""Exact ULC and coefficient-ratio scan for the reverse-parent mixture C_H."""
from argparse import ArgumentParser
from math import comb
from terminal_ulc_component_scan_agent68 import terminal_states, defect_polynomial


def scan(order):
    states = checks = failures = ratio_failures = 0
    first_ratio_failure = None
    for H in terminal_states(order):
        components = sum(value == rank for rank, value in enumerate(H, 1))
        if components != 1:
            continue
        states += 1
        B = defect_polynomial(H)
        A = defect_polynomial(H[:-1])
        C = tuple((B[j + 1] if j + 1 < len(B) else 0)
                  - (A[j + 1] if j + 1 < len(A) else 0)
                  for j in range(max(0, len(B) - 1)))
        degree = order - 2
        for d in range(1, degree):
            c0 = C[d - 1] if d - 1 < len(C) else 0
            c1 = C[d] if d < len(C) else 0
            c2 = C[d + 1] if d + 1 < len(C) else 0
            lhs = c1 * c1 * comb(degree, d - 1) * comb(degree, d + 1)
            rhs = c0 * c2 * comb(degree, d) ** 2
            checks += 1
            if lhs < rhs:
                failures += 1
        for j in range(1, min(len(A), len(C))):
            a0, a1 = A[j - 1], A[j]
            c0, c1 = C[j - 1], C[j]
            if a0 > 0 and a1 > 0 and c1 * a0 > c0 * a1:
                ratio_failures += 1
                if first_ratio_failure is None:
                    first_ratio_failure = (H, A, C, j)
                break
    return states, checks, failures, ratio_failures, first_ratio_failure


def main():
    parser = ArgumentParser()
    parser.add_argument('--max-order', type=int, default=13)
    args = parser.parse_args()
    for n in range(4, args.max_order + 1):
        print(n, scan(n))


if __name__ == '__main__':
    main()
