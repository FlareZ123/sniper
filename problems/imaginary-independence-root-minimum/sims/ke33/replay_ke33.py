#!/usr/bin/env python3
"""Reproduce the pinned KE-extrema Lean, C++, and gzip certificate checks.

The original certificate checkers accept uncompressed JSON. This wrapper
reads the tracked .json.gz files without changing the research sources.
"""
import gzip
from pathlib import Path
import subprocess
import sys
import tempfile

from sat_verify33 import verify
from sat_gap_verify33 import verify_gap

PROBLEM = Path(__file__).resolve().parents[2]


def run(command):
    subprocess.run(command, check=True)


def main():
    if len(sys.argv) < 2:
        raise SystemExit("usage: replay_ke33.py compact|gap <certificate.gz> | lean | connected")
    mode = sys.argv[1]
    if mode in {"compact", "gap"}:
        if len(sys.argv) != 3:
            raise SystemExit(f"usage: replay_ke33.py {mode} <certificate.gz>")
        source = Path(sys.argv[2])
        with gzip.open(source, "rb") as stream:
            payload = stream.read()
        with tempfile.TemporaryDirectory(prefix="ke33-certificate-") as directory:
            target = Path(directory) / "certificate.json"
            target.write_bytes(payload)
            (verify if mode == "compact" else verify_gap)(target)
    elif mode == "lean":
        if len(sys.argv) != 2:
            raise SystemExit("usage: replay_ke33.py lean")
        run(["lean", "--error=hasSorry", "-DwarningAsError=true",
             str(PROBLEM / "formal" / "KEExtrema33.lean")])
    elif mode == "connected":
        if len(sys.argv) != 2:
            raise SystemExit("usage: replay_ke33.py connected")
        with tempfile.TemporaryDirectory(prefix="ke33-connected-") as directory:
            executable = Path(directory) / "ke_connected33"
            run(["g++", "-O3", "-std=c++17",
                 str(PROBLEM / "sims" / "ke33" / "ke_connected33.cpp"),
                 "-o", str(executable)])
            run([str(executable)])
    else:
        raise SystemExit(f"unknown replay mode: {mode}")


if __name__ == "__main__":
    main()
