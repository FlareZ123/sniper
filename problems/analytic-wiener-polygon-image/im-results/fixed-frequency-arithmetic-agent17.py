"""Exact arithmetic supporting fixed-frequency-disk-agent17.md (not the analytic proof)."""
from fractions import Fraction as Q
q, lam, d = Q(99,100), Q(1,100), Q(49,100)
B = 257
assert B % 4 == 1 and B > 16**2
assert q + lam == 1 and d == q-Q(1,2)
assert Q(99,70)**2 > 2
assert q*16-1 == Q(371,25)
bound = Q(22,7)*(Q(25,371)+Q(99,1120))
assert bound == Q(14531,29680) < d
E = lam*Q(22,7)*Q(99,70)*Q(25,371)
assert E == Q(1089,363580) < Q(1,200)
assert d/q <= 1-d and Q(1,2)/q == 1-d/q
assert d/q-d == lam*d/q
assert d < q/2 and q/2-E > d
print("PASS: fixed-frequency square modulus, safe margin and corner bounds")
