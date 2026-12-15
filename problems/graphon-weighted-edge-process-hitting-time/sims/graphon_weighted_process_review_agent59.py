#!/usr/bin/env python3
"""Finite numerical regressions for Agent 59's independent graphon review.

These checks pin the exact candidate manuscript blob and test the asymptotic
scales used in the proof. They are reproducibility diagnostics, not a proof
of the limiting statements.
"""
from hashlib import sha1
from math import comb, exp, floor, lgamma, log, log1p
from pathlib import Path

PROOF = Path("problems/graphon-weighted-edge-process-hitting-time/results/weighted-edge-process-counterexample-agent49.md")
EXPECTED_BLOB = "9a96702ae9e966fd27ba59de7b14f447d8fc252b"


def git_blob_sha(path):
    data = path.read_bytes()
    return sha1(b"blob " + str(len(data)).encode() + b"\\0" + data).hexdigest()


def sizes(j):
    n = 4
    for _ in range(1, j):
        n *= n
    return n


def tail_mass_upper(n):
    # n_{j+1}=n_j^2 and all later ratios are at most 1/n_{j+1}.
    return (1.0 / (n * n)) / (1.0 - 1.0 / (n * n))


def log_event_probability_lower(n, k):
    q = tail_mass_upper(n)
    b = 1.0 - 1.0 / n - q
    log_choose_times_power = sum(log(n - i) - log(n) for i in range(k + 1)) - lgamma(k + 2)
    return log_choose_times_power + (n - k - 1) * log1p(-1.0 / n - q)


def log_binomial_lower_tail(m, k):
    # log P[Bin(m-1, 1-e^-1) < k], evaluated with log-sum-exp.
    p = 1.0 - exp(-1.0)
    q = exp(-1.0)
    terms = []
    for r in range(k):
        log_choose = lgamma(m) - lgamma(r + 1) - lgamma(m - r)
        terms.append(log_choose + r * log(p) + (m - 1 - r) * log(q))
    top = max(terms)
    return top + log(sum(exp(t - top) for t in terms))


def main():
    assert git_blob_sha(PROOF) == EXPECTED_BLOB, "candidate proof bytes differ from pinned revision"
    assert sizes(1) == 4 and sizes(2) == 16 and sizes(3) == 256 and sizes(4) == 65536
    for j in range(2, 8):
        n = sizes(j)
        q = tail_mass_upper(n)
        assert n * q <= 1.0 / (n * (1.0 - 1.0 / (n * n)))
        assert q > 0 and 1.0 - 1.0 / n - q > 0

    # Poisson event probability and all high-probability error terms.
    for k in (1, 2, 3, 5, 8, 10):
        n = sizes(4)
        n_prev = sizes(3)
        q = tail_mass_upper(n)
        b = 1.0 - 1.0 / n - q
        log_p_event = log_event_probability_lower(n, k)
        log_p_limit = -1.0 - lgamma(k + 2)
        assert log_p_event > log_p_limit + log(0.90), (k, log_p_event, log_p_limit)

        # Conditional means after fixing K+1 points in A_j and no points in R_j.
        mu_min = (n - k - 1) / (n_prev * b)
        lambda0_lower = 1.0 - 0.25 - (1.0 / 16.0) / (1.0 - 1.0 / 16.0)
        mu_core_lower = (n - k - 1) * lambda0_lower / b
        count_failure = (j_count_bound(4) * exp(-mu_min / 8.0)
                         + exp(-mu_core_lower / 8.0))
        assert count_failure < 1e-20, (k, count_failure)

        m = floor(mu_min / 2.0)
        assert m >= 100
        log_vertex_bad = log_binomial_lower_tail(m, k)
        log_all_bad = log(n) + log_vertex_bad
        assert log_all_bad < -20.0, (k, log_all_bad)

        cross_failure = (k + 1) / (n * n)
        assert cross_failure < 1e-8
        clique_probability = (1.0 - exp(-1.0)) ** comb(k + 1, 2)
        assert 0.0 < clique_probability < 1.0

    print("graphon weighted-process proof-pinned regression: PASS")
    print("checked: exact manuscript blob, tail-mass scale, conditioned block means,")
    print("Chernoff population bound, uniform internal-degree tail, cross-edge bound,")
    print("and positive isolated-clique probability for K=1,2,3,5,8,10.")
    print("Finite checks support the estimates; the asymptotic proof remains analytic.")


def j_count_bound(j):
    return j


if __name__ == "__main__":
    main()
