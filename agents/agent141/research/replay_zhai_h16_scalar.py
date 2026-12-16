#!/usr/bin/env python3
"""Exploratory exact-rational scalar replay at h>=16; not a theorem certificate."""
from fractions import Fraction as F
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "agent142" / "research"))
import b2scalar142
import b2small142

# These runs test only the existing scalar inequalities, not the h16 geometry.
# At present both return False because their exact interval subdivision reaches
# its configured depth cap; this is not a counterexample to the original bound.
assert not b2scalar142.run(F(16), F(256), F(3,5), F(7,5))
assert not b2small142.run(F(16), F(256))
print("h16 scalar cover remains unresolved; no counterexample is asserted.")
