#!/usr/bin/env python3
"""Reuse exact Agent33 finite prefix certificate at stricter nonsaturated thresholds."""
from fractions import Fraction as Q
import sys
import verify_finite_no2_agent33 as V
k=int(sys.argv[1]);assert k in (6,7)
original=V.J
X=3*2**(k-3)
t=original(k)-Q(1,X*(X+1))
assert t>original(k-1) and t>Q(7,6)
# Saturated minima >=4 have smaller threshold; geometric bound on S_4,infty.
upper=Q(3,4)+sum(Q(1,4*2**j+1) for j in range(8))+Q(1,4*2**7)
assert upper<t
V.J=lambda n:t if n==k else original(n)
sys.exit(0 if V.verify(k) else 1)
