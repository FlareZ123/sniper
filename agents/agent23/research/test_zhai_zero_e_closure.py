#!/usr/bin/env python3
"""Regression for retaining and processing the e=0 closure face."""
from fractions import Fraction as F
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "agent142" / "research"))
from feedback142_v9 import geom, lattice_box

box = (F(1), F(2), F(0), F(1, 2), F(0), F(0))
assert lattice_box(*box) == box, "the zero-e closure box must not be discarded"

G = geom(((F(1), F(2)), (F(0), F(1, 2)), (F(0), F(0))), 3)
assert G is not None, "geom must retain the e=0 limit face"
assert len(G) == 10, "geom must continue through all moment calculations"
assert G[0] == F(1) and G[1] == F(2)
assert G[2] == F(0) and G[3] == F(1, 2)
assert G[4] == F(0) and G[5] == F(0)
assert len(G[6]) == 4 and len(G[7]) == 4
assert G[6][1] == 1 and G[6][2] >= F(1, 2) and G[6][3] >= F(1, 3)
print("PASS zero-e closure-face retention and geometry")
