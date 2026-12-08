"""Exact rational scalar checks, independent of the Lean integer encoding."""
from fractions import Fraction as F

p = F(3, 20)
t = 1-p
q = 1-t**5
for d in range(7):
    B = p**d+(1-t**d-p**d)*q*q if d else F(0)
    A = max(F(0), (t**(1+3*(d-1))-F(1,3))/3) if d else F(0)
    assert B+d*A <= F(97,300), (d,B,d*A)
    if d >= 3:
        assert B <= F(1,5), (d,B)
    print(d, B, A, B+d*A)
assert t**7 < F(1,3)
print("All exact rational inequalities PASS.")
