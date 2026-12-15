#!/usr/bin/env python3
"""Independent exact audit of the WOWII 389a disjoint-repair certificates.

This uses direct local-state enumeration to validate the pair events, then a
separately written exact-rational implementation of the histogram envelope.
No graph enumeration is claimed or needed.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def fixed_pattern(H, s, L, r):
    """Probability of one prescribed 0/1 pattern on L positions, r ones."""
    return Q(C(H - L, s - r), C(H, s))


def fixed_bad_probability(H, s, d):
    """A vertex and its d neighbours: vertex absent, at most one neighbour present."""
    denominator = C(H, s)
    numerator = C(H - d - 1, s) + d * C(H - d - 1, s - 1)
    return Q(numerator, denominator)


def bernoulli_pattern(p, L, r):
    return p**r * (1 - p)**(L - r)


def fixed_pair_probability(H, s, i, j, c, adjacent):
    """Count successful local patterns by choosing the selected positions."""
    if adjacent:
        L = i + j - c
        patterns_with_two_selected = (i - 1 - c) * (j - 1 - c)
        patterns_with_one_selected = c
    else:
        L = i + j - c + 2
        patterns_with_two_selected = (i - c) * (j - c)
        patterns_with_one_selected = c if c >= 2 else 0
    numerator = (patterns_with_two_selected * C(H - L, s - 2)
                 + patterns_with_one_selected * C(H - L, s - 1))
    return Q(numerator, C(H, s))


def bernoulli_pair_probability(p, i, j, c, adjacent):
    if adjacent:
        L = i + j - c
        return ((i - 1 - c) * (j - 1 - c) * bernoulli_pattern(p, L, 2)
                + c * bernoulli_pattern(p, L, 1))
    L = i + j - c + 2
    return ((i - c) * (j - c) * bernoulli_pattern(p, L, 2)
            + (c * bernoulli_pattern(p, L, 1) if c >= 2 else 0))


def direct_fixed_pair(H, s, i, j, c, adjacent):
    """Enumerate all s-subsets for one abstract pair-neighbourhood type."""
    common = set(range(2, 2 + c))
    if adjacent:
        left_only = set(range(2 + c, 2 + c + i - 1 - c))
        right_only = set(range(2 + c + i - 1 - c,
                               2 + c + i - 1 - c + j - 1 - c))
        left_neighbours = {1} | common | left_only
        right_neighbours = {0} | common | right_only
    else:
        left_only = set(range(2 + c, 2 + c + i - c))
        right_only = set(range(2 + c + i - c,
                               2 + c + i - c + j - c))
        left_neighbours = common | left_only
        right_neighbours = common | right_only
    L = 2 + len(common) + len(left_only) + len(right_only)
    assert L == (i + j - c if adjacent else i + j - c + 2)
    successes = 0
    for chosen in combinations(range(H), s):
        S = set(chosen)
        if 0 in S or 1 in S:
            continue
        if sum(v in S for v in left_neighbours) != 1:
            continue
        if sum(v in S for v in right_neighbours) != 1:
            continue
        if not adjacent and not (common - S):
            continue
        successes += 1
    return Q(successes, C(H, s))


def direct_bernoulli_pair(p, i, j, c, adjacent):
    common = set(range(2, 2 + c))
    if adjacent:
        left_only = set(range(2 + c, 2 + c + i - 1 - c))
        right_only = set(range(2 + c + i - 1 - c,
                               2 + c + i - 1 - c + j - 1 - c))
        left_neighbours = {1} | common | left_only
        right_neighbours = {0} | common | right_only
    else:
        left_only = set(range(2 + c, 2 + c + i - c))
        right_only = set(range(2 + c + i - c,
                               2 + c + i - c + j - c))
        left_neighbours = common | left_only
        right_neighbours = common | right_only
    L = 2 + len(common) + len(left_only) + len(right_only)
    answer = Q(0)
    for mask in range(1 << L):
        selected = {v for v in range(L) if (mask >> v) & 1}
        if 0 in selected or 1 in selected:
            continue
        if sum(v in selected for v in left_neighbours) != 1:
            continue
        if sum(v in selected for v in right_neighbours) != 1:
            continue
        if not adjacent and not (common - selected):
            continue
        answer += bernoulli_pattern(p, L, len(selected))
    return answer


def audit_local_events():
    H = 10
    fixed_cases = 0
    bernoulli_cases = 0
    p = Q(2, 5)
    for i in range(2, 5):
        for j in range(i, 5):
            for c in range(1, i + 1):
                for s in range(1, H + 1):
                    direct = direct_fixed_pair(H, s, i, j, c, False)
                    formula = fixed_pair_probability(H, s, i, j, c, False)
                    assert direct == formula, ("fixed nonadjacent", i, j, c, s, direct, formula)
                    fixed_cases += 1
                direct = direct_bernoulli_pair(p, i, j, c, False)
                formula = bernoulli_pair_probability(p, i, j, c, False)
                assert direct == formula, ("Bernoulli nonadjacent", i, j, c, direct, formula)
                bernoulli_cases += 1
            for c in range(i):
                for s in range(1, H + 1):
                    direct = direct_fixed_pair(H, s, i, j, c, True)
                    formula = fixed_pair_probability(H, s, i, j, c, True)
                    assert direct == formula, ("fixed adjacent", i, j, c, s, direct, formula)
                    fixed_cases += 1
                direct = direct_bernoulli_pair(p, i, j, c, True)
                formula = bernoulli_pair_probability(p, i, j, c, True)
                assert direct == formula, ("Bernoulli adjacent", i, j, c, direct, formula)
                bernoulli_cases += 1
    for d in range(2, 8):
        for s in range(1, H + 1):
            bad = 0
            for chosen in combinations(range(H), s):
                S = set(chosen)
                if 0 not in S and sum(v in S for v in range(1, d + 1)) <= 1:
                    bad += 1
            assert Q(bad, C(H, s)) == fixed_bad_probability(H, s, d)
            fixed_cases += 1
        L = d + 1
        total = Q(0)
        for mask in range(1 << L):
            S = {v for v in range(L) if (mask >> v) & 1}
            if 0 not in S and sum(v in S for v in range(1, L)) <= 1:
                total += bernoulli_pattern(p, L, len(S))
        expected = bernoulli_pattern(p, L, 0) + d * bernoulli_pattern(p, L, 1)
        assert total == expected
        bernoulli_cases += 1
    return fixed_cases, bernoulli_cases


def profile(k, D, probability):
    """Rebuild each b_d from its full defining finite minimum."""
    f = {d: probability(d + 1, 0) + d * probability(d + 1, 1)
         for d in range(k, D + 2)}
    b = {}
    for d in range(k, D + 1):
        candidates = [f[t] for t in range(k, d + 1)]
        for i in range(k, d + 1):
            for j in range(i, d + 1):
                candidates.extend(bernoulli_pair_probability_from_prob(
                    probability, i, j, c, False) for c in range(1, i + 1))
                candidates.extend(bernoulli_pair_probability_from_prob(
                    probability, i, j, c, True) for c in range(i))
        b[d] = min(candidates)
    b[D + 1] = Q(0)
    for d in range(k, D + 1):
        assert f[d] >= b[d] / 2
        assert f[d] - f[d + 1] >= (b[d] - b[d + 1]) / 2
    return f, b


def bernoulli_pair_probability_from_prob(probability, i, j, c, adjacent):
    if adjacent:
        L = i + j - c
        return ((i - 1 - c) * (j - 1 - c) * probability(L, 2)
                + c * probability(L, 1))
    L = i + j - c + 2
    return ((i - c) * (j - c) * probability(L, 2)
            + (c * probability(L, 1) if c >= 2 else 0))


def saturated_prefix(k, d, N):
    weight = sum(range(k + 1, d + 2))
    return max(Q(0), Q(weight - N, 2 * (d + 1)))


def paired_upper(q, k, probability, seed, D=None):
    N = 4 * (q - k + 1)
    D = k + N - 1 if D is None else min(D, k + N - 1)
    f, b = profile(k, D, probability)
    baseline = seed + sum(f[d] for d in range(k, k + N))
    savings = sum((b[d] - b[d + 1]) * saturated_prefix(k, d, N)
                  for d in range(k, D + 1))
    return baseline - savings, baseline, savings


def bernoulli_upper(q, p):
    def prob(L, r):
        return bernoulli_pattern(p, L, r)
    N = 4 * (q - 3)
    return paired_upper(q, 4, prob, p * N)


def fixed_paired_upper(M, q, s):
    N = 4 * (q - 3)
    H = M * N
    den = C(H, s)
    def prob(L, r):
        return Q(C(H - L, s - r), den)
    return paired_upper(q, 4, prob, Q(s, M))


def fixed_alteration_upper(M, q, a, k, s):
    H = 4 * M * (q - k + 1) + 3 * a
    den = C(H, s)
    assert den > 0 and s >= 2
    total = Q(a + s)
    remaining = H
    degree = k
    while remaining:
        multiplicity = min(M, remaining)
        bad = Q(C(H - degree - 1, s)
                + degree * C(H - degree - 1, s - 1), den)
        total += multiplicity * bad
        remaining -= multiplicity
        degree += 1
    return total


def audit_certificates():
    q3 = fixed_alteration_upper(2, 3, 4, 3, 7)
    assert q3 == Q(28069, 2040) and q3 < 14

    all_m = {}
    for q, p in ((8, Q(7, 25)), (12, Q(11, 50))):
        bound, baseline, saving = bernoulli_upper(q, p)
        assert bound < q
        all_m[q] = (bound, baseline, saving, q - bound)

    finite = []
    fixed_s = {9: [12, 18, 24, 31],
               10: [13, 20, 27, 34],
               11: [14, 21, 29, 36]}
    for q, samples in fixed_s.items():
        for M, s in enumerate(samples, 2):
            value = fixed_alteration_upper(M, q, 0, 4, s)
            assert value < M * q
            finite.append((q, M, s, value, M * q - value))

    paired_s = {9: [35, 42, 49, 55, 61],
                10: [40, 47, 53],
                11: [41, 49, 58, 65, 72, 80, 87, 94, 101, 109, 116, 123]}
    for q, samples in paired_s.items():
        for M, s in enumerate(samples, 6):
            value, baseline, saving = fixed_paired_upper(M, q, s)
            assert value < q
            finite.append((q, M, s, value, q - value))

    forced = []
    for M, a in ((4, 3), (3, 4)):
        for q in range(4, 19):
            target = M * (q + a)
            H = 4 * M * (q - 2) + 3 * a
            witnesses = [(s, fixed_alteration_upper(M, q, a, 3, s))
                         for s in range(2, min(H, target - a))]
            winners = [(s, value) for s, value in witnesses if value < target]
            assert winners, (M, a, q)
            s, value = min(winners, key=lambda row: row[0])
            forced.append((M, a, q, s, value, target - value))
    return q3, all_m, finite, forced


def main():
    fixed_cases, bernoulli_cases = audit_local_events()
    q3, all_m, finite, forced = audit_certificates()
    print("LOCAL EVENT REPLAY PASS:", fixed_cases, "fixed-size enumerations;",
          bernoulli_cases, "Bernoulli local enumerations")
    print("q=3 exact bound:", q3, "=", f"{float(q3):.12f}", "< 14")
    for q, row in all_m.items():
        bound, baseline, saving, slack = row
        print("all-M delta>=4 q=", q, "bound=", f"{float(bound):.12f}",
              "slack=", f"{float(slack):.12f}", "baseline=", f"{float(baseline):.12f}",
              "repair-saving=", f"{float(saving):.12f}")
    print("finite delta>=4 witnesses:", len(finite))
    print("  smallest normalized slack:", f"{float(min(row[4] for row in finite)):.12f}")
    print("forced-low witnesses:", len(forced))
    print("  minimum integer s per (M,a,q) found; smallest slack:",
          f"{float(min(row[5] for row in forced)):.12f}")
    print("ALL INDEPENDENT EXACT CERTIFICATES PASS")


if __name__ == "__main__":
    main()
