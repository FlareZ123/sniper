#!/usr/bin/env python3
"""Check the nested-family core without modifying the earlier proof records."""

from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import sys
import time

root = Path(__file__).resolve().parent
lean = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else (
    root / "runtime/lean-4.36.0-rc2-linux/bin/lean")
build = root / "build"
build.mkdir(exist_ok=True)
env = dict(os.environ)
env["LEAN_PATH"] = str(build) + (os.pathsep + env["LEAN_PATH"] if env.get("LEAN_PATH") else "")
records = []

for name in ("GallaiPalette", "GallaiNestedCore"):
    source = root / (name + ".lean")
    started = time.monotonic()
    run = subprocess.run([str(lean), "-o", str(build / (name + ".olean")), str(source)],
                         cwd=root, env=env, text=True, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT)
    seconds = time.monotonic() - started
    log_name = "GallaiNestedCore-dependency.log" if name == "GallaiPalette" else name + ".log"
    (root / log_name).write_text(run.stdout)
    expected = re.findall(r"^theorem\s+(\w+)", source.read_text(), re.MULTILINE)
    checked = re.findall(r"^'" + name + r"\.(\w+)' (?:depends on axioms:|does not depend on any axioms)",
                         run.stdout, re.MULTILINE)
    axioms = set()
    for group in re.findall(r"depends on axioms: \[(.*?)\]", run.stdout):
        axioms.update(x.strip() for x in group.split(",") if x.strip())
    success = (run.returncode == 0 and set(expected) == set(checked)
               and axioms <= {"propext", "Classical.choice", "Quot.sound"}
               and "sorryAx" not in run.stdout)
    records.append({"module": name, "role": "dependency" if name == "GallaiPalette" else "new core",
                    "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
                    "exit_code": run.returncode, "seconds": seconds, "theorems": checked,
                    "axioms": sorted(axioms), "result": "PASS" if success else "FAIL"})
    print(name, records[-1]["result"], "theorems", len(checked), "seconds", round(seconds, 3))
    if not success:
        print(run.stdout)
        raise SystemExit(1)

report = {"version": subprocess.check_output([str(lean), "--version"], text=True).strip(),
          "command": "python3 verify_nested.py [path-to-lean]",
          "network_dependencies": [], "mathlib": False, "records": records,
          "new_checked_theorems": len(records[-1]["theorems"]), "result": "PASS"}
(root / "nested-verification.json").write_text(json.dumps(report, indent=2) + "\n")
print("PASS", report["new_checked_theorems"], "new kernel-checked theorems")
