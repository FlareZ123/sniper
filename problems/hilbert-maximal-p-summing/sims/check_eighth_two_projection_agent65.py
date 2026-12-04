#!/usr/bin/env python3
"""Exact scalar thresholds for Agent65's analytic eighth-moment bound."""
from fractions import Fraction as Q
a = Q(557,500)
F = a**4 + 6*a*a + 12*a + 24/a + 8/a**2 + 54
d = 4*a**3 + 12*a + 12 - 24/a**2 - 16/a**3
lb = F - d*d/48
assert lb > Q(13043,125)
assert Q(105)/Q(13043,125) < Q(125098,125000)**8
print("PASS: K > 104.344; limsup eighth-norm ratio < 1.000784")
