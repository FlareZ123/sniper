#!/usr/bin/env python3
"""Exploratory exact-rational scalar replay at h>=16; geometry is reviewed separately."""
from fractions import Fraction as F
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "agent142" / "research"))
import b2scalar142
import b2small142

# The scalar covers are independent of the two-chain geometry.  This run
# determines whether the exact d>=3 and d=1,2 certificates extend to tau<=1/16.
assert b2scalar142.run(F(16), F(256), F(3,5), F(7,5))
assert b2small142.run(F(16), F(256))
print("Exploratory exact-rational scalar and small-lane covers pass for h=16..256.")
