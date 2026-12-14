#!/usr/bin/env python3
"""Exact small-order diagnostic for the multi-switch neutral-tiling lemma.
Uses only the Python standard library and exact fractions.
"""
from fractions import Fraction as F
from collections import defaultdict
from math import comb


def deficits(state):
    m = len(state)
    return tuple(sorted((m + 1 - (p - i)
                         for i, p in enumerate(state, 1)), reverse=True))


def transitions(state):
    m = len(state)
    q = 2 * m + 1
    h = state[0] if state else q
    H = deficits(state)
    M = H[0] if H else m + 1
    c = H.count(M) if H else 1
    out = []
    for g in range(q):
        target = tuple(sorted(
            [p + 2 * (p > g) for p in state] + [g + 1, g + 2]
        )[1:])
        lucky = (not state or g < h)
        active = False
        if not lucky:
            active = deficits(target) == tuple(sorted(H + (M,), reverse=True))
        out.append((target, g, lucky, active, c, h, M))
    return out


def all_paths(n):
    def rec(state, gaps, states, lucks, metadata):
        if len(state) == n:
            yield tuple(gaps), tuple(states), tuple(lucks), tuple(metadata)
            return
        for target, gap, lucky, active, c, h, M in transitions(state):
            yield from rec(
                target, gaps + [gap], states + [state],
                lucks + [lucky], metadata + [(active, c, h, M)]
            )
    yield from rec((), [], [], [], [])


def endpoint_after(state, g1, g2):
    middle = transitions(state)[g1][0]
    return transitions(middle)[g2][0]


def corresponding_second_B(state, source_g1, source_g2, target_g1):
    """Same-rank map between equal deficit-b second-B gap lists."""
    endpoint = endpoint_after(state, source_g1, source_g2)
    source_middle = transitions(state)[source_g1][0]
    source_gaps = [
        g for target, g, lucky, *_ in transitions(source_middle)
        if target == endpoint and not lucky
    ]
    target_middle = transitions(state)[target_g1][0]
    target_gaps = [
        g for target, g, lucky, *_ in transitions(target_middle)
        if target == endpoint and not lucky
    ]
    if len(source_gaps) != len(target_gaps) or source_g2 not in source_gaps:
        raise AssertionError(
            ("second-gap multiplicity", state, source_g1, source_g2,
             target_g1, source_gaps, target_gaps)
        )
    return target_gaps[source_gaps.index(source_g2)]


def disjoint_tile_sets(tiles, size):
    def rec(start, chosen):
        if len(chosen) == size:
            yield tuple(chosen)
            return
        for i in range(start, len(tiles)):
            tile = tiles[i]
            if all(tile[0] + tile[1] <= old[0] or
                   old[0] + old[1] <= tile[0] for old in chosen):
                yield from rec(i + 1, chosen + [tile])
    yield from rec(0, [])


def matching_polynomial(monomers, dimers):
    """Weighted matching polynomial of the path with private leaf edges."""
    n = len(monomers)
    p0 = [F(1)]
    if n == 0:
        return p0
    p1 = [F(1), monomers[0]]
    for j in range(1, n):
        p2 = [F(0)] * max(len(p1) + 1, len(p0) + 1)
        for r, value in enumerate(p1):
            p2[r] += value
        if monomers[j]:
            for r, value in enumerate(p1):
                p2[r + 1] += monomers[j] * value
        if dimers[j - 1]:
            for r, value in enumerate(p0):
                p2[r + 1] += dimers[j - 1] * value
        p0, p1 = p1, p2
    return p1


def run(n):
    incoming = defaultdict(F)
    outgoing = defaultdict(F)
    matching_sum = defaultdict(F)
    path_count = 0
    generated_edges = 0

    for gaps, states, lucks, metadata in all_paths(n):
        path_count += 1
        k = sum(lucks)
        outgoing[(k, 0)] += 1
        tiles = []
        monomers = []
        dimers = []

        for j, (active, c, h, M) in enumerate(metadata):
            monomers.append(F(1, c) if active else F(0))
            dimer_weight = (
                F(h - 1, c)
                if active and j + 1 < n and not lucks[j + 1]
                else F(0)
            )
            dimers.append(dimer_weight)
            if active:
                tiles.append((j, 1, "M"))
                if j + 1 < n and not lucks[j + 1]:
                    tiles.append((j, 2, "D"))

        for t, value in enumerate(matching_polynomial(monomers, dimers)):
            matching_sum[(k, t)] += value

        for t in range(1, n + 1):
            for tile_set in disjoint_tile_sets(tiles, t):
                branches = [(list(gaps), F(1))]
                for j, length, kind in tile_set:
                    next_branches = []
                    active, c, h, M = metadata[j]
                    if kind == "M":
                        boundary_A_gap = (j + 1) - M
                        for seq, weight in branches:
                            changed = seq.copy()
                            changed[j] = boundary_A_gap
                            next_branches.append((changed, weight * F(1, c)))
                    else:
                        source_g1, source_g2 = gaps[j], gaps[j + 1]
                        for strict_A_gap in range(max(0, h - 1)):
                            target_g2 = corresponding_second_B(
                                states[j], source_g1, source_g2, strict_A_gap
                            )
                            for seq, weight in branches:
                                changed = seq.copy()
                                changed[j] = strict_A_gap
                                changed[j + 1] = target_g2
                                next_branches.append((changed, weight * F(1, c)))
                    branches = next_branches

                for seq, weight in branches:
                    target_state = ()
                    target_lucks = 0
                    for j, gap in enumerate(seq):
                        choices = transitions(target_state)
                        if not 0 <= gap < len(choices):
                            raise AssertionError(("invalid target gap", n, gaps, seq, j, gap))
                        target_state = choices[gap][0]
                        target_lucks += int(choices[gap][2])
                    source_end = transitions(states[-1])[gaps[-1]][0]
                    if target_lucks != k + t or target_state != source_end:
                        raise AssertionError(
                            ("target mismatch", n, gaps, tile_set, seq,
                             target_lucks, k + t, target_state, source_end)
                        )
                    incoming[(target_lucks, t, tuple(seq))] += weight
                    outgoing[(k, t)] += weight
                    generated_edges += 1

    max_fraction = F(0)
    for (target_lucks, t, target), weight in incoming.items():
        cap = comb(target_lucks, t)
        if weight > cap:
            raise AssertionError(
                ("incoming-weight cap", n, target_lucks, t, target, weight, cap)
            )
        max_fraction = max(max_fraction, weight / cap)

    for key in set(outgoing) | set(matching_sum):
        if outgoing[key] != matching_sum[key]:
            raise AssertionError(
                ("matching-polynomial identity", n, key,
                 outgoing[key], matching_sum[key])
            )

    print(
        "n", n,
        "paths", path_count,
        "weighted switch edges", generated_edges,
        "target-level pairs", len(incoming),
        "max incoming/cap", max_fraction,
        flush=True,
    )


if __name__ == "__main__":
    for order in range(2, 7):
        run(order)
