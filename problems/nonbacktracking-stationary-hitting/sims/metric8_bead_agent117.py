#!/usr/bin/env python3
"""Exact Fraction replay of Agent 117's D=8 canonical-bead reserve."""
from fractions import Fraction as F

D = 8
lam = F(7, 6)
delta = F(1, 6)
w0 = F(2, 9)
A0 = F(23, 18)
a = F(1, 4)
alpha = F(3, 8)


def A(k):
    m0 = D + 1 - k
    return (
        F(m0 * (m0 - 1), D * k * (D + 1)) / (1 + D * lam)
        + F(m0, m0 + 1) / (1 + (k - 1) * lam)
        + F(k * (k - 2), D * (m0 + 1) * (D + 2)) / (1 + (D + 1) * lam)
    )


c = (F(2, 3) - F(1, D) + A(D - 2)) / (D + 2)
assert c == F(1156379, 17539800)
M01 = A(2) - 9 * c
M02 = max(A(4) - 9 * c, 2 * (A(2) - 9 * c))
M03 = max(A(6) - 9 * c, 3 * (A(2) - 9 * c))
assert M01 == F(-6129403, 38002900)
assert M02 == F(-6129403, 19001450)
assert M03 == F(-4172173, 8769900)

M1 = F(-4172173, 26309700)
M2 = F(-4172173, 13154850)
M3 = M03
assert M1 >= M01 and M2 >= M02 and M3 == M03
assert M1 + M1 == M2 and M1 + M2 == M3
assert M1 >= -F(7, 30) and M1 <= c

h2 = F(1, 8) + c - M3
h4 = F(1, 8) + c - M2
h6 = F(1, 8) + c - M1
h8 = F(1, 8) + c
root2, root4, root6 = h2 - M1, h4 - M2, h6 - M3
root_max = F(21711973, 26309700)
assert h2 == F(2, 3)
assert (h4, h6, h8) == (
    F(13367627, 26309700), F(4597727, 13154850), F(1674427, 8769900)
)
assert root2 == root4 == root6 == root_max


def bead_R(w):
    n = 9
    k = (2 - n * w) / (2 * n * (n - 2))
    sum_w2 = F((n - 2) * (n - 3), 2) * w0**2 + 2 * (n - 2) * (w0 + k) ** 2 + w**2
    grad = 2 * (n - 2) * k**2 + F(4, n) * (F(n - 1, n) + 2 * k)
    r_uv = F(2, n - 2) * (1 - w)
    return 3 * n * h8 - (3 - A0) - F(3, 2) * (sum_w2 + grad) + (1 - w) * (w0 + r_uv / 2 - F(3, 2) * w)


r0 = bead_R(F(0))
b2 = 2 * (bead_R(F(1)) + r0 - 2 * bead_R(F(1, 2)))
b1 = bead_R(F(1)) - r0 - b2
assert r0 == F(11388337, 26309700)
assert b1 == -F(145, 126)
assert b2 == -F(1, 14)
bead_credit = r0 - alpha
assert bead_credit == F(3044399, 52619400) > 0

R0 = F(2, 7)
Tmin = 2 * (1 + a)
kappa = R0 * (-b1 - b2 * R0 / Tmin)
terminal_loss_coeff = F(135, 791)
bulk_loss = F(7, 558)
k_new = kappa - terminal_loss_coeff
b_new = bead_credit + bulk_loss
assert kappa == F(5111, 15435)
assert k_new == F(279868, 1744155)
assert b_new == F(411611, 5846600)
assert k_new / (1 + a) - 3 * b_new == -F(33788766083, 407895064920)
e4 = F(7, 90)
assert (k_new - e4 * a) / Tmin - b_new == -F(1902877513, 135965021640)


def class_W(L):
    T = L + 2 * R0
    return 1 - A0 * L / T + L / T**2 - (T - R0) * R0 / T


def F_reserve(L):
    w = R0 / (L + 2 * R0)
    return 3 - A0 + 2 * bead_R(w) - class_W(L)


def F_closed(L):
    return F(5764191373, 2302098750) + (L - 3) * (19831 * L + 6532) / (625 * (7 * L + 4) ** 2)


for L in range(3, 101):
    assert F_reserve(F(L)) == F_closed(F(L))
F3 = F_reserve(F(3))
margin = F3 - 3 * root_max
assert F3 == F(5764191373, 2302098750)
assert margin == F(129596921, 4604197500) > 0

sigma = F(68, 225)
base = 3 - A0 + alpha + sigma
base_gap = base - 3 * root_max
assert base == F(4319, 1800)
assert base_gap == -F(4014511, 52619400) < 0

print("D=8 canonical-bead exact checks: PASS")
print("rootMax =", root_max)
print("beadR(w) =", r0, "+", b1, "w +", b2, "w^2")
print("k_new, b_new =", k_new, b_new)
print("two-bead margin at L=3 =", margin)
print("global base gap (negative) =", base_gap)
