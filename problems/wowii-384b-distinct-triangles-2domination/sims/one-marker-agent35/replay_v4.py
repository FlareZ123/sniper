#!/usr/bin/env python3
"""Verify complete final-frontier coverage; replay 30 exact final graph intervals.
The earlier integer/RUP exclusions are proof dependencies, not re-proved by this driver.
"""
import hashlib
import pathlib
import re
import subprocess
import tempfile

here = pathlib.Path(__file__).resolve().parent
prior = here.parent / "one-marker-agent11"
frontier = prior / "frontier.txt"
fixed = prior / "anchor-checkpoint-manifest.txt"
grouped = prior / "frontier-first-checkpoint.txt"
source = here / "interval_v4.cpp"
def gitblob(p):
    data = p.read_bytes()
    return hashlib.sha1(("blob %d\0" % len(data)).encode() + data).hexdigest()
for p, expect in [
    (frontier, "d68ede0ae7af823c071797439ff713574a9d12cf"),
    (fixed, "355ac878ef29fd002b8e2583f7b8df49af5e22b3"),
    (grouped, "baa5c8033e01f564d4017bbbf985a3857ff663fd"),
    (source, "892a1ea9b10cdd5ee965c72dbedd80825b5c569a")]:
    assert gitblob(p) == expect, (p, gitblob(p))
rows = [x.split() for x in frontier.read_text().splitlines()]
assert len(rows) == 60
universe = {(r, int(a)) for r, (_, _, _, _, aa) in enumerate(rows)
            for a in aa.split(",")}
assert len(universe) == 172
group_rows = [int(x.split()[0]) for x in grouped.read_text().splitlines()
              if x.strip() and not x.startswith("#")]
assert len(set(group_rows)) == len(group_rows) == 6
group_ex = {(r, a) for r, a in universe if r in group_rows}
fixed_list = [tuple(map(int, t.split("-")))
              for x in fixed.read_text().splitlines() if x.strip() and not x.startswith("#")
              for t in x.split()[3].split(",")]
fixed_ex = set(fixed_list)
assert len(group_ex) == 12 and len(fixed_list) == len(fixed_ex) == 105
assert not group_ex & fixed_ex and fixed_ex <= universe
residue = universe - group_ex - fixed_ex
assert len(residue) == 55 and len({r for r, a in residue}) == 18

def mm_lemma(r):
    h, profile, typ, k, aa = rows[r]
    a, u, z, b, s, t = map(int, profile)
    return typ == "MM" and (a, u, z, b) == (1, 0, 0, 1) and s > t + 2
analytic = {(r, a) for r, a in residue if mm_lemma(r)}
assert len(analytic) == 49 and len({r for r, a in analytic}) == 14
cases = [(35, 7, 17628, 3263), (35, 10, 16151, 1780),
         (36, 7, 12662, 1822), (47, 3, 1199, 1815), (47, 7, 268, 1342)]
matrix = [[3094, 232, 2031, 3033, 252],
          [1939, 370, 860, 3276, 295],
          [838, 469, 739, 3550, 339],
          [15101, 1731, 6367, 7123, 1304]]
last = {(r, a) for r, a, *_ in cases} | {(52, 10)}
assert residue - analytic == last
assert rows[35][:4] == ["15", "100152", "AM", "2"]
assert rows[36][:4] == ["15", "100152", "AM", "3"]
assert rows[47][:4] == ["15", "101153", "AB", "5"]
assert rows[52][:4] == ["17", "000270", "AM", "3"]

with tempfile.TemporaryDirectory() as d:
    exe = pathlib.Path(d) / "interval"
    subprocess.run(["g++", "-std=c++20", "-O3", str(source), "-o", str(exe)], check=True)
    total = 0
    def execute(r, a, lab, expected, *extra):
        out = subprocess.check_output([str(exe), str(frontier), str(r), str(a),
                                       "-1", "0", "0", str(lab),
                                       *map(str, extra)], text=True)
        print(out.strip(), flush=True)
        assert "RESULT EXCLUDED " in out and "SURVIVING GRAPH" not in out
        n = int(re.search(r"\bnodes=(\d+)", out).group(1))
        assert n == expected, (r, a, lab, extra, n, expected)
        return n
    for row, anchor, *counts in cases:
        for lab, count in enumerate(counts):
            total += execute(row, anchor, lab, count)
    for bc, counts in enumerate(matrix):
        for gc, count in enumerate(counts):
            total += execute(52, 10, 0, count, bc, gc)
    assert total == 110873
print("PASS: 172 = 12 grouped + 105 fixed + 49 analytic + 6 graph branches; 30 subcases, 110873 nodes")
