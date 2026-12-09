#!/usr/bin/env python3
"""Exact search for small G-submodules containing pair-splitting sign vectors.

For the ordered-pair degree-20 action of G=A5 x C2, construct the ten
L/K pair blocks (L=N_G(K)), orient each pair, and obtain the signed permutation
representation on the 10-dimensional pair-difference space. Enumerate the 512
sign vectors (modulo global sign) and compute the exact rational dimension of
their G-orbit spans.

A 3-dimensional orbit span in the J-odd difference module is an irreducible
3-dimensional G-submodule, so every G-invariant adjacency operator acts as a
scalar on it. If such a sign vector exists, it gives a universal equitable
2-cell complement for every G-invariant graph.
"""
from __future__ import annotations

import fractions
import itertools
import json

Perm = tuple[int, ...]
GroupElement = tuple[Perm, int]
Vertex = tuple[int, int]


def parity(p: Perm) -> int:
    return sum(
        p[i] > p[j]
        for i in range(5)
        for j in range(i + 1, 5)
    ) % 2


def compose(p: Perm, q: Perm) -> Perm:
    return tuple(p[q[i]] for i in range(5))


def inverse(p: Perm) -> Perm:
    out = [0] * 5
    for i, image in enumerate(p):
        out[image] = i
    return tuple(out)


def multiply(g: GroupElement, h: GroupElement) -> GroupElement:
    return compose(g[0], h[0]), g[1] ^ h[1]


def inverse_group(g: GroupElement) -> GroupElement:
    return inverse(g[0]), g[1]


def act(g: GroupElement, x: Vertex) -> Vertex:
    i, j = x
    if g[1]:
        i, j = j, i
    return g[0][i], g[0][j]


def conjugate(g: GroupElement, h: GroupElement) -> GroupElement:
    return multiply(multiply(g, h), inverse_group(g))


def exact_rank(rows: list[list[int]]) -> int:
    """Gaussian elimination over Q; matrices have only ten columns."""
    if not rows:
        return 0
    a = [[fractions.Fraction(x) for x in row] for row in rows]
    m, n = len(a), len(a[0])
    rank = 0
    for col in range(n):
        pivot = next((r for r in range(rank, m) if a[r][col]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        scale = a[rank][col]
        a[rank] = [x / scale for x in a[rank]]
        for r in range(m):
            if r != rank and a[r][col]:
                factor = a[r][col]
                a[r] = [x - factor * y for x, y in zip(a[r], a[rank])]
        rank += 1
        if rank == m:
            break
    return rank


def build_pair_representation():
    a5 = [p for p in itertools.permutations(range(5)) if parity(p) == 0]
    group = [(p, eps) for p in a5 for eps in (0, 1)]
    base: Vertex = (0, 1)
    vertices = [(i, j) for i in range(5) for j in range(5) if i != j]

    stabilizer = [g for g in group if act(g, base) == base]
    normalizer = [
        g for g in group
        if {conjugate(g, k) for k in stabilizer} == set(stabilizer)
    ]
    if (len(group), len(stabilizer), len(normalizer)) != (120, 6, 12):
        raise RuntimeError("unexpected group/stabilizer/normalizer orders")

    representatives = {}
    for g in group:
        representatives.setdefault(act(g, base), g)
    if set(representatives) != set(vertices):
        raise RuntimeError("the action is not transitive")

    blocks = []
    covered = set()
    for v in vertices:
        if v in covered:
            continue
        g = representatives[v]
        block = sorted({act(multiply(g, ell), base) for ell in normalizer})
        if len(block) != 2:
            raise RuntimeError("normalizer fibers must have size two")
        blocks.append(block)
        covered.update(block)
    if len(blocks) != 10 or covered != set(vertices):
        raise RuntimeError("normalizer fibers do not partition X")

    block_of = {v: i for i, block in enumerate(blocks) for v in block}
    signed_permutations = []
    for g in group:
        target = [None] * 10
        signs = [None] * 10
        for i, (u, v) in enumerate(blocks):
            gu, gv = act(g, u), act(g, v)
            j = block_of[gu]
            if block_of[gv] != j:
                raise RuntimeError("G does not preserve the pair block system")
            if blocks[j] == [gu, gv]:
                sign = 1
            elif blocks[j] == [gv, gu]:
                sign = -1
            else:
                raise RuntimeError("orientation lookup failed")
            target[i], signs[i] = j, sign
        signed_permutations.append((target, signs))
    return group, blocks, signed_permutations


def orbit_span_rank(signs: tuple[int, ...], signed_permutations) -> int:
    orbit = []
    for target, orientation in signed_permutations:
        image = [0] * 10
        for i, value in enumerate(signs):
            image[target[i]] = orientation[i] * value
        orbit.append(image)
    return exact_rank(orbit)


def main() -> None:
    group, blocks, signed_permutations = build_pair_representation()
    distribution = {}
    rank_three = []
    examples = {}
    for mask in range(1 << 9):
        signs = (1,) + tuple(
            -1 if mask & (1 << (i - 1)) else 1 for i in range(1, 10)
        )
        rank = orbit_span_rank(signs, signed_permutations)
        distribution[rank] = distribution.get(rank, 0) + 1
        examples.setdefault(rank, list(signs))
        if rank == 3:
            rank_three.append(list(signs))

    output = {
        "group_order": len(group),
        "pair_block_count": len(blocks),
        "pair_blocks": blocks,
        "candidate_sign_vectors_mod_global_sign": 512,
        "orbit_span_rank_distribution": dict(sorted(distribution.items())),
        "rank_three_sign_vectors": rank_three,
        "one_example_by_rank": examples,
        "interpretation": (
            "A rank-3 sign vector spans a 3-dimensional invariant submodule. "
            "Check irreducibility/multiplicity before applying Schur's lemma."
        ),
    }
    print(json.dumps(output, indent=2))


if __name__ == "__main__":
    main()
