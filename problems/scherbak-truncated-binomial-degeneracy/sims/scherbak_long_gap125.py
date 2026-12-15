#!/usr/bin/env python3
"""Exact scalar witnesses in rank-three-a2-long-gap-agent125.md."""
from fractions import Fraction as F
from math import prod

b = 64
v = lambda j: F((b+3)*(b-j), (b+1)*(b+j+1))
w = {j: (j-2)*prod(v(i) for i in range(2,j)) for j in range(3,9)}
for j, lower in [(3,F(19,20)),(5,F(47,20)),(7,F(14,5))]:
    assert min(w[j],w[j+1]) > lower
    print(f"paired losses {j},{j+1}: {w[j]}, {w[j+1]} > {lower}")
assert sum([F(19,20),F(47,20),F(14,5)])/2 == F(61,20) > 3
assert 16*64**2-882*65 == 8206
assert (F(2,3)-F(2,7))*F(7,8) == F(1,3)
assert (F(2,3)-F(1,4))*F(4,5) == F(1,3)
assert F(7,5)**2 < 2
assert F(1,65)+(2+F(1,65))*F(5,56) == F(711,3640) < F(2,9)
assert F(1,65)+F(3,16) == F(211,1040) < F(2,9)
assert F(34,195) < F(2,9)
assert F(5,4)-F(4,9)+F(49,100) == F(583,450)
assert F(49,100)-F(5,18) == F(191,900)
assert F(583,450)**2-8*F(191,900) == F(-3911,202500)
print("PASS: exact rational loss-pair witnesses and all scalar margins")
