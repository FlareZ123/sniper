#!/usr/bin/env python3
"""Conditional parity filter for the p=23 quadrilateral angle census.

Input: stdout of sims/quad_census_ordered.cpp 23.
The filter assumes the four prototile side lengths are pairwise distinct.
For an ordinary vertex, a corner-count parity vector other than 0000 or 1111
forces at least one mismatched ray. A tiling has at most 2*T such mismatch
rays, because each open seam contains a T-junction and has two endpoints.
This is only a necessary-condition filter; it does not dispose of repeated-side
cases or prove that a surviving angle vector tiles the sphere.
"""
from functools import lru_cache
import re
import sys


def parse(lines):
    out = []
    for i, line in enumerate(lines):
        if not line.startswith("ANGLES "):
            continue
        m = re.match(r"ANGLES ([0-9,]+) / (\\d+) T(.*)", line)
        if not m:
            raise ValueError(f"unrecognized candidate line: {line!r}")
        angles = tuple(map(int, m.group(1).rstrip(",").split(",")))
        t_values = tuple(map(int, m.group(3).split()))
        if i + 1 >= len(lines):
            raise ValueError("candidate is missing its vertex-pattern line")
        patterns = []
        for row in re.findall(
            r"\\((\\d+),(\\d+),(\\d+),(\\d+);([12])\\)", lines[i + 1]
        ):
            patterns.append((tuple(map(int, row[:4])), int(row[4])))
        if not patterns:
            raise ValueError(f"no patterns parsed for {angles}")
        out.append((angles, t_values, patterns))
    return out


def minimum_mismatches(patterns, p=23):
    # q=1 denotes a T vertex. Only ordinary (q=2) vertices are charged.
    charges = []
    for counts, q in patterns:
        parity = tuple(x & 1 for x in counts)
        forced = int(q == 2 and len(set(parity)) != 1)
        charges.append(forced)

    @lru_cache(maxsize=None)
    def dp(i, rem):
        if i == len(patterns):
            return {0: 0} if rem == (0, 0, 0, 0) else {}
        counts, q = patterns[i]
        max_mult = min(
            (rem[j] // counts[j] for j in range(4) if counts[j]),
            default=p,
        )
        best = {}
        for mult in range(max_mult + 1):
            nxt = tuple(rem[j] - mult * counts[j] for j in range(4))
            for t, cost in dp(i + 1, nxt).items():
                nt = t + (mult if q == 1 else 0)
                nc = cost + mult * charges[i]
                if nt not in best or nc < best[nt]:
                    best[nt] = nc
        return best

    return dp(0, (p, p, p, p))


def main():
    candidates = parse(sys.stdin.read().splitlines())
    if not candidates:
        raise SystemExit("no ANGLES records found on stdin")
    survivors = []
    print("angles; allowed T; minimum forced ordinary mismatches; survives 2T cap")
    for angles, t_values, patterns in candidates:
        minima = minimum_mismatches(patterns)
        row = {t: minima.get(t) for t in t_values}
        good = [t for t in t_values if row[t] is not None and row[t] <= 2 * t]
        if good:
            survivors.append(angles)
        print(f"{angles}; {t_values}; {row}; {bool(good)}")
    print("distinct-side survivors:", survivors)


if __name__ == "__main__":
    main()
