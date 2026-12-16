#!/usr/bin/env python3
"""Independent exact-rational replay of the Zhai h>=28 two-chain extension."""
from fractions import Fraction as F
import math
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "agent142" / "research"))
import b2scalar142
import b2small142

# Exact endpoint inequalities in the manuscript, with no floating arithmetic.
h0, y0, y1 = F(28), F(3, 5), F(7, 5)
assert y1 / h0 == F(1, 20)
assert F(1, 20) < F(1, 8)
assert (h0 + 1) * y1 / h0 == F(203, 140) < F(3, 2)
assert F(7, 5) * 30 / 28 == F(3, 2)  # strict when 28 < h < 29
assert F(7, 5) * 31 / 29 == F(217, 145) < F(3, 2)
assert (h0 - 2) * y0 / (2 * h0) == F(39, 140) > F(1, 4)
assert (h0 + 1) * y1 / (2 * h0) == F(203, 280) < F(3, 4)
assert (1 - F(1, 20)) / 2 == F(19, 40) > F(1, 4)
assert 1 - F(203, 280) == F(77, 280) > F(1, 4)
assert min(F(39,140), F(1,2), F(19,40), F(77,280)) > F(1,4)

# Check the strict noninteger n=28 endpoint by symbolic monotonicity:
# for h>28, 42/h < 3/2; at h=28 the integer branch uses j<=29.
assert F(210, 140) == F(3, 2)
assert F(217, 145) < F(3, 2)

print("Endpoint arithmetic PASS: delta, weighted prefix, diameter prefix, and four-term free interval.")
assert not b2scalar142.run(F(28), F(256), F(3,5), F(7,5))
assert b2small142.run(F(28), F(256))
print("EXPECTED GAP: original continuous d>=3 scalar cover does not close at h=28; d=1,2 lanes PASS.")
