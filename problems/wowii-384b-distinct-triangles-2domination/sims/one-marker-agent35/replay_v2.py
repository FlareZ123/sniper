#!/usr/bin/env python3
"""Replay the exact Agent35 v2 exclusions (seven anchor branches)."""
import hashlib
import pathlib
import re
import subprocess
import tempfile

here = pathlib.Path(__file__).resolve().parent
frontier = here.parent / "one-marker-agent11" / "frontier.txt"
code = here / "interval_v2.cpp"
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(frontier) == "1d72d698fbeadfaba08e57167d4ce203d25a8b57e0332ecf079405fb51c1668d"
assert sha(code) == "eb1d9e45a1bd68b4b482c548ab89db021d70affedf29b5e2108c2c5428a27840"
cases = [(37, 3, 31850, 107809), (37, 7, 58503, 226065),
         (37, 9, 43876, 148601), (37, 10, 43690, 148355),
         (40, 7, 23930, 48989), (40, 9, 34899, 71836),
         (40, 10, 34763, 71400)]
rows = frontier.read_text().splitlines()
with tempfile.TemporaryDirectory() as d:
    exe = pathlib.Path(d) / "interval"
    subprocess.run(["g++", "-std=c++20", "-O3", str(code), "-o", str(exe)], check=True)
    for row, anchor, *counts in cases:
        h, profile, typ, k, anchors = rows[row].split()
        assert h == "15" and profile in ("100152", "100161") and typ == "MM"
        assert int(anchor) in map(int, anchors.split(","))
        for label, expected in enumerate(counts):
            out = subprocess.check_output([str(exe), str(frontier), str(row), str(anchor),
                                           "1", "0", "0", str(label)], text=True)
            print(out.strip(), flush=True)
            assert "RESULT EXCLUDED " in out and "SURVIVING GRAPH" not in out
            assert int(re.search(r"\bnodes=(\d+)", out).group(1)) == expected
print("PASS: seven anchor branches; both degree-three label assignments")
