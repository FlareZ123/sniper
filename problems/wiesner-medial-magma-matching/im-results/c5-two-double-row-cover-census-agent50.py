#!/usr/bin/env python3
"""Exact cover census for the C5 Q=9 two-double physical-row domains.

This deliberately omits rank constraints: it measures only which arc partitions
survive the physical-row incidence rules and the two distinct double-group tags.
Each unordered partition is counted once by branching on its least uncovered arc.
"""
from functools import lru_cache
from pathlib import Path
import sys

SELECTED = [1382, 1385, 1395, 1401, 1402, 1407, 1412, 1417, 1418, 1442, 1455, 1456]


def count_row_covers(support):
    incoming = [sum(1 for b in range(8) if b != z and (support[b] >> z) & 1) for z in range(8)]
    double_colours = [z for z, degree in enumerate(incoming) if degree == 4]
    assert len(double_colours) == 1
    zstar = double_colours[0]
    arcs = [(b, z) for b in range(8) for z in range(8) if b != z and (support[b] >> z) & 1]
    assert len(arcs) == 14
    by_bit = [[] for _ in arcs]

    for mask in range(1, 1 << len(arcs)):
        outgoing = 0
        inc = [0] * 8
        valid = True
        for bit, (source, target) in enumerate(arcs):
            if not ((mask >> bit) & 1):
                continue
            if (outgoing >> source) & 1:
                valid = False
                break
            outgoing |= 1 << source
            inc[target] += 1
            cap = 2 if target == zstar else (1 if incoming[target] else 0)
            if inc[target] > cap:
                valid = False
                break
        if not valid or any(inc[z] and ((outgoing >> z) & 1) for z in range(8)):
            continue
        if inc[zstar] == 1:
            continue
        tags = (1, 2) if inc[zstar] == 2 else (0,)
        for tag in tags:
            for bit in range(len(arcs)):
                if (mask >> bit) & 1:
                    by_bit[bit].append((mask, tag))

    full = (1 << len(arcs)) - 1

    @lru_cache(None)
    def dp(remaining, used_tags, rows):
        if remaining == 0:
            return tuple(int(used_tags == 3 and rows == target) for target in range(8, 12))
        if rows >= 11:
            return (0, 0, 0, 0)
        bit = (remaining & -remaining).bit_length() - 1
        total = [0, 0, 0, 0]
        for mask, tag in by_bit[bit]:
            if (mask & remaining) != mask or (used_tags & tag):
                continue
            sub = dp(remaining ^ mask, used_tags | tag, rows + 1)
            for i in range(4):
                total[i] += sub[i]
        return tuple(total)

    counts = dp(full, 0, 0)
    return zstar, counts, dp.cache_info().currsize


def main(census_path):
    rows = [tuple(map(int, line.split())) for line in Path(census_path).read_text().splitlines() if line.strip()]
    assert len(rows) == 1479
    totals = []
    for index in SELECTED:
        support = rows[index]
        excess = [mask.bit_count() - 1 for mask in support]
        assert excess == [4, 1, 1, 1, 1, 2, 2, 2]
        zstar, counts, states = count_row_covers(support)
        total = sum(counts)
        totals.append(total)
        print(f"{index} z={zstar} rows8={counts[0]} rows9={counts[1]} rows10={counts[2]} rows11={counts[3]} total={total} dp_states={states}")
    print(f"TOTAL exact row partitions across the 12 supports: {sum(totals)}")
    print("These are physical-row partitions only; no rank or pair-deficit constraints are imposed.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: row_cover_census.py census309.txt")
    main(sys.argv[1])
