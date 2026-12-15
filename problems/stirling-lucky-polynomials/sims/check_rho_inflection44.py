#!/usr/bin/env python3
"""Exact finite regression for the P47 conditional maximum-slack curvature.

This checks an observed one-inflection pattern through order 13 only. It is
finite evidence, not an all-order proof of the curvature conjecture.
"""
from collections import Counter
from math import factorial, prod


def admissible_states(n):
    def rec(i, previous, prefix):
        if i > n:
            yield tuple(prefix)
            return
        for x in range(previous, i + 1):
            yield from rec(i + 1, x, prefix + [x])
    yield from rec(1, 1, [])


def is_admissible(state):
    return all(x <= i for i, x in enumerate(state, 1))


def add_scaled(dst, src, scale=1, shift=0):
    need = len(src) + shift
    if len(dst) < need:
        dst.extend([0] * (need - len(dst)))
    for i, value in enumerate(src):
        dst[i + shift] += scale * value


def trim(poly):
    while poly and poly[-1] == 0:
        poly.pop()
    return poly


def enumerate_rows(limit):
    history = {(): [1]}
    rows = {}
    for n in range(1, limit + 1):
        current = {}
        for state in admissible_states(n):
            polynomial = []
            add_scaled(polynomial, history[state[:-1]], shift=1)
            multiplicities = Counter(state)
            maximum = state[-1]
            for value, multiplicity in multiplicities.items():
                if multiplicity < 2:
                    continue
                remainder = list(state)
                remainder.remove(value)
                remainder.remove(value)
                for appended in range(maximum, n):
                    parent = tuple(sorted(remainder + [appended]))
                    if is_admissible(parent):
                        add_scaled(polynomial, history[parent], multiplicity - 1)
            current[state] = trim(polynomial)

        total = []
        max_weighted = []
        for state, polynomial in current.items():
            add_scaled(total, polynomial)
            add_scaled(max_weighted, polynomial, state[-1])
        assert sum(total) == prod(range(1, 2 * n, 2))
        assert total[1] == factorial(n - 1)
        if n >= 2:
            exact_max_n_q2 = sum(
                polynomial[2] if len(polynomial) > 2 else 0
                for state, polynomial in current.items() if state[-1] == n
            )
            assert exact_max_n_q2 == factorial(n - 2)
        rows[n] = (total, max_weighted, len(current))
        history.update(current)
    return rows


def curvature_numerator(total, max_weighted, n, k):
    # rho_k = (n*a_k - sum_H max(H)[q^k]F_H) / a_k.
    a0, a1, a2 = total[k - 1], total[k], total[k + 1]
    s0 = n * a0 - max_weighted[k - 1]
    s1 = n * a1 - max_weighted[k]
    s2 = n * a2 - max_weighted[k + 1]
    # Exact numerator of rho_(k+1) - 2 rho_k + rho_(k-1).
    return s2 * a0 * a1 - 2 * s1 * a0 * a2 + s0 * a1 * a2


def main():
    limit = 13
    rows = enumerate_rows(limit)
    for n in range(3, limit + 1):
        total, max_weighted, state_count = rows[n]
        peak = max(range(1, len(total)), key=total.__getitem__)
        assert total.count(max(total)) == 1, (n, "non-unique peak")
        switch = n // 2 + 1
        for k in range(2, n):
            numerator = curvature_numerator(total, max_weighted, n, k)
            if k <= switch:
                assert numerator < 0, (n, peak, k, "expected negative curvature")
            else:
                assert numerator > 0, (n, peak, k, "expected positive curvature")
        print(f"n={n}: states={state_count}, peak={peak}, "
              f"curvature switch={switch + 1 if switch + 1 < n else 'none'} PASS")
    print("PASS: exact recurrence totals, first coefficient, and maximum-n q^2 stratum")
    print("PASS: strict one-inflection curvature pattern for every order 3..13")
    print("SCOPE: finite exact evidence only; no all-order curvature or P47 proof")


if __name__ == "__main__":
    main()
