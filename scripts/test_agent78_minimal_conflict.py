#!/usr/bin/env python3
"""Replay Agent 78's exact theorem bundles with checksum-pinned Lean."""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCES = (
    (
        "problems/priority-queue-layout-density-conflicts/sims/MinimalConflict78.lean",
        "eb6e524d344b60052491bdb0a1ea0b664188c80f",
        (
            "theorem exists_shortest",
            "theorem no_shorter_left",
            "theorem no_shorter_right",
            "theorem third_unique",
            "theorem shortest_matches",
            "theorem conflict_iff_pattern",
            "theorem pattern_unique",
        ),
    ),
    (
        "problems/priority-queue-layout-density-conflicts/sims/BExtensionHardness78.lean",
        "ce9dc55689fd9241a6dfcc3875bce99b35c93323",
        (
            "theorem decode_independent",
            "theorem encode_valid",
            "theorem decode_encode",
            "theorem encode_decode",
            "def coloringBijection",
        ),
    ),
    (
        "problems/priority-queue-layout-density-conflicts/sims/GroundedLObstruction78.lean",
        "",
        (
            "theorem no_order_pL_before_pR",
            "theorem no_order_pR_before_pL",
        ),
    ),
)
version = subprocess.run(
    ["lean", "--version"], check=True, text=True, capture_output=True
).stdout.strip()
if "4.36.0-rc2" not in version:
    raise SystemExit(f"unexpected Lean toolchain: {version}")
for relative, expected_blob, required in SOURCES:
    source = ROOT / relative
    text = source.read_text(encoding="utf-8")
    missing = [decl for decl in required if decl not in text]
    if missing:
        raise SystemExit(f"{relative}: missing declarations: {missing}")
    if any(token in text for token in ("sorry", "admit")):
        raise SystemExit(f"{relative}: unaccepted placeholder found")
    blob = subprocess.run(
        ["git", "hash-object", str(source)],
        cwd=ROOT, check=True, text=True, capture_output=True,
    ).stdout.strip()
    if expected_blob and blob != expected_blob:
        raise SystemExit(
            f"{relative}: expected blob {expected_blob}, got {blob}"
        )
    result = subprocess.run(
        ["lean", str(source)], cwd=ROOT, text=True, capture_output=True
    )
    if result.returncode:
        sys.stderr.write(result.stdout)
        sys.stderr.write(result.stderr)
        raise SystemExit(result.returncode)
    print(f"PASS: {relative} ({blob})")
    print(f"PASS: {len(required)} declarations kernel-checked")
print(version)

python_test = ROOT / "problems/priority-queue-layout-density-conflicts/sims/check_BExtensionHardness78.py"
result = subprocess.run(
    ["python3", str(python_test)], cwd=ROOT, text=True, capture_output=True
)
if result.returncode:
    sys.stderr.write(result.stdout)
    sys.stderr.write(result.stderr)
    raise SystemExit(result.returncode)
print(result.stdout, end="")
