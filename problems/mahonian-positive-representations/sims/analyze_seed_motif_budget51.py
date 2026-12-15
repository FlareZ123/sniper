#!/usr/bin/env python3
"""Apply the singleton second-subleading fibre gate to the 186-law narrow packet."""
import sys
from valley_motif_fibers51 import data, degree_gate, weight_counts

PIV = [0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]


def decode(line):
    label, encoded = line.strip().split("|", 1)
    if len(encoded) != len(PIV):
        raise ValueError(f"{label}: expected 34 coordinates, got {len(encoded)}")
    coordinates = [int(ch, 36) - 12 for ch in encoded]
    vector = [0] * 50
    for index, value in zip(PIV, coordinates):
        vector[index] = value
    return label, vector


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: analyze_seed_motif_budget51.py seed67.txt")
    labels = []
    saturated = []
    failures = []
    for line in open(sys.argv[1], encoding="utf-8"):
        if not line.strip():
            continue
        label, vector = decode(line)
        rows = list(data(vector))
        bad, tight = degree_gate(rows)
        if bad:
            failures.append((label, "degree/tight", bad))
        counts = {r: weight_counts(rows, r) for r in range(7)}
        for k, items in tight.items():
            if not (3 <= k <= 6) or sum(item[-1] for item in items) != 1:
                continue
            first = counts[k - 1][k]
            first_bound = 3 * k + 4
            if first > first_bound:
                failures.append((label, "first-subleading", k, first, first_bound))
            elif first == first_bound:
                second = counts[k - 2][k]
                second_bound = (3 * k * k + 13 * k + 10) // 2
                saturated.append((label, k, first, second, second_bound))
                if second > second_bound:
                    failures.append((label, "second-subleading", k, second, second_bound))
        labels.append(label)
    print("Reconstructed narrow laws:", len(labels))
    print("First-subleading saturated chambers:", len(saturated))
    for row in saturated:
        print("SAT", *row)
    print("Necessary-gate violations:", len(failures))
    for row in failures[:30]:
        print("FAIL", *row)
    if failures:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
