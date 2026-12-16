#!/usr/bin/env python3
"""Exact rational replay of Agent 71's retuned rare-column separator bounds."""
from fractions import Fraction as Q

c = Q(9, 10)
alpha = Q(22, 25)
C = Q(52)
beta0 = Q(227, 2600)
eps = Q(1, 10_000_000)
eta = Q(1, 100_000)
d0 = Q(1, 2500)
H = 1 + c / (C * alpha)


def beta(d):
    return beta0 + H * d


def h0(d):
    return 8 + c*c + C * (6*d - 2*beta(d))


def h1(d):
    return -8 - 2*d*(c + C*alpha) + 2*C*alpha*beta(d)


def h9(d):
    return -16*c + 6*d*c*c + C * (
        8*(alpha-1)**2 + d*d + 15*beta(d)**2 - 12*d*beta(d)
    )


def b(d):
    return d*C + c*c - 2*C*beta(d) + 3*eps*(1+d)


assert 0 < c < 1 and 0 < alpha < 1 and 0 < C < 60
assert 1 < H < Q(11, 10) and 0 < beta0 < beta(d0) < Q(14, 100)
assert C*(6-2*H) > 0
assert 2*C*alpha*H == 2*(c+C*alpha)
assert 6*c*c + C*beta0*(30*H-12) > 0
assert C*(1+15*H*H-12*H) > 0
assert C*(1-2*H) + 3*eps < 0

assert h0(d0) + 324*eps < -Q(187, 1000)
assert h1(d0) + 20*eta + 156*eps < -Q(9, 1000)
assert h9(d0) + 8*(52*eta*eta + Q(267, 25)*eta) + 156*eps < -Q(24, 10)

assert b(0) < 0 and b(d0) > -Q(83, 10)

coeff_norm = Q(97) + C * (
    1 + 64 + Q(14, 100)**2 + 16 + 2*Q(14, 100) + 16*Q(14, 100)
) + 1000*eps
assert coeff_norm < 4500
assert 2*(3*4500)*(eps/100000) < eps/2
assert Q(10**50) * (eps/700000)**3 > 4501

rare_schur = 16*d0*Q(83, 10)**2 / Q(24, 10)
main_schur = 8*(5*Q(3, 10000))**2 / Q(9, 1000)
assert rare_schur + main_schur < Q(187, 1000)
assert rare_schur < Q(187, 1000)

print("PASS: exact rational monotonicity, diagonal, bias, Schur, and positivity bounds")
print(f"rare Schur budget at d=1/2500, |h9|=1: {float(rare_schur):.12f}")
print(f"main Schur budget for |hi|<=3e-4: {float(main_schur):.12f}")
print(f"remaining central margin: {float(Q(187,1000)-rare_schur-main_schur):.12f}")
