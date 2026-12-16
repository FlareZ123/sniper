#!/usr/bin/env python3
"""Exact scalar bounds for adjacent-critical-colour-monotonicity-agent37.md."""
from fractions import Fraction as Q
from math import factorial
X=Q(27,100)
q=Q(3,40)
checks = {
    "subcritical": X**2 < q,
    "beta_tail": 6*X**3/((1-6*X**2)*(1-X)) < Q(3,10),
    "host_mass": q/(1-6*q)**2 < Q(1,4),
    "host_log_derivative": (1+6*q)/(1-6*q) < Q(8,3),
    "group_mass_log": 6*q/((1-q)*(1-6*q)) < Q(9,10),
    "group_log_derivative": 6*q/((1-q)*(1-6*q)**2) < Q(5,3),
    "marked_mass": Q(1,4)*Q(5,2)*(1+(Q(8,3)+Q(5,3))/3) < 2,
    "top_ratio": X+(Q(3,2)-X+Q(3,10))/3 <= Q(39,50),
    "descendant_a": 2*X**4/(1-X**2) < Q(1,80),
    "descendant_E": 2*X**3/(1-X**3) < Q(1,24),
    "gap": Q(11,50)-Q(1,80)-Q(1,24) > Q(4,25),
}
z=Q(9,10)
checks["exp_upper"] = sum(z**k/factorial(k) for k in range(7))+(z**7/factorial(7))/(1-z/8) < Q(5,2)
z=1+X+X**2
checks["radius_upper"] = X*sum(z**k/factorial(k) for k in range(6)) > 1
assert all(checks.values()), checks
print("PASS",len(checks),"exact rational scalar bounds")
