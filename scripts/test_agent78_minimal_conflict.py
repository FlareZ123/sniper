#!/usr/bin/env python3
"""Replay Agent 78's universal shortest-conflict compiler theorem with pinned Lean."""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "problems/priority-queue-layout-density-conflicts/sims/MinimalConflict78.lean"
EXPECTED_BLOB = "eb6e524d344b60052491bdb0a1ea0b664188c80f"
REQUIRED = (
    "theorem exists_shortest",
    "theorem no_shorter_left",
    "theorem no_shorter_right",
    "theorem third_unique",
    "theorem shortest_matches",
    "theorem conflict_iff_pattern",
    "theorem pattern_unique",
)
text = SOURCE.read_text(encoding="utf-8")
missing = [decl for decl in REQUIRED if decl not in text]
if missing:
    raise SystemExit(f"missing universal declarations: {missing}")
if any(token in text for token in ("sorry", "admit")):
    raise SystemExit("unaccepted placeholder found in Lean source")
blob = subprocess.run(
    ["git", "hash-object", str(SOURCE)],
    cwd=ROOT, check=True, text=True, capture_output=True,
).stdout.strip()
if blob != EXPECTED_BLOB:
    raise SystemExit(f"source revision mismatch: expected {EXPECTED_BLOB}, got {blob}")
version = subprocess.run(["lean", "--version"], check=True, text=True, capture_output=True).stdout.strip()
if "4.36.0-rc2" not in version:
    raise SystemExit(f"unexpected Lean toolchain: {version}")
result = subprocess.run(["lean", str(SOURCE)], cwd=ROOT, text=True, capture_output=True)
if result.returncode:
    sys.stderr.write(result.stdout)
    sys.stderr.write(result.stderr)
    raise SystemExit(result.returncode)
print(f"PASS: exact blob {blob}")
print(f"PASS: {len(REQUIRED)} universal declarations kernel-checked")
print(version)
print(result.stdout, end="")
