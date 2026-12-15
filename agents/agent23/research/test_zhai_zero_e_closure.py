#!/usr/bin/env python3
"""Regression for retaining the e=0 closure face in the Zhai geometry box."""
from fractions import Fraction as F
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "agent142" / "research"))
from feedback142_v9 import geom, lattice_box

box = (F(1), F(2), F(0), F(1, 2), F(0), F(0))
assert lattice_box(*box) == box, "the zero-e closure box must not be discarded"

G = geom(((F(1), F(2)), (F(0), F(1, 2)), (F(0), F(0))), 3)
assert G is not None, "geom must retain the e=0 limit face"
assert G[0] == F(1) and G[1] == F(2)
assert G[2] == F(0) and G[3] == F(1, 2)
assert G[4] == F(0) and G[5] == F(0)
print("PASS zero-e closure-face retention")
