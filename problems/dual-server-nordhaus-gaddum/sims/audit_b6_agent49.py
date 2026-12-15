#!/usr/bin/env python3
"""Replay the complete A30/A81 order-26 six-server certificate chain."""
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
AUDIT = HERE / "order26-six-agent81"
for name in (
    "verify.py",
    "verify_completion.py",
    "compact-d5.b64",
    "compact-d6.b64",
    "compact-d7.b64",
    "completion-four.b64",
    "completion-five-l0.b64",
    "completion-five-l1.b64",
):
    assert (AUDIT / name).is_file(), f"missing pinned A81 dependency: {name}"
for script in ("verify.py", "verify_completion.py"):
    subprocess.run([sys.executable, script], cwd=AUDIT, check=True)
