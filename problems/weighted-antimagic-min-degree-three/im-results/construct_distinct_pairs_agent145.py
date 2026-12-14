#!/usr/bin/env python3
"""Construct the paired-label theorem, using only Python's standard library.

For t=1 or t>=5, assign all labels L+1,...,L+2t to named pairs with
prescribed sum residues modulo three and distinct offset-plus-pair sums.
The proof and finite certificate manifest accompany this program.
"""

from __future__ import annotations

from fractions import Fraction
from math import floor
from typing import Sequence
import json


def block_sizes(t: int) -> list[int]:
    if t in (1, 5, 8):
        return [t]
    tail = {0: 0, 1: 1, 2: 5}[t % 3]
    units = (t - tail) // 3
    blocks = []
    if units % 2:
        blocks.append(9)
        units -= 3
    blocks.extend([6] * (units // 2))
    if tail:
        blocks.append(tail)
    assert sum(blocks) == t and all(k in (1, 5, 6, 8, 9) for k in blocks)
    return blocks


def near_pool(k: int, incoming: int, outgoing: int) -> list[int]:
    result = list(range(1, 2 * k + 1))
    if incoming:
        result.remove(incoming)
        result.append(0)
    if outgoing:
        result.remove(2 * k)
        result.append(2 * k + outgoing)
    return sorted(result)


def solve_block(offsets: Sequence[int], incoming: int, outgoing: int):
    """Offsets already include twice the origin of the relative label pool."""
    k = len(offsets)
    pool = near_pool(k, incoming, outgoing)
    assert len(set(pool)) == 2 * k
    assert (sum(offsets) + sum(pool)) % 3 == 0
    if k == 1:
        return [(pool[0], pool[1])], "singleton"
    candidates = []
    for i, x in enumerate(pool):
        for j in range(i + 1, len(pool)):
            y = pool[j]
            if outgoing == 2 and (x, y) == (2 * k - 1, 2 * k + 2):
                continue
            candidates.append((x, y, x + y, (1 << i) | (1 << j)))
    lo = min(p[2] for p in candidates)
    hi = max(p[2] for p in candidates)
    span = hi - lo
    ordered = not (k == 6 and incoming in (1, 2) and outgoing == 2
                   or k == 5 and incoming in (1, 2))
    reduced = [offsets[0] % 3]
    for previous, current in zip(offsets, offsets[1:]):
        gap = current - previous
        assert gap >= 0
        if ordered:
            gap %= 3
        elif gap > span:
            gap = span + 1 + (gap - span - 1) % 3
        reduced.append(reduced[-1] + gap)
    answer: list[tuple[int, int]] = []
    used_sums: set[int] = set()

    def search(i: int, used: int, previous: int | None) -> bool:
        if i == k:
            return True
        for x, y, total, mask in candidates:
            if used & mask:
                continue
            value = reduced[i] + total
            if value % 3 or value in used_sums:
                continue
            if i and (ordered or reduced[i] == reduced[i - 1]) and value <= previous:
                continue
            answer.append((x, y))
            used_sums.add(value)
            if search(i + 1, used | mask, value):
                return True
            used_sums.remove(value)
            answer.pop()
        return False

    if not search(0, 0, None):
        raise AssertionError("A certified block unexpectedly has no witness")
    values = [a + x + y for a, (x, y) in zip(offsets, answer)]
    assert sorted(x for pair in answer for x in pair) == pool
    assert all(value % 3 == 0 for value in values)
    assert len(set(values)) == k
    return answer, "ordered-mod3" if ordered else "gap-cap"


def construct(offsets: Sequence, targets: Sequence[int], L: int = 0):
    """Return pairs in the supplied offset order.

    Rational offsets (integers or fractions.Fraction) give exact executable
    arithmetic. The mathematical theorem permits all real offsets. If floats
    are supplied, their ordinary machine floors are the input interpretation.
    """
    t = len(offsets)
    if t != len(targets):
        raise ValueError("Every offset needs one prescribed pair residue")
    if t != 1 and t < 5:
        raise ValueError("This universal constructor covers t=1 and t>=5")
    if sum(targets) % 3 != t * (2 * L + 2 * t + 1) % 3:
        raise ValueError("The prescribed pair residues fail the total congruence")
    integral = [floor(a) for a in offsets]
    q = [(a + c) % 3 for a, c in zip(integral, targets)]
    transformed = [a - shift + 2 * L for a, shift in zip(integral, q)]
    order = sorted(range(t), key=lambda i: (transformed[i], i))
    a = [transformed[i] for i in order]
    sizes = block_sizes(t)
    answer: list[tuple[int, int] | None] = [None] * t
    prefix = 0
    end = 0
    incoming = 0
    trace = []
    for k in sizes:
        start = end
        end += k
        prefix += sum(a[start:end])
        outgoing = (-prefix - end * (2 * end + 1)) % 3
        origin = 2 * start
        block_offsets = [value + 2 * origin for value in a[start:end]]
        pairs, method = solve_block(block_offsets, incoming, outgoing)
        for j, (x, y) in enumerate(pairs):
            answer[order[start + j]] = (x + origin + L, y + origin + L)
        trace.append({"size": k, "incoming": incoming,
                      "outgoing": outgoing, "method": method})
        incoming = outgoing
    assert incoming == 0
    labels = sorted(x for pair in answer for x in pair)
    assert labels == list(range(L + 1, L + 2 * t + 1))
    assert all((x + y - target) % 3 == 0
               for (x, y), target in zip(answer, targets))
    integer_sums = [a0 + x + y for a0, (x, y) in zip(integral, answer)]
    assert len(set(integer_sums)) == t
    return answer, trace


def demonstrations():
    cases = 0
    block_cases = set()
    methods = set()
    examples = []
    for t in (1, *range(5, 45), 101, 1000):
        for mode in range(3):
            L = -13 + mode * 31
            offsets = [Fraction((i * i * 17 - i * 29 + t * 7) % (13 * t + 1)
                                - 7 * t, 3 + mode) for i in range(t)]
            if mode == 1:
                offsets = [Fraction(10**30 * (i % 7 - 3) + i * i, 7)
                           for i in range(t)]
            elif mode == 2:
                offsets = [Fraction(-10**40, 11)] * t
            targets = [(i * i + mode * i + t) % 3 for i in range(t)]
            targets[-1] += (t * (2 * L + 2 * t + 1) - sum(targets)) % 3
            targets = [c % 3 for c in targets]
            pairs, trace = construct(offsets, targets, L)
            sums = [a + x + y for a, (x, y) in zip(offsets, pairs)]
            assert len(set(sums)) == t
            for block in trace:
                block_cases.add((block['size'], block['incoming'], block['outgoing']))
                methods.add(block['method'])
            cases += 1
            if (t, mode) in ((9, 0), (17, 1)):
                examples.append({"t": t, "L": L,
                                 "offsets": [str(a) for a in offsets],
                                 "targets": targets, "pairs": pairs,
                                 "final_values": [str(v) for v in sums], "blocks": trace})
    return {"status": "PASS", "literal_constructions": cases,
            "largest_t": 1000, "methods": sorted(methods),
            "block_cases": sorted(block_cases), "examples": examples,
            "scope": "Executable construction diagnostics; theorem and exhaustive finite certificates are separate."}


if __name__ == '__main__':
    print(json.dumps(demonstrations(), indent=2, sort_keys=True))
