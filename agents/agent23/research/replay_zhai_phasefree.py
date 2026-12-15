#!/usr/bin/env python3
"""Reproduce Agent142's exact-rational inactive-phase h=4..16 certificates.

This wrapper deliberately reruns the pinned source scripts rather than trusting
reported PASS summaries. Every mathematical decision in those scripts uses
fractions.Fraction; this wrapper only checks process success and PASS markers.
"""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
RESEARCH = ROOT / "agents" / "agent142" / "research"
RUNS = [
    [sys.executable, str(RESEARCH / "zhai_phasefree142.py"),
     "--low", "4", "--H", "8", "--depth", "2"],
    [sys.executable, str(RESEARCH / "zhai_phasefree142.py"),
     "--low", "8", "--H", "16", "--depth", "2"],
    [sys.executable, str(RESEARCH / "check_phasefree142.py"),
     "--cases", "300"],
]

for command in RUNS:
    print("+", " ".join(command), flush=True)
    result = subprocess.run(command, cwd=ROOT, text=True,
                            stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT)
    print(result.stdout, end="", flush=True)
    if result.returncode:
        raise SystemExit(result.returncode)
    if "PASS" not in result.stdout:
        raise SystemExit("missing PASS marker from exact-rational replay")
print("ALL EXACT-RATIONAL ZHAI REPLAYS PASSED")
