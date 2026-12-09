#!/usr/bin/env python3
"""Compile both Lean cores and record exact output and theorem axiom reports.

Usage: python3 verify.py [path-to-lean]
The default executable is the selectively extracted supplied Lean toolchain.
No package manager, Mathlib, or network access is used.
"""

from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys
import time

root = Path(__file__).resolve().parent
lean = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else (
    root / "runtime/lean-4.36.0-rc2-linux/bin/lean")
build = root / "build"
build.mkdir(exist_ok=True)
version = subprocess.check_output([str(lean), "--version"], text=True).strip()
allowed_axioms = {"propext", "Classical.choice", "Quot.sound"}
records = []

for name in ("GallaiPotential", "GallaiPalette"):
    source = root / (name + ".lean")
    output = build / (name + ".olean")
    command = [str(lean), "-o", str(output), str(source)]
    started = time.monotonic()
    run = subprocess.run(command, cwd=root, text=True, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT)
    seconds = time.monotonic() - started
    (root / (name + ".log")).write_text(run.stdout)
    expected = re.findall(r"^theorem\s+(\w+)", source.read_text(), re.MULTILINE)
    checked = re.findall(r"^'" + name + r"\.(\w+)' (?:depends on axioms:|does not depend on any axioms)",
                         run.stdout, re.MULTILINE)
    axioms = set()
    for group in re.findall(r"depends on axioms: \[(.*?)\]", run.stdout):
        axioms.update(x.strip() for x in group.split(",") if x.strip())
    success = (run.returncode == 0 and set(expected) == set(checked)
               and axioms <= allowed_axioms and "sorryAx" not in run.stdout)
    record = {"module": name, "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "command": ["lean", "-o", "build/" + name + ".olean", name + ".lean"],
              "exit_code": run.returncode, "seconds": seconds,
              "theorems": checked, "axioms": sorted(axioms),
              "result": "PASS" if success else "FAIL"}
    records.append(record)
    print(name, record["result"], "theorems", len(checked), "seconds", round(seconds, 3))
    if not success:
        print(run.stdout)
        raise SystemExit(1)

report = {"version": version, "network_dependencies": [], "mathlib": False,
          "records": records, "total_checked_theorems": sum(len(x["theorems"]) for x in records),
          "result": "PASS"}
(root / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
print("PASS", report["total_checked_theorems"], "kernel-checked theorems")
