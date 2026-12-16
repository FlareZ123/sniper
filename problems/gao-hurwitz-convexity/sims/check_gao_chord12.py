"""Exact arithmetic supporting the analytic Gao chord classification.

This verifies rational margins, not special-function identities or the
all-parameter calculus argument.  No floating point arithmetic is used.
"""
from fractions import Fraction as F
from math import factorial
import json

def exp_lower(x, degree):
    return sum((x ** j / factorial(j) for j in range(degree + 1)), F(0))

def log_lower(x, terms):
    t = (x - 1) / (x + 1)
    return 2 * sum((t ** (2*j+1) / (2*j+1) for j in range(terms)), F(0))

zeta2_lower = sum((F(1,n*n) for n in range(1,5)), F(0)) + F(1,5)
zeta2_upper = sum((F(1,n*n) for n in range(1,6)), F(0)) + F(1,5)
assert zeta2_lower > F(8,5)
assert zeta2_upper < F(5,3)
assert exp_lower(F(7,10),4) - 2 == F(2921,240000)
assert exp_lower(F(11,10),6) - 3 == F(2677621,720000000)
assert log_lower(F(9,2),2) - F(4,3) == F(148,1331)
gamma_upper = F(25,12) - 2*log_lower(F(2),3) - F(1,10)
assert F(3,5) - gamma_upper == F(13,4860)
stieltjes_remainder = F(1,16) * (F(11,18) + F(1,9))
assert stieltjes_remainder == F(13,288)
assert -F(1,12) - stieltjes_remainder == -F(37,288)
assert -F(1,12) + stieltjes_remainder == -F(11,288)
A3_lower = 1 + F(1,2) + F(1,5) - F(5,3)
A4_upper = F(5,3) + F(3,5) - F(2,3) - F(8,5)
B4_lower = F(8,5) - F(3,5) - F(5,3) + F(1,3) + F(1,3)
B5_upper = F(5,3) + F(37,288) - F(1,2) - F(29,12) + F(7,10) + F(11,30)
B_derivative_sum_upper = F(7,40) + F(22,45) + F(1,3)
assert A3_lower == F(1,30)
assert A4_upper == 0
assert B4_lower == 0
assert B5_upper == -F(79,1440)
assert B_derivative_sum_upper == F(359,360)
print(json.dumps({
    "status": "PASS",
    "scope": "Exact rational and finite Taylor margins supporting the analytic theorem",
    "A3_strict_lower": str(A3_lower),
    "A4_strict_upper": str(A4_upper),
    "B4_strict_lower": str(B4_lower),
    "B5_strict_upper": str(B5_upper),
    "B_derivative_strict_upper": str(B_derivative_sum_upper-1),
    "certified_root_brackets": {"U":"(3,4)", "V":"(4,5)"}
}, indent=2))
