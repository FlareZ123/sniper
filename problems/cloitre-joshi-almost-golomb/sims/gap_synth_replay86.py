#!/usr/bin/env python3
"""Run the gap-103 SAT synthesizer with pinned parameters and isolated artifacts.

Arguments: s R BND seed slope TBD IBND solver_seconds [binary]
The replay-pinned-python workflow sets SNIPER_REPLAY_OUT and verifies exact
source/dependency blobs. Search failures or timeouts are not nonexistence proofs.
"""
import os
from pathlib import Path
import subprocess
import sys

if len(sys.argv) not in (9, 10):
    raise SystemExit(__doc__)
s, radius, bound, seed = map(int, sys.argv[1:5])
slope = sys.argv[5]
tbd, ibnd, seconds = map(int, sys.argv[6:9])
binary = len(sys.argv) == 10 and sys.argv[9] == "binary"
if len(sys.argv) == 10 and not binary:
    raise SystemExit("optional final argument must be 'binary'")
if min(s, radius, seconds) < 1 or min(bound, seed, tbd, ibnd) < 0 or seconds > 900:
    raise SystemExit("invalid nonnegative bounds or solver timeout")
if "/" not in slope:
    raise SystemExit("slope must be p/q")

out = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
work = out / f"gap-{s}-R{radius}-B{bound}-seed{seed}-slope{slope.replace('/', '_')}-T{tbd}-I{ibnd}"
work.mkdir(parents=True, exist_ok=False)
env = dict(os.environ)
env.update(SLOPE=slope, TBD=str(tbd), IBND=str(ibnd), TIME_LIMIT=str(seconds), GAP_WORKDIR=str(work))
source = Path(__file__).with_name("gap_synth103.py").resolve()
cmd = [sys.executable, "-E", "-s", "-B", "-u", str(source), str(s), str(radius), str(bound), str(seed)]
if binary:
    cmd.append("binary")
print("REPLAY", " ".join(cmd), "workdir", work, flush=True)
raise SystemExit(subprocess.run(cmd, cwd=source.parent, env=env, check=False).returncode)
