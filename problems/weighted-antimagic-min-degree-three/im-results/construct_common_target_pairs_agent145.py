#!/usr/bin/env python3
"""Analytic common-target constructor with prescribed homogeneous/mixed leaves.

The companion proof is common_target_prescribed_mixed_proof.md.
Only Python's standard library is needed. Integer and Fraction inputs are exact.
"""
from __future__ import annotations

from fractions import Fraction
from math import floor
import itertools
import json
import operator
import random


def _homogeneous_path(H, forbidden):
    """Linear-time two-state reachability, including witness backpointers."""
    reachable = {0}
    predecessors = []
    for i, value in enumerate(H):
        previous = {}
        for before in sorted(reachable):
            for after in ([0] if i + 1 == len(H) else [0, 1]):
                if value + after - before not in forbidden:
                    previous.setdefault(after, before)
        predecessors.append(previous)
        reachable = set(previous)
        if not reachable:
            return None
    if 0 not in reachable:
        return None
    state = 0
    shifts = []
    for previous in reversed(predecessors):
        before = previous[state]
        shifts.append(state - before)
        state = before
    assert state == 0
    return list(reversed(shifts))


def _mixed_moves(q):
    yield 'identity', []
    for i in range(q - 1):
        yield 'transposition', [(i, 1), (i + 1, -1)]
    for i in range(q - 2):
        yield 'three-cycle', [(i, 1), (i + 1, 1), (i + 2, -2)]
        yield 'three-cycle', [(i, 2), (i + 1, -1), (i + 2, -1)]


def construct_two_groups(A, B):
    """Return homogeneous pairs, mixed pairs, trace in the original group orders.

    Homogeneous labels are 1..2h, with h>=2. Each mixed coordinate separately
    uses 1..q, with q>=1. All offsets are integers. The theorem covers arbitrary
    h and q independently. Running time after sorting is O(h*q+h+q).
    """
    A = [operator.index(value) for value in A]
    B = [operator.index(value) for value in B]
    h, q = len(A), len(B)
    if h < 2 or q < 1:
        raise ValueError('The two-group theorem requires h>=2 and q>=1')
    ah = sorted(range(h), key=lambda i: (A[i], i))
    bm = sorted(range(q), key=lambda i: (B[i], i))
    H = [A[index] + 4*i + 3 for i, index in enumerate(ah)]
    M = [B[index] + 2*i + 2 for i, index in enumerate(bm)]
    forbidden = set(M)
    chosen = None
    for kind, delta in _mixed_moves(q):
        removed = {M[i] for i, change in delta}
        replacement = [M[i] + change for i, change in delta]
        if len(set(replacement)) != len(replacement):
            continue
        if any(value in forbidden and value not in removed for value in replacement):
            continue
        forbidden.difference_update(removed)
        forbidden.update(replacement)
        shifts = _homogeneous_path(H, forbidden)
        if shifts is not None:
            chosen = kind, delta, shifts
            break
        forbidden.difference_update(replacement)
        forbidden.update(removed)
    if chosen is None:
        raise AssertionError('The analytic local-repair lemma unexpectedly failed')
    kind, delta, shifts = chosen
    hp = [[2*i + 1, 2*i + 2] for i in range(h)]
    state = 0
    for i, shift in enumerate(shifts):
        state += shift
        assert state in (0, 1)
        if i + 1 < h and state:
            hp[i][1], hp[i + 1][0] = hp[i + 1][0], hp[i][1]
    assert state == 0
    second = list(range(1, q + 1))
    for i, change in delta:
        second[i] += change
    mp = [(i + 1, second[i]) for i in range(q)]
    homogeneous = [None] * h
    mixed = [None] * q
    for sorted_i, original_i in enumerate(ah):
        homogeneous[original_i] = tuple(hp[sorted_i])
    for sorted_i, original_i in enumerate(bm):
        mixed[original_i] = mp[sorted_i]
    # Literal validation of labels and all final values, independent of DP state.
    assert sorted(x for pair in homogeneous for x in pair) == list(range(1, 2*h + 1))
    assert sorted(x for x, y in mixed) == list(range(1, q + 1))
    assert sorted(y for x, y in mixed) == list(range(1, q + 1))
    values = [a + x + y for a, (x, y) in zip(A, homogeneous)]
    values += [b + x + y for b, (x, y) in zip(B, mixed)]
    assert len(set(values)) == h + q
    return homogeneous, mixed, {'mixed_move': kind, 'mixed_delta': delta,
                               'homogeneous_shifts': shifts}


def construct_common_target(offsets, target, homogeneous_indices, L=0):
    """Assign consecutive physical labels with common target and exact leaf types.

    `homogeneous_indices` gives the positions whose two labels must have equal
    residues. Every other position is required mixed. Returns (pairs, trace).
    Integer and Fraction offsets are exact; finite real inputs are interpreted
    through their mathematical floors. The universal domain here is t>=5.
    """
    offsets = list(offsets)
    t = len(offsets)
    target = operator.index(target) % 3
    L = operator.index(L)
    if t < 5:
        raise ValueError('The universal common-target theorem requires t>=5')
    pool = list(range(L + 1, L + 2*t + 1))
    if (t*target - sum(pool)) % 3:
        raise ValueError('The common target fails the total residue congruence')
    homogeneous_indices = list(homogeneous_indices)
    if len(set(homogeneous_indices)) != len(homogeneous_indices):
        raise ValueError('Homogeneous position indices must be distinct')
    if any(not isinstance(i, int) or i < 0 or i >= t for i in homogeneous_indices):
        raise ValueError('A homogeneous position index is outside the input')
    homogeneous_set = set(homogeneous_indices)
    mixed_indices = [i for i in range(t) if i not in homogeneous_set]
    hom_residue = 2*target % 3
    other = [r for r in range(3) if r != hom_residue]
    hom_labels = [x for x in pool if x % 3 == hom_residue]
    left_labels = [x for x in pool if x % 3 == other[0]]
    right_labels = [x for x in pool if x % 3 == other[1]]
    if (len(hom_labels) != 2*len(homogeneous_indices)
            or len(left_labels) != len(mixed_indices)
            or len(right_labels) != len(mixed_indices)):
        raise ValueError('The prescribed homogeneous/mixed positions do not match the forced inventory')
    alpha, beta, gamma = hom_labels[0] - 3, left_labels[0] - 3, right_labels[0] - 3
    integral = [floor(a) for a in offsets]
    adjustment = [(a + target) % 3 for a in integral]
    b = [a - shift for a, shift in zip(integral, adjustment)]
    assert all((a + target) % 3 == 0 for a in b)
    A = [(b[i] + 2*alpha)//3 for i in homogeneous_indices]
    B = [(b[i] + beta + gamma)//3 for i in mixed_indices]
    assert all((b[i] + 2*alpha) % 3 == 0 for i in homogeneous_indices)
    assert all((b[i] + beta + gamma) % 3 == 0 for i in mixed_indices)
    hp, mp, trace = construct_two_groups(A, B)
    pairs = [None] * t
    for i, (x, y) in zip(homogeneous_indices, hp):
        pairs[i] = (3*x + alpha, 3*y + alpha)
    for i, (x, y) in zip(mixed_indices, mp):
        pairs[i] = (3*x + beta, 3*y + gamma)
    assert sorted(x for pair in pairs for x in pair) == pool
    assert all((x + y) % 3 == target for x, y in pairs)
    assert all((x % 3 == y % 3) == (i in homogeneous_set)
               for i, (x, y) in enumerate(pairs))
    values = [a + x + y for a, (x, y) in zip(integral, pairs)]
    assert len(set(values)) == t
    trace = dict(trace, homogeneous_count=len(hp), mixed_count=len(mp))
    return pairs, trace


def demonstrations():
    # Complete bounded ordered-sequence diagnostic, with literal labels checked.
    cases = 0
    move_examples = {}
    for h in (2, 3):
        for hgaps in itertools.product(range(4, 8), repeat=h - 1):
            H = [0]
            for gap in hgaps:
                H.append(H[-1] + gap)
            A = [value - 4*i - 3 for i, value in enumerate(H)]
            for q in range(1, 6):
                for m0 in range(-6, 19):
                    for mgaps in itertools.product(range(2, 5), repeat=q - 1):
                        M = [m0]
                        for gap in mgaps:
                            M.append(M[-1] + gap)
                        B = [value - 2*i - 2 for i, value in enumerate(M)]
                        hp, mp, trace = construct_two_groups(A, B)
                        cases += 1
                        move_examples.setdefault(trace['mixed_move'],
                            {'A': A, 'B': B, 'homogeneous_pairs': hp,
                             'mixed_pairs': mp, 'trace': trace})
    rng = random.Random(145)
    physical_cases = 0
    for t in (5, 6, 7, 8, 9, 10, 11, 17, 26, 101, 1000):
        for L in (-17, 0, 23):
            for target in range(3):
                if (t*target - t*(2*L + 2*t + 1)) % 3:
                    continue
                h = sum(x % 3 == 2*target % 3 for x in range(L + 1, L + 2*t + 1)) // 2
                for mode in range(3):
                    offsets = [Fraction(rng.randrange(-100, 101), 7) for _ in range(t)]
                    if mode == 1:
                        offsets = [Fraction(10**30*(i % 5 - 2) + i*i, 11) for i in range(t)]
                    elif mode == 2:
                        offsets = [Fraction(-10**40, 13)] * t
                    hom = rng.sample(range(t), h)
                    pairs, trace = construct_common_target(offsets, target, hom, L)
                    values = [a + x + y for a, (x, y) in zip(offsets, pairs)]
                    assert len(set(values)) == t
                    physical_cases += 1
    return {'status': 'PASS', 'bounded_two_group_cases': cases,
            'physical_rational_constructions': physical_cases, 'largest_t': 1000,
            'move_examples': move_examples,
            'scope': 'Executable diagnostics only; the all-order theorem has an analytic proof.'}


if __name__ == '__main__':
    print(json.dumps(demonstrations(), indent=2, sort_keys=True))
