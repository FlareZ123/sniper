#!/usr/bin/env python3
"""Exact diagnostics for Agent29's production-tree degree theorems.

The analytic proofs and Lean finite-counting proof are separate.  This program
uses only Python's standard library.  It compares a direct degree-production
recurrence with the closed cohort formula and checks the integer tail-count
inequalities.  Floating-point rates at the end are diagnostics, not premises.
"""
from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
from math import factorial, lgamma, log, prod


def active_children(lam, level):
    return 1 if level == 0 else max(1, lam.numerator * level // lam.denominator)


def cohort_histogram(lam, n):
    active = [1]
    for level in range(n):
        active.append(active[-1] * active_children(lam, level))
    out = Counter({n + 1: active[n]})
    for s in range(1, n):
        exits = s + 1 - active_children(lam, s)
        degree = max(1, 2 * s + 1 - n)
        out[degree] += active[s] * exits * factorial(s) // factorial(degree)
    return out


def production_histograms(lam, limit):
    active, inactive = 1, Counter()
    answer = []
    for n in range(limit + 1):
        out = inactive.copy()
        out[n + 1] += active
        answer.append(out)
        a = active_children(lam, n)
        b = n + 1 - a
        nxt = Counter()
        if b:
            assert n >= 1
            nxt[n] += active * b
        for degree, count in inactive.items():
            nxt[max(1, degree - 1)] += count * degree
        active *= a
        inactive = nxt
    return answer


def rate(mu, x):
    return ((x * log(x / mu)) if x else 0.0) - (1 + x) * log((1 + x) / (1 + mu))


def check(mu, limit):
    lam = (2 * mu / (1 + mu)) ** 2
    levels = production_histograms(lam, limit)
    counts = [sum(hist.values()) for hist in levels]
    atoms = forward = backward = 0
    for n, hist in enumerate(levels):
        exact = cohort_histogram(lam, n)
        assert hist == exact, (mu, n, hist, exact)
        assert min(hist) >= 1 and max(hist) <= n + 1
        atoms += len(hist)
        if n < limit:
            assert sum(d * count for d, count in hist.items()) == counts[n + 1]
        # Both +/-1 edge bounds are literal in the production recurrence.
        a = active_children(lam, n)
        assert 1 <= a <= n + 1
        if n >= 1:
            assert a <= n
    for n in range(2, limit + 1):
        hist = levels[n]
        for h in (1, 2, 5, 10):
            for M in range(1, n + 2):
                if h <= M and n + h <= limit:
                    high = sum(count for d, count in hist.items() if d >= M)
                    assert high * prod(range(M - h + 1, M + 1)) <= counts[n + h]
                    forward += 1
                if h <= n:
                    low = sum(count for d, count in hist.items() if d <= M)
                    assert low <= counts[n - h] * prod(range(M + 1, M + h + 1))
                    backward += 1
    n = limit
    mu_float = float(mu)
    error = log(counts[n]) - lgamma(n + 1) - n * log(mu_float)
    atom_error = max(abs(log(count) - log(counts[n]) +
                         n * rate(mu_float, d / (n + 1)))
                     for d, count in levels[n].items())
    print(f"PASS mu={mu} lambda={lam} levels={limit + 1} atoms={atoms} "
          f"forward={forward} backward={backward}")
    print(f"DIAGNOSTIC n={n}: coefficient_error/log(n+1)="
          f"{error/log(n+1):.6f}; max_atom_error/log(n+1)="
          f"{atom_error/log(n+1):.6f}")
    return atoms, forward, backward


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=160)
    args = parser.parse_args()
    assert args.max_n >= 10
    totals = [0, 0, 0]
    for mu in (Fraction(1), Fraction(1, 3), Fraction(1, 2),
               Fraction(1, 5), Fraction(2, 3)):
        values = check(mu, args.max_n)
        totals = [a + b for a, b in zip(totals, values)]
    print("ALL EXACT CHECKS PASS:", dict(zip(
        ("atoms", "forward_count_inequalities", "backward_count_inequalities"), totals)))


if __name__ == "__main__":
    main()
