#!/usr/bin/env python3
"""Exact Fraction reproduction for the d=30, B0=28 cap certificate."""
from fractions import Fraction as Q

D = 30
B0 = 28
W0 = Q(2, 31)
ELL = Q(29, 28)


def cap_A(k):
    m = 31 - k
    return (
        Q(m * (m - 1), 30 * k * 31 * (1 + 30 * ELL))
        + Q(m, (m + 1) * (1 + (k - 1) * ELL))
        + Q(k * (k - 2), 30 * (m + 1) * 32 * (1 + 31 * ELL))
    )


a0 = Q(2, 30 * 31 * (30 * 30 - 2))
c0 = Q(3, 4 * (30 * 30 - 3 * 30 + 1)) + Q(
    (30 - 4) * (30 - 2), 4 * 30 * (30 + 2) * (30 * 30 + 30 - 3)
)
petal_A = 3 * a0 + 28 * c0
c = (Q(2, 3) - Q(1, 30) + petal_A) / 32
C_P = 30 * c
M = {
    r: max(cap_A(2 * r) - 31 * c, r * (cap_A(2) - 31 * c))
    for r in range(1, 15)
}
h = {b: Q(1, 30) + c - M[15 - b // 2] for b in range(2, 30, 2)}
assert h[2] == Q(2, 3)


def cut_den(z, x, y):
    ap, bp, hp = 29 - x, y, 28 + z - 2 * x
    return 899 * hp - 30 * (ap * ap + bp * bp) - 2 * ap * bp


def cut_num(z, x, y):
    ap, bp, hp = 29 - x, y, 28 + z - 2 * x
    return 58 * hp - (ap + bp) ** 2


low_K = list(range(4, 28, 2))
E = {
    4: Q(9802, 49879), 6: Q(1392, 12059), 8: Q(7018, 93031),
    10: Q(580, 11191), 12: Q(1566, 42997), 14: Q(1856, 72137),
    16: Q(406, 22537), 18: Q(348, 28241), 20: Q(290, 35867),
    22: Q(464, 93713), 24: Q(174, 64573), 26: Q(116, 99107), 28: Q(0),
}
dK, aK = {}, {}
for K in low_K:
    e_next = E.get(K + 2, Q(0))
    dK[K] = E[K] - e_next
    W = Q(2, K) - Q(2, K + 2)
    aK[K] = W - dK[K]
    assert 0 <= aK[K] <= 13 * dK[K]

A_total = sum(aK.values(), Q(0))
R_total = A_total / 31


def X(j):
    return A_total * Q(j, 26)


def mu(b):
    return Q(b * (b + 28), 30 * b - 1)


def leaf(b):
    return (Q(2, b) - Q(2, B0)) * (Q(b - mu(b), b - 1) ** (b - 1))


def C(b):
    return 1 + W0 + Q(2, B0) - W0 * b / 2


def gap(b):
    return 3 * h[b] - C(b) - leaf(b) - R_total - X(30 - b)


G = {b: gap(b) for b in range(4, 30, 2)}
gstar = min(G.values())
root_offsets = {r: h[2 * r] - M[r] for r in range(1, 15)}
root_max = max(root_offsets.values())
root_arg = [r for r, value in root_offsets.items() if value == root_max]

cut_cases = 0
for z in low_K:
    s = z // 2
    target = W0 + E[z]
    for x in range(z):
        for y in range(z - x):
            den, num = cut_den(z, x, y), cut_num(z, x, y)
            assert den > 0 and target * den <= num
            cut_cases += 1
    assert target * cut_den(z, s - 1, s) == cut_num(z, s - 1, s)

charge_cases = 0
for K in low_K:
    for j in range(27):
        assert aK[K] - dK[K] * Q(26 - j, 2) <= aK[K] * Q(j, 26)
        charge_cases += 1

superadditivity_cases = 0
for i in range(1, 15):
    for j in range(1, 15):
        if i + j <= 14:
            assert M[i] + M[j] <= M[i + j]
            superadditivity_cases += 1

assert c == Q(166999792165, 8036553556224)
assert C_P == Q(834998960825, 1339425592704)
assert gstar == Q(93379998676184638417555687, 267868160746850845010979240)
assert gstar > Q(1, 3)
assert root_max == Q(612162615483193939, 502324780031781120)
assert root_arg == [7, 8]
assert 3 * root_max <= 1 + W0 + Q(2, B0) + Q(8, 3)
assert M[1] <= c and M[1] >= Q(-1, 6)

small6_margin = 1 + W0 + Q(2, B0) + 6 * G[4] - 3 * (h[4] - M[2])
small7_margin = (
    1 + W0 + Q(2, B0) + 7 * min(G[4], G[6])
    - 3 * max(h[4] - M[2], h[6] - M[3])
)
small5_margin = M[2] - (Q(59, 60) - 4 * c + 4 * M[13])
assert small6_margin > 0 and small7_margin > 0 and small5_margin > 0

cycle_cases = 0
for n in range(3, 1001):
    score = Q((n - 1) * (133 * n - 63), 15 * (14 * n + 1))
    residual = score - Q((n - 1) * 19, 30)
    assert residual == -Q(29 * (n - 1), 6 * (14 * n + 1))
    assert residual <= M[1]
    cycle_cases += 1

print("d=30 exact B0=28 certificate: PASS")
print("c30 =", c, "C_P(30) =", C_P)
print("cut triples checked =", cut_cases)
print("low node-charge values checked =", charge_cases)
print("superadditivity pairs checked =", superadditivity_cases)
print("sum aK =", A_total, "R28 =", R_total, "X28(j) =", A_total, "* j / 26")
print("g*_28 =", gstar, "root-offset max =", root_max, "at r =", root_arg)
print("root-tail margin =", 1 + W0 + Q(2, B0) + Q(8, 3) - 3 * root_max)
print("small n=5 margin =", small5_margin)
print("small n=6 margin =", small6_margin)
print("small n=7 margin =", small7_margin)
print("cycle cases checked =", cycle_cases)
