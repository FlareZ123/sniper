#!/usr/bin/env python3
"""Exact checks for the all-lucky conditional maximum-slack formula."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import comb


def admissible_states(n):
    def rec(i, previous, prefix):
        if i > n:
            yield tuple(prefix)
            return
        for x in range(previous, i + 1):
            yield from rec(i + 1, x, prefix + [x])
    yield from rec(1, 1, [])


def ballot_cutoff_count(n, u):
    """Count weakly increasing h_i <= i with max(h) <= u."""
    if not (1 <= u <= n):
        return 0
    first = comb(n + u - 1, u - 1)
    second = comb(n + u - 1, u - 2) if u >= 2 else 0
    return first - second


def check_ballot_counts(max_n=12):
    for n in range(1, max_n + 1):
        by_max = [0] * (n + 1)
        total = 0
        for state in admissible_states(n):
            total += 1
            by_max[state[-1]] += 1
        cumulative = 0
        for u in range(1, n + 1):
            cumulative += by_max[u]
            assert cumulative == ballot_cutoff_count(n, u), (
                n, u, cumulative, ballot_cutoff_count(n, u)
            )
        catalan = comb(2 * n, n) // (n + 1)
        assert total == catalan
        assert cumulative == catalan


def check_top_slack_formula(max_n=1000):
    for n in range(1, max_n + 1):
        catalan = comb(2 * n, n) // (n + 1)
        slack_sum = sum(ballot_cutoff_count(n, u) for u in range(1, n))
        assert (n + 2) * slack_sum == 2 * (n - 1) * catalan


def check_tail_product(max_n=100):
    for n in range(1, max_n + 1):
        catalan = comb(2 * n, n) // (n + 1)
        product = Fraction(1)
        for slack in range(n):
            product *= Fraction(n - slack, 2 * n - slack)
            count = ballot_cutoff_count(n, n - slack)
            tail = Fraction(count, catalan)
            expected_tail = (slack + 2) * product
            assert tail == expected_tail, (n, slack, tail, expected_tail)
            assert tail <= Fraction(slack + 2, 2 ** (slack + 1))


def add_scaled(dst, src, scale=1, shift=0):
    need = len(src) + shift
    if len(dst) < need:
        dst.extend([0] * (need - len(dst)))
    for i, value in enumerate(src):
        dst[i + shift] += scale * value


def exact_slack_row(n):
    """Independent reverse-history DP for exact conditional slack at one order."""
    history = {(): [1]}
    for order in range(1, n + 1):
        current = {}
        for state in admissible_states(order):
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
                for appended in range(maximum, order):
                    parent = tuple(sorted(remainder + [appended]))
                    if all(x <= i for i, x in enumerate(parent, 1)):
                        add_scaled(
                            polynomial, history[parent],
                            scale=multiplicity - 1
                        )
            while polynomial and polynomial[-1] == 0:
                polynomial.pop()
            current[state] = polynomial
        history.update(current)

    exact_by_max = defaultdict(list)
    for state, polynomial in history.items():
        if len(state) == n:
            exact_by_max[state[-1]].append(polynomial)
    full = [0] * (n + 1)
    for polynomials in exact_by_max.values():
        for polynomial in polynomials:
            add_scaled(full, polynomial)
    cutoff_sum = [0] * (n + 1)
    for maximum in range(1, n):
        for polynomial in exact_by_max[maximum]:
            add_scaled(cutoff_sum, polynomial, scale=n - maximum)
    return full, cutoff_sum


def check_terminal_coefficient_drop(max_n=10):
    for n in range(3, max_n + 1):
        full, _ = exact_slack_row(n)
        catalan = comb(2 * n, n) // (n + 1)
        assert full[n] == catalan
        assert full[n - 1] >= catalan + 3, (n, full[n - 1], catalan)


def check_curvature_counterexample():
    full, cutoff_sum = exact_slack_row(5)
    rho = {k: Fraction(cutoff_sum[k], full[k]) for k in range(1, 6)}
    assert rho == {
        1: Fraction(4),
        2: Fraction(331, 97),
        3: Fraction(1138, 417),
        4: Fraction(127, 67),
        5: Fraction(8, 7),
    }
    curvature = rho[5] - 2 * rho[4] + rho[3]
    assert curvature == Fraction(15808, 195573) and curvature > 0
    return rho, curvature


def main():
    check_ballot_counts()
    check_top_slack_formula()
    check_tail_product()
    check_terminal_coefficient_drop()
    rho, curvature = check_curvature_counterexample()
    print("PASS: ballot cutoff counts agree with literal Catalan states through n=12")
    print("PASS: rho[n,n] = 2(n-1)/(n+2), exact integer identity for n=1..1000")
    print("PASS: exact product-form slack tail and negative-binomial domination, n=1..100")
    print("PASS: one-B terminal coefficient bound a[n,n-1] >= Catalan(n)+3, n=3..10")
    print("PASS: exact reverse-history diagnostic refutes global concavity at n=5")
    print("rho_5:", ", ".join(f"{k}:{v}" for k, v in rho.items()))
    print("Delta^2 rho[4] =", curvature)


if __name__ == "__main__":
    main()
