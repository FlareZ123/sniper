#!/usr/bin/env python3
"""Pinned-CI parameter wrapper for the exploratory gap-branch SAT synthesizer.

Arguments:
  s R BND seed slope TBD IBND solver_seconds

The replay controller supplies SNIPER_REPLAY_OUT. All solver artefacts are
written there, never into the pristine research checkout. CaDiCaL is supplied
by the checksum-pinned Lean 4.36.0-rc2 toolchain in replay-pinned-python.yml.
"""
import os
from pathlib import Path
import runpy
import sys

if len(sys.argv) != 9:
    raise SystemExit("usage: gap_synth_dispatch103.py s R BND seed slope TBD IBND solver_seconds")

s, radius, bound, seed, slope, tail_bound, interface_bound, seconds = sys.argv[1:]
out = os.environ.get("SNIPER_REPLAY_OUT")
if not out:
    raise SystemExit("SNIPER_REPLAY_OUT is required")

os.environ.update({
    "SLOPE": slope,
    "TBD": tail_bound,
    "IBND": interface_bound,
    "TIME_LIMIT": seconds,
    "GAP_WORKDIR": out,
})
script = Path(__file__).with_name("gap_synth103.py")
sys.argv = [str(script), s, radius, bound, seed]
runpy.run_path(str(script), run_name="__main__")
