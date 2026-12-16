#!/usr/bin/env python3
"""Run the pinned full P5 pair-graph model on one cycle signature.

This wrapper is intended for replay-pinned-python.yml.  The runner supplies
SNIPER_REPLAY_OUT so the JSON/table artifacts are retained with the run.
A solver timeout is reported as UNKNOWN and fails the case; it is not evidence
for either realizability or impossibility.
"""
import json
import os
from pathlib import Path
import sys

from scan_full110 import run

ALLOWED = {"cycle,6", "cycle,8", "cycle,10"}

def main():
    if len(sys.argv) != 2 or sys.argv[1] not in ALLOWED:
        raise SystemExit("usage: p5_cycle_full_search_agent74.py cycle,6|cycle,8|cycle,10")
    out = Path(os.environ["SNIPER_REPLAY_OUT"])
    out.mkdir(parents=True, exist_ok=True)
    result = run(sys.argv[1], out, 300, "full", 0, False)
    print("AGENT74_CYCLE_RESULT " + json.dumps(result, sort_keys=True), flush=True)
    if result.get("status") not in {"PASS", "SAT_CHECKED"}:
        raise SystemExit(1)

if __name__ == "__main__":
    main()
