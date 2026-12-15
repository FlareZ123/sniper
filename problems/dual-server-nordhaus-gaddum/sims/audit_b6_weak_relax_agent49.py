#!/usr/bin/env python3
"""Diagnostic: test whether the A81 certificate still works without its weak-partner cap."""
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "order26-six-agent81"
with tempfile.TemporaryDirectory() as td:
    target = Path(td) / "order26-six-agent81"
    shutil.copytree(SOURCE, target)
    verifier = target / "verify.py"
    source = verifier.read_text()
    pattern = r"int\(weak\)\s*-\s*2\s*\*\s*int\(canW\)"
    patched, count = re.subn(pattern, "0", source)
    if count != 1:
        print(f"DIAGNOSTIC SKIPPED: expected one weak-cap expression, found {count}")
        sys.exit(0)
    verifier.write_text(patched)
    for script in ("verify.py", "verify_completion.py"):
        result = subprocess.run(
            [sys.executable, script], cwd=target, text=True,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT
        )
        print(f"--- {script}: {'PASS' if result.returncode == 0 else 'FAIL'} ---")
        print(result.stdout[-5000:])
        if result.returncode != 0:
            print("Removing the weak-partner cap invalidates at least one certificate.")
            break
    else:
        print("PASS: both A81 certificate suites replay without the weak-partner cap.")
