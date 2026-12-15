#!/usr/bin/env python3
"""Replay pinned Scherbak evidence plus an independent algebraic formalization."""
from pathlib import Path
import subprocess
import tempfile
import os
import re

REV = "845b1fdbe22055f09ac93347a130fd3400e13699"
SOURCES = {
    "root-frequency-agent33.md": (
        "problems/scherbak-truncated-binomial-degeneracy/im-results/root-frequency-agent33.md",
        "a812f815b0fb6f7bf82855bf0eb68cca599b056a",
    ),
    "root-height-density-agent33.md": (
        "problems/scherbak-truncated-binomial-degeneracy/im-results/root-height-density-agent33.md",
        "5123730c8a0b6e736aa61354b07f1618dc32673e",
    ),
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

def compile_lean(work, name, expected_axioms, env):
    source = work / f"{name}.lean"
    log = subprocess.check_output(
        ["lean", "--trust=0", "--error=hasSorry", "-DwarningAsError=true",
         "-o", str(work / f"{name}.olean"), str(source)],
        text=True, env=env,
    )
    print(log, flush=True)
    declarations = re.findall(r"depends on axioms: \[(.*?)\]", log)
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    used = {axiom.strip() for declaration in declarations for axiom in declaration.split(",")}
    if len(declarations) + log.count("does not depend on any axioms") != expected_axioms or not used <= allowed or "sorryAx" in log or "Lean.ofReduceBool" in log:
        raise SystemExit(f"strict Lean declaration/axiom audit failed for {name}: {used}")
    run(["leanchecker", name], cwd=work, env=env)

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
        local_lean = Path(__file__).with_name("RootFrequency91.lean")
        (work / local_lean.name).write_bytes(local_lean.read_bytes())
        local_crt = Path(__file__).with_name("independent_crt_crosscheck.py")
        (work / local_crt.name).write_bytes(local_crt.read_bytes())
        run(["python3", "independent_crt_crosscheck.py"], cwd=work)
        run(["python3", "verify_root_frequency_agent33.py"], cwd=work)
        run(["python3", "check_root_height_density_agent33.py"], cwd=work)
        env = os.environ.copy()
        env["LEAN_PATH"] = str(work)
        run(["lean", "--version"])
        compile_lean(work, "RootFrequency33", 10, env)
        compile_lean(work, "RootFrequency91", 5, env)
        print("PASS: exact source pins, independent hole/CRT check, both author Python suites, seventeen strict Lean declarations, two independent kernel replays")

if __name__ == "__main__":
    main()
