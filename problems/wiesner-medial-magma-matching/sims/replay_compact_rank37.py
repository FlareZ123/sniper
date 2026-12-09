#!/usr/bin/env python3
"""Replay only the two final seven-image high-slack exclusions."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

HASHES = {
    432: "7a9aa43d72e224250c7229737a7cde625c4637014d193d9d7c57cfbd36e44f8f",
    440: "9781c06ae671de40a2c392fe08ee137ef88f08508fb3a82115bb868bb67556f1",
}
def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--index", type=int, choices=HASHES)
    p.add_argument("--seconds", type=int, default=1200)
    p.add_argument("--cadical", default="cadical")
    p.add_argument("--lean", default="lean")
    a = p.parse_args()
    here = Path(__file__).resolve().parent
    for idx in ([a.index] if a.index is not None else HASHES):
        with tempfile.TemporaryDirectory(prefix=f"medial37-{idx}-") as d:
            cnf, lrat = Path(d)/"input.cnf", Path(d)/"proof.lrat"
            subprocess.run([sys.executable, str(here/"compact_rank37.py"), str(idx), str(cnf), "--mode", "profile"], check=True)
            actual = hashlib.sha256(cnf.read_bytes()).hexdigest()
            if actual != HASHES[idx]:
                raise RuntimeError(f"CNF hash mismatch: {idx}: {actual}")
            rc = subprocess.run([a.cadical, "--lrat", "--no-binary", "-t", str(a.seconds), str(cnf), str(lrat)]).returncode
            if rc != 20:
                raise RuntimeError(f"mask {idx} not certified UNSAT: exit {rc}")
            subprocess.run([a.lean, "--run", str(here/"CheckRankLRAT37.lean"), str(cnf), str(lrat)], check=True)
            print(f"PASS mask {idx}: exact CNF {actual}", flush=True)

if __name__ == "__main__":
    main()
