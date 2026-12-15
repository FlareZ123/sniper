#!/usr/bin/env python3
"""Independent exact replay driver for the conditional order-26 audit.

This driver intentionally invokes the checked-in, standard-library-only
verifiers as subprocesses, without -O, and fails closed on any nonzero exit.
It does not claim the graph reductions themselves are formally verified.
"""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
CHECKS = (
    ("A75 final (8,3,11) Farkas + analytic endpoints",
     "problems/dual-server-nordhaus-gaddum/sims/verify26_final_agent75.py"),
    ("A75 degree-nine exterior coverage",
     "problems/dual-server-nordhaus-gaddum/sims/verify26_coverage_agent75.py"),
    ("A144 eleven-target covering lemma",
     "problems/dual-server-nordhaus-gaddum/sims/verify26_eleven_target_agent144.py"),
    ("A81 six-server initial singleton certificate",
     "problems/dual-server-nordhaus-gaddum/sims/order26-six-agent81/verify.py"),
    ("A81 six-server completion certificate",
     "problems/dual-server-nordhaus-gaddum/sims/order26-six-agent81/verify_completion.py"),
)

for label, relative in CHECKS:
    path = ROOT / relative
    if not path.is_file():
        raise SystemExit(f"MISSING: {relative}")
    print(f"\n=== {label} ===", flush=True)
    proc = subprocess.run(
        [sys.executable, str(path)],
        cwd=ROOT,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        check=False,
    )
    print(proc.stdout, end="", flush=True)
    if proc.returncode:
        raise SystemExit(f"FAIL ({proc.returncode}): {label}")
print("\nPASS: all five exact replay suites completed.")
