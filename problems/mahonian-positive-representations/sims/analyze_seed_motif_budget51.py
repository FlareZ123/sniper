#!/usr/bin/env python3
"""Apply all-order singleton coefficient budgets to the 186-law narrow packet."""
import sys
from valley_motif_fibers51 import data, degree_gate, lexicographic_singleton_gate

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
    budgets = []
    full = []
    failures = []
    for line in open(sys.argv[1], encoding="utf-8"):
        if not line.strip():
            continue
        label, vector = decode(line)
        rows = list(data(vector))
        bad, tight = degree_gate(rows)
        if bad:
            failures.append((label, "degree/tight", bad))
        for k, items in tight.items():
            if not (1 <= k <= 6) or sum(item[-1] for item in items) != 1:
                continue
            gate = lexicographic_singleton_gate(rows, k)
            if gate["status"] == "violation":
                failures.append((label, "lexicographic", k, gate["order"], str(gate["gap"])))
            elif gate["status"] == "slack":
                budgets.append((label, k, gate["order"], gate["counts"][gate["order"]],
                                gate["additional_family_budget"], gate["total_family_bound"],
                                len(gate["saturated"])))
            elif gate["status"] == "saturated":
                full.append((label, k, gate["tier_bounds"]))
        labels.append(label)
    print("Reconstructed narrow laws:", len(labels))
    print("First-slack tier count budgets:", len(budgets))
    for row in budgets[:100]:
        print("BUDGET", *row)
    print("Fully saturated score fibres:", len(full))
    for row in full:
        print("FULL", *row)
    print("Necessary-gate violations:", len(failures))
    for row in failures[:30]:
        print("FAIL", *row)
    if failures:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
