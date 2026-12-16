#!/usr/bin/env python3
"""Four disjoint p=7 shards; each must exit successfully and match all counts."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
import tempfile

EXPECTED = [
    (0, 8, 453207, 4230, 3464958, 3618397, 3122877, 111792807, 16807, 0, 3843),
    (8, 16, 212284, 844, 30940, 33835, 8155, 3088909, 16807, 0, 405),
    (16, 24, 117385, 4789, 2927155, 2954834, 2145495, 108616419, 16807, 0, 1221),
    (24, 33, 30060, 1006, 104608, 111635, 103757, 26829971, 16807, 0, 1046),
]
KEYS = "relations consistent tensors profiles linear_ok projected max embeds rank222".split()
with tempfile.TemporaryDirectory() as td:
    exe = str(Path(td) / "cross64")
    subprocess.run(["g++", "-std=c++17", "-O3", "-DPRIME=7", str(Path(__file__).with_name("ternary_cross64.cpp")), "-o", exe], check=True)
    def run(row):
        lo, hi, *expected = row
        q = subprocess.run([exe, str(lo), str(hi)], capture_output=True, text=True, check=True)
        assert f"p 7 relations 366 canonical 33 shard {lo}:{hi} calibration PASS" in q.stderr
        words = q.stdout.splitlines()[0].split()
        assert words[:5] == ["p","7","shard",str(lo),str(hi)]
        got = dict(zip(words[5::2], map(int, words[6::2])))
        assert [got[k] for k in KEYS] == expected, (lo, got, expected)
        print(q.stdout, end="")
    with ThreadPoolExecutor(max_workers=4) as pool:
        list(pool.map(run, EXPECTED))
print("PASS: all 33 canonical relations, zero surviving full-row embeddings")
