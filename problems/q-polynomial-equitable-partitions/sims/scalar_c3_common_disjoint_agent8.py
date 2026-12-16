#!/usr/bin/env python3
"""Exact discrete checks for Agent 8's common-disjoint-cover C3 theorem.

No graph enumeration, numerical-prime cutoff, external dependencies or solver
verdict is used. Infinite Fourier/rank statements remain analytic in the note.
"""

from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
import json


def partitions(n):
    def rec(prefix, maximum):
        if len(prefix) == n:
            yield tuple(prefix)
            return
        for value in range(maximum + 2):
            yield from rec(prefix + [value], max(maximum, value))
    if n:
        yield from rec([0], 0)
    else:
        yield ()


def pair_key(partition, pair):
    return tuple(sorted(partition[x] for x in pair))


def rectangle_check():
    """A=0,B=1,C=2; upper right is BB; two prime fibers commute."""
    alphabet = list(combinations_with_replacement(range(3), 2))
    bb = (1, 1)
    separated = [p for p in partitions(3) if p[0] != p[1]]
    examined = compatible = forbidden = 0
    for q, r in product(separated, repeat=2):
        for ll, lr, ul in product(alphabet, repeat=3):
            examined += 1
            if not (pair_key(q, ll) == pair_key(q, lr)
                    and pair_key(q, ul) == pair_key(q, bb)
                    and pair_key(r, ll) == pair_key(r, ul)
                    and pair_key(r, lr) == pair_key(r, bb)):
                continue
            compatible += 1
            forbidden += 0 in ll
    assert forbidden == 0
    return dict(partition_pairs=len(separated)**2, examined=examined,
                compatible=compatible, forbidden_a_occurrences=forbidden)


def fixed_c_trace_check():
    """For a fixed C count, formal trace differences are nonzero j(A-B)."""
    alphabet = list(combinations_with_replacement(range(3), 2))
    checks = 0
    for x, y in combinations(alphabet, 2):
        if x.count(2) != y.count(2):
            continue
        diff = tuple(x.count(i) - y.count(i) for i in range(3))
        assert diff[0] != 0 and diff[1] == -diff[0] and diff[2] == 0
        assert abs(diff[0]) <= 2
        checks += 1
    return dict(distinct_same_c_pairs=checks)


def refines(a, b):
    return all(a[i] != a[j] or b[i] == b[j]
               for i in range(len(a)) for j in range(len(a)))


def high_label_check():
    """Grades 1..4 merge; a fifth grade is the only possible extra class."""
    opts = [(0, 0, 0, 0, 0), (0, 0, 0, 0, 1)]
    checked = 0
    for a, b in product(opts, repeat=2):
        assert refines(a, b) or refines(b, a)
        checked += 1
    bounds = {}
    for prime in (3, 5):
        multiples = [x for x in range(-8, 9) if x % prime == 0]
        # An arbitrary mean lies between the least and greatest entries.
        max_digit = max(abs(x) for x in multiples)
        difference = max(abs(x-y) for x in range(-8, 9) for y in multiples)
        assert difference == 8 + max_digit < 15
        bounds[str(prime)] = dict(nonzero_coordinate_bound=max_digit,
                                 four_anchor_bound=difference)
    return dict(partition_comparisons=checked, digit_bounds=bounds)


def odd_prime(n):
    return n >= 3 and n % 2 == 1 and all(n % d for d in range(3, int(n**0.5)+1, 2))


def foreign_product_check():
    # Under qr<=16 each positive prime is itself at most16; this finite
    # enumeration therefore proves the exact bounded arithmetic assertion.
    ps = [n for n in range(3, 17) if odd_prime(n)]
    choices = [(p, q) for p, q in combinations(ps, 2) if p*q <= 16]
    assert choices == [(3, 5)]
    assert [n for n in range(1, 17) if n % 15 == 0] == [15]
    assert 15*7 > 32
    return dict(odd_prime_pairs_at_product_16=choices,
                positive_multiples_of_15_at_bound_16=[15])


def radial_jump_crosscheck():
    """Independent exact finite diagnostics of the analytic one-jump lemma.

    The proof in the manuscript is uniform; these samples are not its basis.
    """
    sequences = admissible = 0
    for p in (7, 11, 13, 17):
        for exponent in range(1, 6):
            for h in range(1, exponent+1):
                gap = 15*p**h
                for tail in product((0, gap, 2*gap), repeat=exponent):
                    if all(x == 0 for x in tail):
                        continue
                    sequences += 1
                    b = (0,) + tail
                    a = [Fraction(0) for _ in range(exponent+2)]
                    for i in range(exponent, 0, -1):
                        a[i] = a[i+1] + Fraction(b[i]-b[i-1], p**i)
                    if any(x.denominator != 1 or abs(x) > 16 for x in a[1:]):
                        continue
                    admissible += 1
                    assert b == tuple(0 if i < h else gap for i in range(exponent+1))
                    assert a[h] == 15
                    assert all(a[i] == 0 for i in range(h+1, exponent+2))
    assert admissible == 4*sum(range(1, 6))
    return dict(sample_sequences=sequences, admissible_one_jump_sequences=admissible)


def private_sizes(cover):
    answer = []
    for i, mask in enumerate(cover):
        others = 0
        for j, other in enumerate(cover):
            if i != j:
                others |= other
        answer.append((mask & ~others).bit_count())
    return tuple(sorted(answer))


def cover_check():
    """P bit0, Q bits1/2, R bits3/4; check the stated support reduction."""
    full = 31
    base = (1, 6, 24)
    checked = two_or_one = alternate = 0
    for extra in range(1, full+1):
        forbidden = extra.bit_count() >= 3 or (extra & 1 and extra.bit_count() >= 2)
        if not forbidden:
            continue
        checked += 1
        family = set(base + (extra,))
        if any(a == full for a in family) or any(a | b == full for a, b in combinations(family, 2)):
            two_or_one += 1
            continue
        alternatives = [c for c in combinations(family, 3)
                        if c[0] | c[1] | c[2] == full
                        and private_sizes(c).count(1) >= 2]
        assert alternatives
        alternate += 1
    # Saturation at q=bit1 creates q+R and makes u=bit2 private.
    saturation = (1, 6, 26)
    assert private_sizes(saturation) == (1, 1, 2)
    assert (6 & ~(1 | 26)) == 4
    # The swapped saturation makes the other partner private.
    assert private_sizes((1, 24, 14)) == (1, 1, 2)
    assert (24 & ~(1 | 14)) == 16
    return dict(forbidden_extra_masks=checked, small_covers=two_or_one,
                two_singleton_alternatives=alternate,
                explicit_saturation_covers=2)


def matching_check():
    edges = list(combinations(range(4), 2))
    matchings = [{(0, 1), (2, 3)}, {(0, 2), (1, 3)}, {(0, 3), (1, 2)}]
    families = []
    for bits in range(1 << len(edges)):
        graph = {e for i, e in enumerate(edges) if bits >> i & 1}
        ms = frozenset(i for i, matching in enumerate(matchings) if matching <= graph)
        if ms:
            families.append(ms)
    distribution = Counter(map(len, families))
    disjoint = 0
    for a, b in product(families, repeat=2):
        if a & b:
            continue
        disjoint += 1
        assert min(len(a), len(b)) == 1 and max(len(a), len(b)) <= 2
    assert distribution == {1: 27, 2: 9, 3: 1}
    return dict(graphs_with_matching=len(families),
                matching_count_distribution=dict(distribution),
                ordered_graph_pairs_with_disjoint_matchings=disjoint)


def main():
    report = dict(
        rectangle=rectangle_check(),
        fixed_c_trace=fixed_c_trace_check(),
        fifth_label_and_digits=high_label_check(),
        foreign_product=foreign_product_check(),
        radial_finite_diagnostic=radial_jump_crosscheck(),
        cover_structure=cover_check(),
        matching_structure=matching_check(),
        status="PASS: exact discrete checks; analytic proof remains in manuscript",
    )
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
