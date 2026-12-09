"""Exact critical step-two probability bracket at lambda = ln(2).

Scan J=6 adjacent pairs, A=128 equiprobable occupied/empty patterns.
No external packages; exact integer arithmetic throughout.
"""
from fractions import Fraction
from decimal import Decimal, getcontext

J, A = 6, 128
dp = {(1 << J) - 1: 1}
for k in range(A):
    good = bad = 0
    for j in range(1, J + 1):
        a, b = (k >> j) & 1, (k >> (j - 1)) & 1
        if a == 0 and b == 1:
            good |= 1 << (j - 1)
        if a == 1 and b == 0:
            bad |= 1 << (j - 1)
    nxt = {}
    for mask, count in dp.items():
        nxt[mask] = nxt.get(mask, 0) + count
        if not (mask & bad):
            m = mask & ~good
            nxt[m] = nxt.get(m, 0) + count
    dp = nxt
p = Fraction(dp[0], 2**A)
u = Fraction(sum(dp.values()), 2**A)
lower = p - Fraction(2, 2**64)
assert p == Fraction(601034929054762475808439601861885671,
                     1329227995784915872903807060280344576)
assert u == Fraction(38466235459504798464251687332287719009,
                     85070591730234615865843651857942052864)
assert lower > Fraction("0.45216842480047849264")
assert u < Fraction("0.45216842480047849290")
assert u - lower < Fraction("0.000000000000000000256")
getcontext().prec = 60
for name, x in [("resolved", p), ("lower", lower), ("upper", u),
                ("width", u - lower)]:
    print(name, x, Decimal(x.numerator)/Decimal(x.denominator))
print("PASS: exact occupancy bracket")
