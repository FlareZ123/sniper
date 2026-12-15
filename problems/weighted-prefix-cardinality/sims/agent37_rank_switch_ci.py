#!/usr/bin/env python3
"""Run the exact A26 reset/switch and A44 independent-head regression suites."""
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
for name in ("switch_rank26.py", "rank_head_review44.py"):
    path = HERE / name
    print(f"==> {path.name}", flush=True)
    subprocess.run([sys.executable, str(path)], check=True)
print("A26/A44 Python regression suites: PASS")
