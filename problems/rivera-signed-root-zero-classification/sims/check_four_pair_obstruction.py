#!/usr/bin/env python3
"""Exhaustive residue-incidence certificate for the analytic four-pair proof.

Enumerates mod-3 assignments and all linear four-edge hypergraphs on eight
matched vertices and at most two additional vertices, independently of the
manuscript's case split. No numerical exponent sweep is performed.
"""
from __future__ import annotations

import json
from fractions import Fraction
from itertools import combinations, product


def inverse(x: int) -> int:
    assert x % 3
    return x % 3


def assignments():
    for r, e, delta, extra in product(range(3), (1, 2), (-1, 1), range(3)):
        paired = [1, 2] * 4 if r == 0 else [(-r) % 3] * 8
        for residues in product((1, 2), repeat=extra):
            yield r, e, delta, paired + list(residues), None
        if extra:
            for residues in product((1, 2), repeat=extra - 1):
                yield r, e, delta, paired + [0] + list(residues), 8
        if r:
            paired_zero = [0, r] + [(-r) % 3] * 6
            for residues in product((1, 2), repeat=extra):
                yield r, e, delta, paired_zero + list(residues), 0


def check_assignment(r: int, e: int, delta: int,
                     residues: list[int], zero: int | None) -> tuple[int, int]:
    vertex_count = len(residues)
    odd_degree = (r + e + delta) % 3
    matched_masks = [(1 << j) | (1 << (j + 1)) for j in range(0, 8, 2)]
    edges = []
    for vertices in combinations(range(vertex_count), 3):
        mask = sum(1 << v for v in vertices)
        if any(mask & pair == pair for pair in matched_masks):
            continue
        if sum(residues[v] for v in vertices) % 3 != odd_degree:
            continue
        if zero is None:
            weight = inverse(residues[vertices[0]] * residues[vertices[1]] * residues[vertices[2]])
        elif zero in vertices:
            others = [v for v in vertices if v != zero]
            weight = inverse(residues[others[0]] * residues[others[1]])
        else:
            weight = 0
        edges.append((mask, vertices, weight))
    if zero is None:
        even_weight = sum(inverse(e * residues[j] * residues[j + 1]) for j in range(0, 8, 2)) % 3
    elif zero == 0:
        even_weight = inverse(e * residues[1])
    else:
        even_weight = 0
    incidence_patterns = residual_patterns = 0

    def visit(start: int, chosen: list[int], union: int, degrees: list[int], weight: int) -> None:
        nonlocal incidence_patterns, residual_patterns
        remaining = 4 - len(chosen)
        if (255 & ~union).bit_count() > 3 * remaining:
            return
        if remaining == 0:
            if union & 255 != 255:
                return
            # Degree four of one additional vertex analytically forces c;
            # then the exact coefficients S/E and S/c are unequal.
            if any(not 2 <= degrees[v] <= 3 for v in range(8, vertex_count)):
                return
            incidence_patterns += 1
            if weight % 3 == even_weight:
                residual_patterns += 1
                raise AssertionError((r, e, delta, residues, zero,
                                      [edges[i][1] for i in chosen], weight, even_weight))
            return
        for index in range(start, len(edges) - remaining + 1):
            mask, vertices, contribution = edges[index]
            if any((mask & edges[j][0]).bit_count() >= 2 for j in chosen):
                continue
            for v in vertices:
                degrees[v] += 1
            visit(index + 1, chosen + [index], union | mask, degrees, weight + contribution)
            for v in vertices:
                degrees[v] -= 1

    visit(0, [], 0, [0] * vertex_count, 0)
    return incidence_patterns, residual_patterns


def main() -> None:
    ratio = Fraction(57, 56) ** 3
    assert ratio < Fraction(9, 8) and ratio < Fraction(135, 128)
    cases = patterns = residual = 0
    for case in assignments():
        count, left = check_assignment(*case)
        cases += 1
        patterns += count
        residual += left
    print(json.dumps({
        "status": "PASS",
        "residue_assignments_exhausted": cases,
        "valid_linear_four_triple_incidence_patterns": patterns,
        "patterns_surviving_coefficient_or_pole_congruence": residual,
        "endpoint_ratio": str(ratio),
        "scope": "finite residue-incidence certificate for the analytic four-pair obstruction",
    }, indent=2))


if __name__ == "__main__":
    main()
