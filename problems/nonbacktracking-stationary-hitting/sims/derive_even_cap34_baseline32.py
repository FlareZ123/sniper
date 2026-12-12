#!/usr/bin/env python3
"""Exact Fraction certificate for the d=34, B0=32 rooted-cap dual.

Uses only the Python standard library. The analytic graph, electrical,
transfer-current and quotient-tree arguments are in the accompanying
manuscript; this script checks every rational specialization and finite
cut/degree/root case used there.
"""
from fractions import Fraction as Q

D = 34
B0 = D - 2
W0 = Q(2, D + 1)
ELL = Q(D - 1, D - 2)


def cap_A(k):
    m = D + 1 - k
    return (
        Q(m * (m - 1), D * k * (D + 1) * (1 + D * ELL))
        + Q(m, (m + 1) * (1 + (k - 1) * ELL))
        + Q(k * (k - 2), D * (m + 1) * (D + 2) * (1 + (D + 1) * ELL))
    )


# The d>=8 capped-petal endpoint is the maximizing endpoint of A82's
# exact rooted-cap variational principle.
c = (Q(2, 3) - Q(1, D) + cap_A(B0)) / (D + 2)
C_P = D * c
M = {
    r: max(cap_A(2 * r) - (D + 1) * c,
           r * (cap_A(2) - (D + 1) * c))
    for r in range(1, D // 2)
}
h = {b: Q(1, D) + c - M[D // 2 - b // 2]
     for b in range(2, D, 2)}
assert h[2] == Q(2, 3)


def cut_excess(z):
    """Excess above the universal unit-edge leverage 2/(d+1)."""
    if z == B0:  # discard the positive B0 cut floor
        return Q(0)
    s = z // 2
    return Q(D * (D - 2), 2 * (D - 1) * s * (D - s) - D) - W0


low_K = list(range(4, B0, 2))
dK, aK = {}, {}
for K in low_K:
    dK[K] = cut_excess(K) - cut_excess(K + 2)
    W_K = Q(1, (K // 2) * (K // 2 + 1))
    aK[K] = W_K - dK[K]
    assert dK[K] > 0 and 0 <= aK[K] <= Q(D - 4, 2) * dK[K]

A_total = sum(aK.values(), Q(0))
R_total = A_total / (D + 1)


def X(j):
    return A_total * Q(j, D - 4)


def mu(b):
    return Q(b * (b + D - 2), D * b - 1)


def leaf(b):
    return (Q(2, b) - Q(2, B0)) * (Q(b - mu(b), b - 1) ** (b - 1))


def C(b):
    return 1 + W0 + Q(2, B0) - W0 * Q(b, 2)


def gap(b):
    return 3 * h[b] - C(b) - leaf(b) - R_total - X(D - b)


G = {b: gap(b) for b in range(4, D, 2)}
gstar = min(G.values())
garg = [b for b, value in G.items() if value == gstar]
root_offsets = {r: h[2 * r] - M[r] for r in M}
root_max = max(root_offsets.values())
root_arg = [r for r, value in root_offsets.items() if value == root_max]


# Three-vertex reduced-Laplacian specialization of the all-even cut floor.
def cut_den(z, x, y):
    ap, bp, hp = D - 1 - x, y, D - 2 + z - 2 * x
    return (D * D - 1) * hp - D * (ap * ap + bp * bp) - 2 * ap * bp


def cut_num(z, x, y):
    ap, bp, hp = D - 1 - x, y, D - 2 + z - 2 * x
    return 2 * (D - 1) * hp - (ap + bp) ** 2


cut_cases = 0
for z in low_K:
    target = W0 + cut_excess(z)
    s = z // 2
    for x in range(z):
        for y in range(z - x):
            den, num = cut_den(z, x, y), cut_num(z, x, y)
            assert den > 0 and target * den <= num, (z, x, y)
            cut_cases += 1
    assert target * cut_den(z, s - 1, s) == cut_num(z, s - 1, s)


# The quotient-node charge for every possible total deficit j=0,...,30.
charge_cases = 0
for K in low_K:
    for j in range(D - 3):
        deficit = D - 4 - j
        assert aK[K] - dK[K] * Q(deficit, 2) <= aK[K] * Q(j, D - 4)
        charge_cases += 1


# Minimal-cap partitions give the superadditivity required by the local dual.
superadditivity_cases = 0
for i in M:
    for j in M:
        if i + j < D // 2:
            assert M[i] + M[j] <= M[i + j]
            superadditivity_cases += 1


# Orders 5, 6, 7 are the only cases not covered by the n>=8 root tail.
# For K5, solve the symmetric target-star currents at lambda=(d-1)/(d-2).
S5 = 4 * ((5 * ELL + 2) / (5 * (4 * ELL + 1)) - Q(1, D))
small5 = M[2] - (S5 - 4 * c + 4 * M[D // 2 - 2])
small6 = (1 + W0 + Q(2, B0) + 6 * min(G[4], G[6])
          - 3 * (h[4] - M[2]))
small7 = (1 + W0 + Q(2, B0) + 7 * min(G[4], G[6])
          - 3 * max(h[4] - M[2], h[6] - M[3]))
tail8 = 1 + W0 + Q(2, B0) + 8 * gstar - 3 * root_max

assert M[1] <= c and M[1] >= Q(-1, 6)
assert gstar > 0 and garg == [4]
assert root_arg == [8, 9]
assert small5 > 0 and small6 > 0 and small7 > 0 and tail8 > 0
assert A_total == Q(11027, 46928)
assert R_total == Q(11027, 1642480)
assert c == Q(85808614663, 4643224827570)
assert C_P == Q(85808614663, 136565436105)
assert gstar == Q(24576388040924916552529, 72731379905914963086000)
assert root_max == Q(52554804416118716, 42678201002609655)
assert max(aK[K] / dK[K] for K in low_K) == Q(13261, 3168)


# The cycle local dual follows from the closed form; check the scalar bound
# for a long finite interval in addition to the monotonicity proof.
cycle_cases = 0
for n in range(3, 1001):
    residual = -Q(n - 1) * (2 + 2 * Q(1, D - 2)) / (6 * (n + 2 * Q(1, D - 2)))
    assert residual <= Q(-1, 6) <= M[1]
    cycle_cases += 1

print("d=34 exact B0=32 certificate: PASS")
print("c34 =", c)
print("C_P(34) =", C_P)
print("A(32) =", cap_A(32))
print("sum aK =", A_total)
print("R32 =", R_total)
print("X32(j) =", A_total, "* j / 30")
print("max aK/dK =", max(aK[K] / dK[K] for K in low_K), "< 15")
print("g*_32 =", gstar, "at b=", garg)
print("root offset max =", root_max, "at r=", root_arg)
print("root-tail n=8 margin =", tail8)
print("K5 score =", S5, "small n=5 margin =", small5)
print("small n=6 margin =", small6)
print("small n=7 margin =", small7)
print("M1 =", M[1], "M1<=c", M[1] <= c, "M1>=-1/6", M[1] >= Q(-1, 6))
print("cut triples checked =", cut_cases)
print("node-charge values checked =", charge_cases)
print("superadditivity pairs checked =", superadditivity_cases)
print("cycle checks =", cycle_cases)
print("all exact d=34 arithmetic gates PASS")
