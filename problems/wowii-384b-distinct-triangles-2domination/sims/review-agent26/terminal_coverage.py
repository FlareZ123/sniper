#!/usr/bin/env python3
"""Independent terminal-theorem coverage arithmetic; no graph-refutation claim."""
from pathlib import Path
import argparse
import hashlib
import json

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--sources", type=Path, default=Path(__file__).resolve().parent.parent / "one-marker-agent11",
                    help="Directory containing the three pinned one-marker frontier manifests")
root = parser.parse_args().sources
expected = {
    "frontier.txt": "d68ede0ae7af823c071797439ff713574a9d12cf",
    "anchor-checkpoint-manifest.txt": "355ac878ef29fd002b8e2583f7b8df49af5e22b3",
    "frontier-first-checkpoint.txt": "baa5c8033e01f564d4017bbbf985a3857ff663fd",
}
for name, sha in expected.items():
    data = (root / name).read_bytes()
    got = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    assert got == sha, (name, sha, got)

rows = []
for line in (root / "frontier.txt").read_text().splitlines():
    h, profile, kind, k, anchors = line.split()
    rows.append((int(h), tuple(map(int, profile)), kind, int(k), tuple(map(int, anchors.split(",")))))
universe = [(i, a) for i, row in enumerate(rows) for a in row[4]]
assert len(rows) == 60 and len(universe) == len(set(universe)) == 172
removed_by_group = []
for line in (root / "frontier-first-checkpoint.txt").read_text().splitlines():
    if line and not line.startswith("#"):
        group = int(line.split()[0])
        removed_by_group.extend((group, a) for a in rows[group][4])
removed_by_fixed = []
for line in (root / "anchor-checkpoint-manifest.txt").read_text().splitlines():
    if line and not line.startswith("#"):
        removed_by_fixed.extend(tuple(map(int, key.split("-"))) for key in line.split()[-1].split(","))
removed = removed_by_group + removed_by_fixed
assert len(removed_by_group) == 12 and len(removed_by_fixed) == 105
assert len(set(removed)) == 117 and set(removed) <= set(universe)

classes = {key: [] for key in ("MM", "AB", "AM17", "AM15")}
for rowno, anchor in sorted(set(universe) - set(removed)):
    h, (a, u, z, b, s, t), kind, k, _ = rows[rowno]
    hits = []
    if kind == "MM" and (a, u, z, b) == (1, 0, 0, 1) and s > t + 2:
        hits.append("MM")
    if kind == "AB" and (a, u, z, b) == (1, 0, 1, 1) and s >= 5 and t == 3:
        hits.append("AB")
    if kind == "AM" and h == 17 and (a, u, z, b, s, t) == (0, 0, 0, 2, 7, 0) and k == 3 and anchor == 10:
        hits.append("AM17")
    if kind == "AM" and h == 15 and (a, u, z, b, s, t) == (1, 0, 0, 1, 5, 2) and k in (2, 3):
        hits.append("AM15")
    assert len(hits) == 1, (rowno, anchor, hits)
    classes[hits[0]].append((rowno, anchor))

counts = {key: len(value) for key, value in classes.items()}
assert counts == {"MM": 49, "AB": 2, "AM17": 1, "AM15": 3}
assert classes["AB"] == [(47, 3), (47, 7)]
assert classes["AM17"] == [(52, 10)]
assert classes["AM15"] == [(35, 7), (35, 10), (36, 7)]
print("PASS: 172 = 12 + 105 + (49 MM + 2 AB + 1 AM17 + 3 AM15)")
print(json.dumps({"counts": counts, "non_mm": {k: v for k, v in classes.items() if k != "MM"},
                  "mm_by_order": {h: sum(rows[i][0] == h for i, a in classes["MM"]) for h in (15, 17)}}, sort_keys=True))
