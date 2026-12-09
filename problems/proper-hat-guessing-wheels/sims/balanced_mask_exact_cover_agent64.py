#!/usr/bin/env python3
"""Exact-cover test for five balanced local-rule colour masks.

A colour t mask is a 4x4 binary matrix indexed by the four row/column colours
other than t. It has weight five. The five colour masks must be disjoint and
cover all 25 ordered input pairs (a,c). Candidate orbit representatives can be
provided as JSON: {"0": [mask16, ...], ..., "4": [...]}. Each representative
is expanded under the independent S4 x S4 row/column action before exact cover.
"""
from __future__ import annotations

import argparse
import itertools
import json
from pathlib import Path
from typing import Dict, List, Sequence, Tuple

FULL = (1 << 25) - 1
PERMS4 = list(itertools.permutations(range(4)))


def transform16(mask: int, rp: Sequence[int], cp: Sequence[int]) -> int:
    out = 0
    for r in range(4):
        for c in range(4):
            if (mask >> (4 * r + c)) & 1:
                out |= 1 << (4 * rp[r] + cp[c])
    return out


def expand_orbit(mask16: int, colour: int) -> List[int]:
    """Expand one S4 x S4 orbit representative into global 5x5 cell masks."""
    labels = [x for x in range(5) if x != colour]
    expanded = set()
    for rp in PERMS4:
        for cp in PERMS4:
            local = transform16(mask16, rp, cp)
            global_mask = 0
            for r in range(4):
                for c in range(4):
                    if (local >> (4 * r + c)) & 1:
                        global_mask |= 1 << (5 * labels[r] + labels[c])
            expanded.add(global_mask)
    return sorted(expanded)


def rule_masks_g5() -> List[int]:
    """The balanced example g(a,c)=a+2 if c=a+1 else a+1 (mod 5)."""
    masks = [0] * 5
    for a in range(5):
        for c in range(5):
            guess = (a + 2) % 5 if c == (a + 1) % 5 else (a + 1) % 5
            masks[guess] |= 1 << (5 * a + c)
    return masks


def check_masks(masks: Sequence[int]) -> None:
    assert len(masks) == 5
    used = 0
    for t, mask in enumerate(masks):
        assert mask.bit_count() == 5, (t, mask.bit_count())
        for a in range(5):
            for c in range(5):
                if (mask >> (5 * a + c)) & 1:
                    assert a != t and c != t, (t, a, c)
        assert used & mask == 0
        used |= mask
    assert used == FULL


def exact_cover(candidate_reps: Dict[int, Sequence[int]], limit: int = 1):
    """Return up to limit compatible partitions, plus expanded candidate sizes."""
    candidates: Dict[int, List[int]] = {}
    for t in range(5):
        expanded = set()
        for rep in candidate_reps[t]:
            if rep.bit_count() != 5:
                raise ValueError(f"colour {t}: representative {rep} is not weight 5")
            if rep >> 16:
                raise ValueError(f"colour {t}: representative {rep} exceeds 16 bits")
            expanded.update(expand_orbit(rep, t))
        candidates[t] = sorted(expanded)
    sizes = {t: len(candidates[t]) for t in range(5)}
    if any(not candidates[t] for t in range(5)):
        return [], sizes

    order = sorted(range(5), key=lambda t: (len(candidates[t]), t))
    solutions: List[Tuple[int, ...]] = []

    def visit(k: int, used: int, chosen: Dict[int, int]) -> None:
        if len(solutions) >= limit:
            return
        if k == 5:
            if used == FULL:
                solutions.append(tuple(chosen[t] for t in range(5)))
            return
        t = order[k]
        for mask in candidates[t]:
            if used & mask:
                continue
            visit(k + 1, used | mask, {**chosen, t: mask})
            if len(solutions) >= limit:
                return

    visit(0, 0, {})
    for solution in solutions:
        check_masks(solution)
    return solutions, sizes


def self_test() -> None:
    masks = rule_masks_g5()
    check_masks(masks)
    reps = {}
    for t, global_mask in enumerate(masks):
        labels = [x for x in range(5) if x != t]
        local = 0
        for r, a in enumerate(labels):
            for c, b in enumerate(labels):
                if (global_mask >> (5 * a + b)) & 1:
                    local |= 1 << (4 * r + c)
        orbit = {transform16(local, rp, cp) for rp in PERMS4 for cp in PERMS4}
        reps[t] = [min(orbit)]
    solutions, sizes = exact_cover(reps, limit=1)
    assert solutions, "the known balanced g5 rule must be reconstructed"
    assert all(sizes[t] > 0 for t in range(5))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--candidates", type=Path,
                        help="JSON mapping colours 0..4 to 16-bit orbit representatives")
    parser.add_argument("--limit", type=int, default=1,
                        help="maximum number of compatible partitions to print")
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        self_test()
        print("balanced g5 exact-cover self-test: PASS")
        return
    if args.candidates is None:
        parser.error("supply --candidates or --self-test")
    raw = json.loads(args.candidates.read_text())
    candidate_reps = {t: [int(x) for x in raw[str(t)]] for t in range(5)}
    solutions, sizes = exact_cover(candidate_reps, limit=args.limit)
    print("expanded candidate counts:", json.dumps(sizes, sort_keys=True))
    print("compatible partitions found:", len(solutions))
    for i, solution in enumerate(solutions, 1):
        print(f"partition {i}:", json.dumps(list(solution)))


if __name__ == "__main__":
    main()
