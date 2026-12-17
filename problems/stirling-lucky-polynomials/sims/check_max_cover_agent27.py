#!/usr/bin/env python3
"""Exact small-order check for the conditional-maximum covering obstruction."""
from collections import Counter, defaultdict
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


def enumerate_rows(N):
    history = {(): [1]}
    rows = {}
    for n in range(1, N + 1):
        exact = defaultdict(list)
        current = {}
        for H in admissible_states(n):
            polynomial = []
            add_scaled(polynomial, history[H[:-1]], shift=1)
            multiplicities = Counter(H)
            maximum = H[-1]
            for v, multiplicity in multiplicities.items():
                if multiplicity < 2:
                    continue
                remainder = list(H)
                remainder.remove(v)
                remainder.remove(v)
                for u in range(maximum, n):
                    parent = tuple(sorted(remainder + [u]))
                    if is_admissible(parent):
                        add_scaled(polynomial, history[parent], multiplicity - 1)
            current[H] = trim(polynomial)
            exact[maximum].append(current[H])
        history.update(current)

        cumulative = {}
        running = []
        for cutoff in range(1, n + 1):
            for polynomial in exact[cutoff]:
                add_scaled(running, polynomial)
            cumulative[cutoff] = trim(running[:])

        full = cumulative[n]
        assert sum(full) == prod(range(1, 2 * n, 2))
        assert full[1] == factorial(n - 1)
        if n >= 2:
            exact_max_n_q2 = sum(p[2] if len(p) > 2 else 0 for p in exact[n])
            assert exact_max_n_q2 == factorial(n - 2)
        rows[n] = cumulative
    return rows


def main():
    rows = enumerate_rows(12)
    row = rows[3]
    full = row[3]
    cutoff1 = row[1]
    cutoff2 = row[2]
    assert cutoff1[1] == full[1] == 2
    assert cutoff2[2] == 7 and full[2] == 8
    assert cutoff1[1] * full[2] > cutoff2[2] * full[1]
    print("PASS: exact recurrence totals match (2n-1)!! through n=12")
    print("PASS: [q]T_n=(n-1)! and exact-max-n [q^2]=(n-2)! through n=12")
    print("COUNTEREXAMPLE: n=3, k=1, u=1: F_1(1)=1 > F_2(2)=7/8")
    print("rows: T_3,1 =", cutoff1, "T_3,2 =", cutoff2, "T_3 =", full)


if __name__ == "__main__":
    main()
