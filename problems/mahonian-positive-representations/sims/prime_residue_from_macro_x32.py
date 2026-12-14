#!/usr/bin/env python3
"""Convert one exact 32-coordinate macro-shell survivor to the 34 pivot basis."""
import sys
import sympy as sp
from mak_macro_bound_agent7 import build

values = [int(token) for token in sys.stdin.read().split()]
if len(values) != 32:
    raise SystemExit(f"expected exactly 32 integer macro coordinates, got {len(values)}")
N, *_ = build()
if N.shape != (34, 32):
    raise SystemExit(f"unexpected coordinate map shape {N.shape}")
coords = N * sp.Matrix(values)
if not all(value.q == 1 for value in coords):
    raise SystemExit("candidate did not map to integral 34-pivot coordinates")
print(" ".join(str(int(value)) for value in coords))
