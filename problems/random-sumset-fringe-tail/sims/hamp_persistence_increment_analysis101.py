#!/usr/bin/env python3
"""Analyze exact normalized HAMP difference histograms.

Input rows are emitted by hamp_persistence55.cpp:
    diameter H_0 H_1 ... H_cap

For each h, C_n(h)=sum_{m<n}(n-m)H_m(h).  We report all
divot onsets/disappearances and sign variation of the second differences
of the two adjacent-bin gaps.  No floating point arithmetic is used.
"""
import argparse
from pathlib import Path


def read_hist(path):
    rows = []
    for line in Path(path).read_text().splitlines():
        if not line.strip():
            continue
        row = [int(x) for x in line.split()]
        assert row[0] == len(rows), (row[0], len(rows))
        rows.append(row[1:])
    assert rows and rows[0][0] == 1
    cap = len(rows[0]) - 1
    assert all(len(row) == cap + 1 for row in rows)
    for m, row in enumerate(rows):
        assert all(x >= 0 for x in row)
        assert row[0] == (1 if m == 0 else 0)
        assert all(row[h] == 0 for h in range(m + 1, cap + 1))
        assert sum(row) <= (1 << max(0, m - 1))
    return rows


def signs(values):
    out = []
    for x in values:
        s = (x > 0) - (x < 0)
        if s and (not out or out[-1] != s):
            out.append(s)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("histogram")
    args = ap.parse_args()
    H = read_hist(args.histogram)
    nmax, cap = len(H), len(H[0]) - 1
    cumulative = [0] * (cap + 1)
    counts = [0] * (cap + 1)
    seen = set()
    onsets, losses = [], []
    for n, row in enumerate(H, 1):
        cumulative = [x + y for x, y in zip(cumulative, row)]
        counts = [x + y for x, y in zip(counts, cumulative)]
        current = {h for h in range(1, min(cap - 1, n - 2) + 1)
                   if counts[h - 1] > counts[h] < counts[h + 1]}
        onsets.extend((h, n, counts[h - 1], counts[h], counts[h + 1])
                      for h in sorted(current - seen))
        losses.extend((h, n, counts[h - 1], counts[h], counts[h + 1])
                      for h in sorted(seen - current))
        seen |= current
    print(f"exact frontier: n<={nmax}, h<={cap-1}")
    print("onsets (h,n,left,center,right):")
    for item in onsets:
        print(*item)
    print("disappearances (h,n,left,center,right):")
    for item in losses:
        print(*item)
    print("second-difference sign patterns; -1=negative, +1=positive")
    onset_by_h = {h: n for h, n, *_ in onsets}
    for h in range(1, cap):
        left = signs([row[h - 1] - row[h] for row in H])
        right = signs([row[h + 1] - row[h] for row in H])
        left_prefix = []
        right_prefix = []
        sl = sr = 0
        for row in H:
            sl += row[h - 1] - row[h]
            sr += row[h + 1] - row[h]
            left_prefix.append(sl)
            right_prefix.append(sr)
        print(f"h={h}: left={left}, right={right}")
        if h in onset_by_h:
            n0 = onset_by_h[h]
            left_bad = [m for m in range(n0, nmax) if left_prefix[m] < 0]
            right_bad = [m for m in range(n0, nmax) if right_prefix[m] < 0]
            left_tail = next((m for m in range(nmax) if all(x >= 0 for x in left_prefix[m:])), None)
            right_tail = next((m for m in range(nmax) if all(x >= 0 for x in right_prefix[m:])), None)
            print(f"  onset n={n0}: negative later slopes left={left_bad}, right={right_bad}; "
                  f"eventual nonnegative-prefix starts left={left_tail}, right={right_tail}")
    if losses:
        raise SystemExit("HAMP C4.2 counterexample found in exact finite range")


if __name__ == "__main__":
    main()
