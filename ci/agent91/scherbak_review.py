#!/usr/bin/env python3
"""Replay the exact pinned Agent33 Scherbak companion tests independently."""
from pathlib import Path
import subprocess
import tempfile
import os

REV = "845b1fdbe22055f09ac93347a130fd3400e13699"
SOURCES = {
    "verify_root_frequency_agent33.py": (
        "problems/scherbak-truncated-binomial-degeneracy/sims/verify_root_frequency_agent33.py",
        "e25cbb6f19a116a4f8473d63f8c211c09a54d0d5",
    ),
    "check_root_height_density_agent33.py": (
        "problems/scherbak-truncated-binomial-degeneracy/sims/check_root_height_density_agent33.py",
        "136e24888068029b17ce264550d32cfa10dc286d",
    ),
    "RootFrequency33.lean": (
        "problems/scherbak-truncated-binomial-degeneracy/sims/RootFrequency33.lean",
        "160e1cc8d322f23a77f7b1323ad73dcf201cf1e5",
    ),
}

def run(args, cwd=None, env=None):
    print("+", " ".join(map(str, args)), flush=True)
    subprocess.run(args, cwd=cwd, env=env, check=True)

def main():
    with tempfile.TemporaryDirectory(prefix="scherbak-agent91-") as td:
        work = Path(td)
        for name, (path, expected_blob) in SOURCES.items():
            raw = subprocess.check_output(["git", "show", f"{REV}:{path}"])
            actual = subprocess.check_output(["git", "hash-object", "--stdin"], input=raw).decode().strip()
            if actual != expected_blob:
                raise SystemExit(f"source pin mismatch for {path}: {actual} != {expected_blob}")
            (work / name).write_bytes(raw)
            print(f"PIN PASS {path} {actual}", flush=True)
        run(["python3", "verify_root_frequency_agent33.py"], cwd=work)
        run(["python3", "check_root_height_density_agent33.py"], cwd=work)
        env = os.environ.copy()
        env["LEAN_PATH"] = str(work)
        run(["lean", "--version"])
        log = subprocess.check_output(
            ["lean", "--trust=0", "--error=hasSorry", "-DwarningAsError=true",
             "-o", str(work / "RootFrequency33.olean"), str(work / "RootFrequency33.lean")],
            text=True, env=env,
        )
        print(log, flush=True)
        if log.count("depends on axioms:") != 10 or "sorryAx" in log or "Lean.ofReduceBool" in log:
            raise SystemExit("strict Lean declaration/axiom audit failed")
        run(["leanchecker", "RootFrequency33"], cwd=work, env=env)
        print("PASS: exact source pins, both Python suites, ten strict Lean declarations, independent kernel replay")

if __name__ == "__main__":
    main()
