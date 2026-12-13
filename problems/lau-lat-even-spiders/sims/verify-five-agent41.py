#!/usr/bin/env python3
"""Independent literal replay of Agent 35's exact-five spider witnesses."""
from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

EXPECTED_LEAN_BLOB = "daeab036beafd328deb0b736883446e0afc301e7"
SOURCE = Path(__file__).with_name("SpiderFive35.lean")


def fail(message: str) -> None:
    raise SystemExit("FAIL: " + message)


raw = SOURCE.read_bytes()
git_blob = hashlib.sha1(
    b"blob " + str(len(raw)).encode("ascii") + b"\0" + raw
).hexdigest()
if git_blob != EXPECTED_LEAN_BLOB:
    fail(f"source blob {git_blob} != expected {EXPECTED_LEAN_BLOB}")
text = raw.decode("utf-8")

starts = list(re.finditer(r"(?m)^theorem witness_(\d+)\b", text))
expected_ks = list(range(3, 40))
if [int(m.group(1)) for m in starts] != expected_ks:
    fail("witness theorem indices are not exactly 3,...,39")

summaries = []
for j, start in enumerate(starts):
    next_theorem = re.search(r"(?m)^theorem\s+", text[start.end():])
    end = start.end() + next_theorem.start() if next_theorem else len(text)
    body = text[start.end():end]
    match = re.search(
        r"refine\s*⟨\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*\[(.*?)\],\s*\?_⟩",
        body,
        re.DOTALL,
    )
    if match is None:
        fail(f"k={start.group(1)}: witness tuple not found")

    k = int(start.group(1))
    hub, H, O = map(int, match.group(1, 2, 3))
    rows = [
        tuple(map(int, row.split(",")))
        for row in re.findall(
            r"⟨\s*(\d+(?:\s*,\s*\d+){9})\s*⟩", match.group(4)
        )
    ]
    if len(rows) != k:
        fail(f"k={k}: expected {k} rows, found {len(rows)}")
    if any(len(row) != 10 for row in rows):
        fail(f"k={k}: malformed row width")
    if H == O:
        fail(f"k={k}: the two weights coincide")

    labels = [hub] + [value for row in rows for value in row]
    if sorted(labels) != list(range(1, 10 * k + 2)):
        fail(f"k={k}: labels are not a permutation of 1,...,{10*k+1}")

    for i, row in enumerate(rows, start=1):
        e1, e2, e3, e4, e5, v1, v2, v3, v4, v5 = row
        equations = (
            e1 + e2 + v1 == O,
            e2 + e3 + v2 == H,
            e3 + e4 + v3 == O,
            e4 + e5 + v4 == H,
            e5 + v5 == O,
        )
        if not all(equations):
            fail(f"k={k}, leg={i}: incidence equation failed")

    if hub + sum(row[0] for row in rows) != H:
        fail(f"k={k}: hub equation failed")

    summaries.append(
        {
            "k": k,
            "rows": len(rows),
            "labels": len(labels),
            "permutation": True,
            "incidence": True,
            "hub": True,
            "distinct_weights": True,
        }
    )

result = {
    "status": "PASS",
    "source_blob": git_blob,
    "witnesses": len(summaries),
    "leg_rows": sum(item["rows"] for item in summaries),
    "checked_label_objects": sum(item["labels"] for item in summaries),
    "k_range": [3, 39],
    "all_permutations_and_weight_equations": True,
}
print(json.dumps(result, sort_keys=True))
