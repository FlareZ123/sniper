#!/usr/bin/env python3
"""Independent output audit for the A24 high-family and order-11 cap computation."""
from collections import Counter, defaultdict
from math import comb
from pathlib import Path
import re
import sys

high, uniform, nonuniform = map(Path, sys.argv[1:])
classes = defaultdict(set)
by_p = defaultdict(Counter)
declared = Counter()
current = None
for line in high.read_text().splitlines():
    if line.startswith("N="):
        current = int(line.split()[0][2:])
    elif line.startswith("slack "):
        assert current in range(6, 11)
        m = re.fullmatch(r"slack (-?\d+) classes=(\d+) profiles=(.*) reps=\d+", line)
        assert m, line
        slack, count = int(m.group(1)), int(m.group(2))
        profiles = [(int(p), int(c)) for p, c in re.findall(r"\((\d+),(\d+)\)", m.group(3))]
        assert profiles and len({p for p, _ in profiles}) == 1
        declared[current] += count
        p = profiles[0][0]
        for _, c in profiles:
            assert slack == 84*comb(current, 7) + 10*comb(current-5, 2)*c - 4*comb(current-4, 3)*p
        by_p[current][p] += count
    elif line.startswith("class "):
        z = line[6:]
        assert current in range(6, 11) and len(z) == current*(current-1)
        assert z not in classes[current]
        classes[current].add(z)
expected_counts = {6: 2, 7: 5, 8: 237, 9: 5211, 10: 26967}
for n, expected in expected_counts.items():
    assert declared[n] == len(classes[n]) == expected, (n, declared[n], len(classes[n]), expected)
expected_profiles = {
    7: {26: 5},
    8: {49: 172, 50: 50, 51: 12, 52: 3},
    9: {88: 4790, 90: 421},
    10: {147: 22007, 148: 4407, 149: 516, 150: 37},
}
for n, expected in expected_profiles.items():
    assert dict(by_p[n]) == expected, (n, dict(by_p[n]), expected)
for path, uniform_flag in [(uniform, "uniform=1"), (nonuniform, "uniform=0")]:
    data = path.read_text()
    head = re.search(r"odd (uniform=[01]) groups=(\d+) rooted=(\d+) rootsAdded=(\d+)", data)
    assert head and head.group(1) == uniform_flag
    assert all(int(x) > 0 for x in head.groups()[1:]), data[:1000]
    m = re.search(r"odd result pairs=(\d+) degreeReject=(\d+) aligned=(\d+) gapBlocks=(\d+) gapPassed=(\d+) assignments=(\d+) witnesses=(\d+)", data)
    assert m, data[-2000:]
    pairs, degree_reject, aligned, gap_blocks, gap_passed, assignments, witnesses = map(int, m.groups())
    assert pairs > 0 and aligned > 0 and gap_blocks > 0
    assert (gap_passed, assignments, witnesses) == (0, 0, 0), data[-2000:]
    assert "WITNESS " not in data
print("PASS: complete high families 6-10, both nonvacuous order-11 branches, and no order-9 p=89 class.")
