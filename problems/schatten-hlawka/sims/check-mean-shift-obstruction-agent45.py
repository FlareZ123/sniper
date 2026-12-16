#!/usr/bin/env python3
"""Exact arithmetic for the pair-completion obstruction; no floating point."""
from fractions import Fraction as F

# Q(theta)=(5/6)[64 theta^2+2(theta+25/36)^2].
A=F(5,6)*66
B=F(5,6)*4*F(25,36)
C=F(5,6)*2*F(25,36)**2
theta_min=-B/(2*A)
minimum=C-B*B/(4*A)
gap=F(2,3)-F(2,3)*2*F(1,2)**6
assert A==55
assert theta_min==-F(25,1188)
assert minimum==F(6250,8019)
assert gap==F(31,48)
assert minimum-gap==F(17137,128304)>0
assert C-gap==F(307,1944)>0
# Exact coefficient comparison with A*(theta-theta_min)^2+minimum.
assert -2*A*theta_min==B
assert A*theta_min**2+minimum==C
print("PASS: direct and quadratically corrected pair completions cannot leave a nonnegative scalar remainder")

