#!/usr/bin/env python3
"""Replay the exact-rational h=30..256 critical two-chain scalar covers."""
from pathlib import Path
import sys
from fractions import Fraction as F

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "agents" / "agent142" / "research"))

from b2scalar142 import run as run_large_displacement
from b2small142 import run as run_small_displacement

assert run_large_displacement(F(30), F(256), F(3, 5), F(7, 5))
assert run_small_displacement(F(30), F(256))
print("ALL h=30..256 EXACT-RATIONAL TWO-CHAIN LANES PASSED")

from phasefree142_v9 import joint_segments, integral

# Regression for the affine segment path: all segments must have arity four,
# and the integral must use the module's Fraction constructor, not the list.
segments = joint_segments(F(1), F(1), (F(0), F(2)), F(64), F(64), 1)
assert segments == [(F(1, 2), F(-1, 128), F(0), F(1))]
assert integral(segments, F(0), F(1)) == F(127, 256)
print("PHASE-FREE AFFINE SEGMENT REGRESSION PASSED")
