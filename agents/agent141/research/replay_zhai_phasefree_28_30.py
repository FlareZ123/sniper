#!/usr/bin/env python3
"""Exact-lattice phase-free replay over the h=28..30 transition band."""
from fractions import Fraction as F
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "agent141" / "research"))
sys.path.insert(0, str(ROOT / "agent142" / "research"))
import phasefree142_d3

assert phasefree142_v9.run(25, F(30), F(28), 2, 200000)
print("Exact-lattice phase-free certificate PASS for h=28..30.")
