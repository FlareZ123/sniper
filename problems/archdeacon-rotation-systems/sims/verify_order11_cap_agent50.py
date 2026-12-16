#!/usr/bin/env python3
"""Independent output audit for the order-11 two-branch cap computation."""
from collections import Counter
from math import comb
from pathlib import Path
import re
import sys

high, uniform, nonuniform = map(Path, sys.argv[1:])
classes = set()
by_p = Counter()
declared = 0
current = None
for line in high.read_text().splitlines():
    if line.startswith("N="):
        current = int(line.split()[0][2:])
    elif line.startswith("slack "):
        assert current == 10
        m = re.fullmatch(r"slack (\d+) classes=(\d+) profiles=(.*) reps=\d+", line)
        assert m, line
        slack, count = int(m.group(1)), int(m.group(2))
        profiles = [(int(p), int(c)) for p, c in re.findall(r"\((\d+),(\d+)\)", m.group(3))]
        assert profiles and len({p for p, _ in profiles}) == 1
        declared += count
        p = profiles[0][0]
        for _, c in profiles:
            assert slack == 84*comb(10, 7) + 10*comb(5, 2)*c - 4*comb(6, 3)*p
        by_p[p] += count
    elif line.startswith("class "):
        z = line[6:]
        assert current == 10 and len(z) == 90 and z not in classes
        classes.add(z)
expected = {147: 22007, 148: 4407, 149: 516, 150: 37}
assert dict(by_p) == expected, (dict(by_p), expected)
assert declared == len(classes) == 26967, (declared, len(classes))
for path, uniform_flag in [(uniform, "uniform=1"), (nonuniform, "uniform=0")]:
    data = path.read_text()
    assert f"odd {uniform_flag}" in data
    m = re.search(r"odd result .*gapPassed=(\d+) assignments=(\d+) witnesses=(\d+)", data)
    assert m and tuple(map(int, m.groups())) == (0, 0, 0), data[-2000:]
    assert "WITNESS " not in data
print("PASS: all 26,967 order-10 high classes replayed; both order-11 branches have zero survivors.")
