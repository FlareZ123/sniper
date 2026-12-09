#!/usr/bin/env python3
"""Validate a completed 53 x 58 prefix-group census against its frozen table."""
import pathlib
import re
import sys

ranges = [(0, 14), (14, 27), (27, 40), (40, 53)]
assert len(sys.argv) == 5, "supply the four logs in the documented order"
allrows = {}
pattern = re.compile(
    r"T (\d+) group (\d+) extensions (\d+) h1 (\d+) "
    r"h2 (\d+),(\d+),(\d+) ext (\d+),(\d+),(\d+),(\d+),(\d+) sec ([0-9.e+]+)"
)
for (lo, hi), name in zip(ranges, sys.argv[1:]):
    s = pathlib.Path(name).read_text()
    lines = s.splitlines()
    assert lines[0] == "T 53 P 791 prefix groups 58"
    assert lines[-1] == "DONE" and "WITNESS" not in s
    seen = []
    for line in lines[1:-1]:
        m = pattern.fullmatch(line)
        assert m, line
        vals = list(map(int, m.groups()[:12]))
        t, g = vals[:2]
        assert (t, g) not in allrows
        assert vals[-1] == 0
        allrows[t, g] = vals[2:]
        seen.append((t, g))
    assert seen == [(t, g) for t in range(lo, hi) for g in range(58)]
assert set(allrows) == {(t, g) for t in range(53) for g in range(58)}
actual = []
for t in range(53):
    sums = [sum(allrows[t, g][i] for g in range(58)) for i in range(10)]
    assert sums[0] == 791 and sums[-1] == 0
    actual.append([t] + sums)
table = pathlib.Path(__file__).with_name("rank7_width8_counts87.tsv")
expected = [list(map(int, x.split())) for x in table.read_text().splitlines()[1:]]
assert actual == expected
totals = [sum(row[i] for row in actual) for i in range(1, 11)]
assert totals == [41923,1989474,6801269656,905119856,66580045,908807009,175337,67333429074,2995103,0]
print("PASS: 3074 groups, 41923 orbit pairs; exact frozen counts:", totals)
