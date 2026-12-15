#!/usr/bin/env python3
"""Inspect the pinned A4 source for the exact singleton-center threshold routine."""
import ast
from pathlib import Path
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[1]
ARCHIVE = ROOT / "sims" / "Six27A4.tar.gz"
with tempfile.TemporaryDirectory() as td:
    with tarfile.open(ARCHIVE, "r:gz") as tf:
        tf.extractall(td)
    for py in sorted(Path(td).rglob("*.py")):
        source = py.read_text()
        tree = ast.parse(source)
        for node in ast.walk(tree):
            if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)) and (
                "threshold" in node.name or "trace_bound" in node.name
            ):
                print(f"\n--- {py.name}:{node.name} lines {node.lineno}-{node.end_lineno} ---")
                print("\n".join(source.splitlines()[node.lineno-1:node.end_lineno]))

from fractions import Fraction
from math import comb

def repair_count(V, x, d, opposite):
    count = 0
    while x:
        if V <= 0:
            raise AssertionError("repair recurrence exhausted candidate set")
        coverers = min(V, max(1, d - opposite + 1))
        removed = (x * coverers + V - 1) // V
        x = max(0, x - removed)
        V -= 1
        count += 1
    return count

def miss_probability(n, k, h):
    if n - k < h:
        return Fraction(0)
    return Fraction(comb(n - k, h), comb(n, h))

def center_excluded(n, A, d, m):
    union_floor = max(2 * d, A) - 3
    for t in range(2, m):
        V = n - 2 - t
        x = min(V, n - 2 - union_floor)
        anchored = 2 + t + repair_count(V, x, d, t)
        split = min(
            Fraction(2 + m) + (n - 2 - m) *
            (miss_probability(m, r, t) + miss_probability(m, m-r, t))
            for r in range(1, m)
        )
        if not (anchored < A + 1 or split < A + 1):
            return False
    return True

def center_threshold(n, A, d):
    for m in range(max(3, d - 2), n - 2):
        if not center_excluded(n, A, d, m):
            return m + 2
    raise AssertionError("no surviving center degree")

expected_26 = {4: 7, 5: 11, 6: 11, 7: 13}
expected_27 = {2: 7, 3: 7, 4: 7, 5: 12, 6: 14, 7: 14, 8: 14}
actual_26 = {d: center_threshold(26, 12, d) for d in expected_26}
actual_27 = {d: center_threshold(27, 13, d) for d in expected_27}
assert actual_26 == expected_26, (actual_26, expected_26)
assert actual_27 == expected_27, (actual_27, expected_27)
print("PASS: exact center thresholds", actual_26, actual_27)
