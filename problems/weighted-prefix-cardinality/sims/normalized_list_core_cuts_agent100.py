#!/usr/bin/env python3
"""Generic normalized-list core-avoidance generator.

A positive-a block is represented by (left_b, internal_b_gaps, right_b).
For an ordered list of blocks, the normalized concatenation's gap vector
interleaves each block's internal gaps with separator gaps whose minimum is
right_b(block_i)+left_b(block_{i+1}).  A candidate codeword with the same
core is forbidden, because copies of the marker b can pad the exterior runs.

This generic checker independently reproduces the explicit A=4 and A=5
saturated-rank-two cuts in saturated_rank2_low_tail_cuts_agent100.py.
"""
from itertools import permutations, product


def block(word):
    parts = word.split("a")
    if len(parts) < 2:
        raise ValueError("block must contain at least one a")
    return len(parts[0]), tuple(len(x) for x in parts[1:-1]), len(parts[-1])


def core(word):
    parts = word.split("a")
    if len(parts) < 2:
        raise ValueError("word must contain at least one a")
    return tuple(len(x) for x in parts[1:-1])


def forbidden(candidate_gaps, blocks):
    """True iff some ordering/separator choice realizes candidate_gaps."""
    if len(candidate_gaps) != sum(len(b[1]) for b in blocks) + len(blocks) - 1:
        return False
    for order in set(permutations(blocks)):
        pos = 0
        ok = True
        for k, (_, internal, right) in enumerate(order):
            for gap in internal:
                if candidate_gaps[pos] != gap:
                    ok = False
                    break
                pos += 1
            if not ok:
                break
            if k + 1 < len(order):
                next_left = order[k + 1][0]
                if candidate_gaps[pos] < right + next_left:
                    ok = False
                    break
                pos += 1
        if ok:
            return True
    return False


def rank2_block(s, left, right):
    return left, (s,), right


def self_test():
    from saturated_rank2_low_tail_cuts_agent100 import (
        rank4_core_allowed, rank5_core_allowed
    )
    cases = 0
    for i in range(6):
        j = 5 - i
        for vals in product(range(3), repeat=10):
            left, right = vals[:5], vals[5:]
            blocks = [rank2_block(s, left[s], right[s]) for s in range(5)]
            marker = (i, (), j)
            for u, v, w in product(range(5), repeat=3):
                if u + v + w > 4:
                    continue
                generic_forbidden = any(
                    forbidden((u, v, w), [blocks[s], blocks[r]])
                    for s in range(5) for r in range(5)
                )
                if generic_forbidden != (not rank4_core_allowed((u, v, w), left, right)):
                    raise AssertionError(("A4", i, left, right, (u, v, w)))
                cases += 1
            for u, v, w, x in product(range(5), repeat=4):
                if u + v + w + x > 4:
                    continue
                generic_forbidden = any(
                    forbidden((u, v, w, x), [marker, blocks[s], blocks[r]])
                    for s in range(5) for r in range(5)
                )
                if generic_forbidden != (not rank5_core_allowed((u, v, w, x), i, j, left, right)):
                    raise AssertionError(("A5", i, left, right, (u, v, w, x)))
                cases += 1
    print(f"generic normalized-list cuts agree with explicit A4/A5 rules: {cases} cases")


if __name__ == "__main__":
    self_test()
