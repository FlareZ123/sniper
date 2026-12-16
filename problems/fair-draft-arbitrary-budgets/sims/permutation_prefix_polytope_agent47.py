#!/usr/bin/env python3
"""Exact diagnostics for Agent 47's last-occurrence prefix theorem.

No numerical optimizer is used.  Rational certificate arithmetic, tail
identities, prefix error bounds and final word defects are exact.
The diagnostic is not a finite premise of the analytic theorem.
"""

from fractions import Fraction as F
from itertools import combinations, permutations, product


def defect(word, observer, target, budget):
    retained = max(0, word.count(target) - budget)
    seen = value = 0
    heights = []
    for owner in word:
        if owner == observer:
            value -= 1
        elif owner == target:
            seen += 1
            value += seen <= retained
        heights.append(value)
    future = -10**30
    result = 0
    for owner, value in zip(reversed(word), reversed(heights)):
        future = max(future, value)
        result += value if owner in (observer, target) else future
    return result, max([0] + heights)


def suffix_scores(suffix, n):
    scores = [0] * n
    for index, owner in enumerate(suffix):
        scores[owner] += len(suffix) - index
    return scores


def tail_exact(n, h, counts, suffix, observer, target):
    """Formula (17), with pi = (0,...,n-1)."""
    assert [suffix.count(i) for i in range(n)] == list(counts)
    k = counts[target]
    p = observer + 1
    t = h - k
    if k == 0:
        active = 0
    elif observer < target:
        active = -k
    else:
        active = (n - 1) * k - (n - p)
    value = (active - suffix_scores(suffix, n)[observer]
             - len(suffix) * t - F(n * t * t, 2)
             - t * (F(n, 2) + 1 - p))
    assert value.denominator == 1
    return int(value)


def prefix_states(rounds, n):
    """State before each round: pairs whose last reverse round has passed."""
    assert rounds[-1] == tuple(range(n))
    pairs = list(combinations(range(n), 2))
    last = {ij: -1 for ij in pairs}
    for r, sigma in enumerate(rounds):
        position = {owner: index for index, owner in enumerate(sigma)}
        for i, j in pairs:
            if position[j] < position[i]:
                last[i, j] = r
    states = []
    for r, sigma in enumerate(rounds):
        state = frozenset(ij for ij in pairs if last[ij] < r)
        position = {owner: index for index, owner in enumerate(sigma)}
        assert all(position[i] < position[j] for i, j in state)
        for i, j, k in combinations(range(n), 3):
            assert not ((i, j) in state and (j, k) in state) or (i, k) in state
        if states:
            assert states[-1] <= state
        states.append(state)
    return states


def rate(n, state, sigma, observer, target):
    position = {owner: index for index, owner in enumerate(sigma)}
    edge = 1 if position[target] < position[observer] else -1
    positive = observer > target or (observer, target) not in state
    return edge + (n - 2) * positive


ARCS = ((0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1))
PHASES = ((2, 1, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2))
STATES = (frozenset(), frozenset(((0, 2),)),
          frozenset(((0, 2), (1, 2))),
          frozenset(((0, 1), (0, 2), (1, 2))))
RATES = ((2, 0, 2, -1), (0, 2, 0, 2), (2, -1, -1, -1),
         (0, 2, 2, 2), (2, 2, -1, -1), (0, 0, 2, 2))
TAU = (F(4671043, 6000000), F(312791, 6000000),
       F(1871933, 3600000), F(16516019, 18000000))
A, B = F(367, 1000), F(99, 250)
C = F(2268177, 1000000)


def verify_rational_certificate():
    assert sum(TAU) == C and min(TAU) > 0
    assert prefix_states(list(PHASES), 3) == list(STATES)
    total = 1 + A + B
    f = (A * A / 2, A * B + B * B / 2, total - F(1, 2))
    g = (total * (1 - A) + F(3, 2) * (1 - A)**2,
         total * (1 - B) + F(3, 2) * (1 - B)**2, F(0))
    expected_slacks = (F(0), F(24761, 18000000), F(0),
                       F(4037, 6000000), F(0), F(0))
    for (i, j), row, expected in zip(ARCS, RATES, expected_slacks):
        assert row == tuple(rate(3, state, sigma, i, j)
                            for state, sigma in zip(STATES, PHASES))
        used = sum(v * t for v, t in zip(row, TAU))
        assert used > 0
        assert f[i] + g[j] - used == expected
    assert 115 - 32 * C > 0
    gap = F(1800) - (115 - 32 * C)**2
    assert gap == F(668721671, 976562500) and gap > 0
    return len(ARCS)


def verify_chain_obstruction():
    empty = frozenset()
    full = frozenset(((0, 1), (0, 2), (1, 2)))
    s01, s02, s12 = (frozenset((ij,)) for ij in ((0, 1), (0, 2), (1, 2)))
    middle = ((s01, s01 | s02), (s02, s01 | s02),
              (s02, s02 | s12), (s12, s02 | s12))
    duals = ((F(0), F(0), F(0), F(1, 4), F(1, 2), F(1, 2)),
             (F(1, 2), F(0), F(0), F(1), F(1, 2), F(0)),
             (F(1, 2), F(0), F(0), F(1), F(1, 2), F(0)),
             (F(3, 4), F(0), F(0), F(9, 8), F(1, 2), F(0)))
    capacities = (1, 20, 14, 6, 3, 11)
    all_columns = set()
    inequalities = 0
    for pair, dual, expected in zip(middle, duals, (F(17, 2), F(8), F(8), F(9))):
        assert min(dual) >= 0
        assert sum(d * q for d, q in zip(dual, capacities)) == expected
        for state in (empty, *pair, full):
            for sigma in permutations(range(3)):
                pos = {v: k for k, v in enumerate(sigma)}
                if any(pos[i] > pos[j] for i, j in state):
                    continue
                column = tuple(rate(3, state, sigma, i, j) for i, j in ARCS)
                assert sum(d * r for d, r in zip(dual, column)) >= 1
                all_columns.add(column)
                inequalities += 1
    global_dual = (0, 0, 0, 0, F(1, 2), F(3, 4))
    for column in all_columns:
        assert sum(d * r for d, r in zip(global_dual, column)) >= 1
    assert sum(d * q for d, q in zip(global_dual, capacities)) == F(39, 4)
    true = ((empty, (2, 0, 1), F(4)),
            (s12, (1, 2, 0), F(2)),
            (full, (0, 1, 2), F(3)))
    relaxed = ((empty, (2, 0, 1), F(13, 4)),
               (s01, (2, 0, 1), F(1)),
               (s12, (1, 2, 0), F(5, 2)),
               (full, (0, 1, 2), F(3)))
    assert not (s01 <= s12 or s12 <= s01)
    for witness, value, expected in (
            (true, F(9), (1, 14, 9, 6, 3, 10)),
            (relaxed, F(39, 4), (1, F(29, 2), F(21, 2), 6, 3, 11))):
        assert sum(t for state, sigma, t in witness) == value
        used = tuple(sum(t * rate(3, state, sigma, i, j)
                         for state, sigma, t in witness) for i, j in ARCS)
        assert used == expected
        assert all(v <= q for v, q in zip(used, capacities))
    return inequalities


def suffixes(counts):
    n = len(counts)
    yield [i for i in range(n) for _ in range(counts[i])]
    yield [i for i in reversed(range(n)) for _ in range(counts[i])]
    yield [i for r in range(max(counts, default=0))
           for i in range(n) if r < counts[i]]


def verify_tail_identities():
    cases = 0
    inputs = [(3, h, counts) for h in (1, 2, 5)
              for counts in product(range(h + 1), repeat=3)]
    inputs += [(4, 2, counts) for counts in product(range(3), repeat=4)]
    inputs += [(4, 5, counts) for counts in
               ((0, 0, 0, 0), (5, 5, 5, 5), (0, 2, 5, 1),
                (5, 0, 3, 2), (1, 4, 0, 5), (3, 1, 2, 4))]
    for n, h, counts in inputs:
        for suffix in suffixes(counts):
            tail = list(range(n)) * h + suffix
            for i in range(n):
                for j in range(n):
                    if i == j:
                        continue
                    actual, peak = defect(tail, i, j, h)
                    assert actual == tail_exact(n, h, counts, suffix, i, j)
                    assert peak <= int(i > j)
                    assert counts[j] - h - counts[i] <= 0
                    cases += 1
    return cases


def verify_prefix_error_bounds():
    cases = 0
    for n, longest in ((3, 4), (4, 3)):
        pi = tuple(range(n))
        choices = list(permutations(range(n)))
        h = 2
        counts = tuple((i + 1) % 3 for i in range(n))
        suffix = [i for i in reversed(range(n)) for _ in range(counts[i])]
        tail = list(pi) * h + suffix
        for length in range(1, longest + 1):
            for initial in product(choices, repeat=length - 1):
                rounds = list(initial) + [pi]
                states = prefix_states(rounds, n)
                word = [i for sigma in rounds for i in sigma] + tail
                for i in range(n):
                    for j in range(n):
                        if i == j:
                            continue
                        actual = defect(word, i, j, h)[0] - defect(tail, i, j, h)[0]
                        upper = sum(rate(n, state, sigma, i, j)
                                    for state, sigma in zip(states, rounds))
                        assert 0 <= upper - actual <= n - 2
                        cases += 1
    return cases


def topological_order(n, directed_edges):
    remaining = set(range(n))
    result = []
    while remaining:
        eligible = [v for v in remaining
                    if not any(j == v and i in remaining for i, j in directed_edges)]
        assert eligible
        v = min(eligible)
        result.append(v)
        remaining.remove(v)
    return tuple(result)


def verify_forest_corollary():
    intervals = arcs = 0
    for n in (3, 4, 7):
        for c in (0, 1, 2, 5):
            for qf, qr in product(range(-5, 11), repeat=2):
                lower = max(F(0), F((n - 1) * c - qr, 2))
                upper = min(F(c), F(qf + c, n))
                conditions = (qf >= -c and qr >= (n - 3) * c
                              and (n - 2) * (n + 1) * c <= n * qr + 2 * qf)
                assert (lower <= upper) == conditions
                intervals += 1
    for n, edges, length in (
            (3, ((0, 1), (1, 2)), 5),
            (4, ((0, 1), (1, 2), (2, 3)), 4),
            (4, ((0, 1), (0, 2), (0, 3)), 4)):
        pi = tuple(range(n))
        h = 2
        suffix = list(reversed(pi))
        tail = list(pi) * h + suffix
        for switches in product(range(length + 1), repeat=len(edges)):
            rounds = []
            for r in range(length):
                oriented = [(j, i) if r < a else (i, j)
                            for (i, j), a in zip(edges, switches)]
                rounds.append(topological_order(n, oriented))
            rounds.append(pi)
            total = len(rounds)
            word = [i for sigma in rounds for i in sigma] + tail
            for (i, j), a in zip(edges, switches):
                bounds = ((i, j, n * a - total),
                          (j, i, (n - 1) * total - 2 * a))
                for observer, target, upper in bounds:
                    actual = (defect(word, observer, target, h)[0]
                              - defect(tail, observer, target, h)[0])
                    assert 0 <= upper - actual <= n - 2
                    arcs += 1
    return intervals, arcs


def finite_witness(h):
    ka, kb = int(A * h), int(B * h)
    counts = (ka, kb, h)
    suffix = [2] * h + [1] * kb + [0] * ka
    tail = [0, 1, 2] * h + suffix
    caps = [-tail_exact(3, h, counts, suffix, i, j) for i, j in ARCS]
    used = [sum(v * t for v, t in zip(row, TAU)) for row in RATES]
    scale = int(min((cap - 8) // d for cap, d in zip(caps, used)))
    durations = [int(scale * t) for t in TAU]
    assert min(durations) > 0
    prefix = [owner for sigma, count in zip(PHASES, durations)
              for _ in range(count) for owner in sigma]
    word = prefix + tail
    largest = -10**30
    for (i, j), row, cap in zip(ARCS, RATES, caps):
        upper = sum(v * t for v, t in zip(row, durations)) - cap
        actual = defect(word, i, j, h)[0]
        assert actual <= upper <= -5
        largest = max(largest, actual)
    return sum(durations), len(word), largest


if __name__ == '__main__':
    certificates = verify_rational_certificate()
    chain_duals = verify_chain_obstruction()
    tails = verify_tail_identities()
    prefixes = verify_prefix_error_bounds()
    intervals, forests = verify_forest_corollary()
    print('EXACT certificate arcs:', certificates,
          'c:', C, 'normalized_budget_squared:', 1 / C)
    print('PASS exact tail identities:', tails,
          'prefix error-bound arcs:', prefixes)
    print('PASS exact chain obstruction:', F(9), 'versus', F(39, 4),
          'chain dual inequalities:', chain_duals)
    print('PASS forest interval equivalences:', intervals,
          'actual forest schedule arcs:', forests)
    for h in (13, 31, 73):
        rounds, length, largest = finite_witness(h)
        print('WORD h:', h, 'rounds:', rounds, 'length:', length,
              'largest exact directed defect:', largest)
    print('DISPLAY ONLY normalized_budget_squared decimal:', float(1 / C))
