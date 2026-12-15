#!/usr/bin/env python3
"""Reproduce the exact all-parameter certificates for Agent37's second quotient band."""
from __future__ import annotations

import hashlib
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / "problems" / "bounded-ary-partition-extrema"

PINS = {
    "im-results/second-band-extrema-agent37.md": "af82f3a5d4c5e018da450e9384a209c86e4b08dd",
    "sims/second-band-upper-agent37.py": "ac6a62fdfe3ce29ef4dfbae30b4437fcf48b4c1a",
    "sims/second-band-lower-agent37.py": "2873359ee520f32afc41a7a6aa540b5df0c82cd3",
}

def git_blob_sha(path: Path) -> str:
    data = path.read_bytes()
    header = b"blob " + str(len(data)).encode("ascii") + b"\0"
    return hashlib.sha1(header + data).hexdigest()

for relative, expected in PINS.items():
    path = BASE / relative
    actual = git_blob_sha(path)
    if actual != expected:
        raise SystemExit(f"source pin mismatch: {relative}: {actual} != {expected}")
    print(f"PIN PASS {relative} {actual}")

for label, filename, expected_regions in (
    ("upper", "second-band-upper-agent37.py", 70),
    ("lower", "second-band-lower-agent37.py", 57),
):
    script = BASE / "sims" / filename
    completed = subprocess.run(
        [sys.executable, "-B", str(script)],
        cwd=ROOT,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        check=False,
    )
    if completed.stdout:
        print(completed.stdout, end="")
    if completed.stderr:
        print(completed.stderr, file=sys.stderr, end="")
    if completed.returncode:
        raise SystemExit(f"{label} checker exited {completed.returncode}")
    summary = f"PASS regions {expected_regions}"
    if summary not in completed.stdout.splitlines():
        raise SystemExit(f"{label} checker did not report {summary!r}")
    print(f"PASS {label}: {expected_regions} exact parameter regions")
print("PASS second-band proof reproduction")
