#!/usr/bin/env python3
"""Exact scalar gate for all-rank cographic two-coordinate entropy theorem."""
from fractions import Fraction as Q
gam=Q(45,64); eta=Q(5,16)
# For every d>=1, q(d):=d^2 eta^2 gam^(d-2) < 1.
for d in range(1,7):
    q=d*d*eta*eta*gam**(d-2)
    assert 0<q<1,(d,q)
# For d>=5, the two-step ratio obeys
# q(d+2)/q(d)=((d+2)/d)^2 gam^2 <=(7/5)^2 gam^2=(63/64)^2<1.
assert Q(7,5)*gam==Q(63,64)
print("PASS: cographic parent-choice inequality for ALL integer degrees")
