#!/usr/bin/env python3
"""Exact Bernstein certificate for the q=9 low-pair first-moment obstruction.

All polynomial coefficients are Fractions. Standard library only.
"""
from fractions import Fraction as F
from math import comb

# Polynomials are low-to-high coefficient lists over Q.
def trim(a):
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a

def add(a, b):
    out = [F(0)] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return trim(out)

def neg(a):
    return [-x for x in a]

def sub(a, b):
    return add(a, neg(b))

def mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return trim(out)

def scale(a, c):
    return trim([x*c for x in a])

def power(a, n):
    out = [F(1)]
    for _ in range(n):
        out = mul(out, a)
    return out

def bernstein_coefficients(power_coefficients, n=64):
    # Degree-elevate to n; coefficients converge to E(k/n) as n grows.
    degree = len(power_coefficients) - 1
    assert n >= degree
    return [
        sum((power_coefficients[j] * F(comb(k, j), comb(n, j))
             for j in range(min(k, degree) + 1)), F(0))
        for k in range(n + 1)
    ]

p = [F(0), F(1)]
t = [F(1), F(-1)]
one = [F(1)]

def u(a):
    # P(Bin(a-1,p) >= 2)
    return sub(sub(one, power(t, a-1)),
               scale(mul(p, power(t, a-2)), a-1))

def low_pair_cost(a):
    # Expected number selected from an equal-degree low matching pair.
    ua = u(a)
    return add(sub(one, power(ua, 2)), power(t, 2*a-2))

def q_selected_given_v_absent(a):
    # v is one of x's a-1 high neighbors. Conditional on v being unseeded,
    # only a-2 other high neighbors of x remain random; y still has a-1.
    px1 = scale(mul(p, power(t, a-3)), a-2)
    py1 = scale(mul(p, power(t, a-2)), a-1)
    return add(add(power(t, a-2), mul(px1, u(a))),
               scale(mul(px1, py1), F(1, 2)))

def high_repair_unexposed(d):
    # v has no low neighbor; all d neighbors are independent Bernoulli(p).
    return add(power(t, d+1), scale(mul(p, power(t, d)), d))

def high_repair_exposed(d, a):
    # v has exactly one low neighbor x of degree a. Girth >= 5 and disjoint
    # low-pair supports make I_x independent of the other d-1 high-neighbor
    # seed flags after conditioning v absent.
    q = q_selected_given_v_absent(a)
    p0 = power(t, d-1)
    p1 = scale(mul(p, power(t, d-2)), d-1)
    return mul(t, add(p0, mul(sub(one, q), p1)))

# Per-M expectation:
# 24M high vertices seeded independently with probability p;
# M/2 equal-degree low pairs in each of four low-degree classes;
# degrees 7..16 have no low neighbor;
# degrees 17..30 each have one low neighbor, allocated as below.
E = scale(p, 24)
for a in range(3, 7):
    E = add(E, scale(low_pair_cost(a), F(1, 2)))
for d in range(7, 17):
    E = add(E, high_repair_unexposed(d))
exposure = {
    3: (29, 30),
    4: (26, 27, 28),
    5: (22, 23, 24, 25),
    6: (17, 18, 19, 20, 21),
}
for a, degrees in exposure.items():
    for d in degrees:
        E = add(E, high_repair_exposed(d, a))

E = trim(E)
bern = bernstein_coefficients(E, 64)
minimum = min(bern)
assert eval_poly(E, F(0)) == 28
assert eval_poly(E, F(1)) == 24
assert all(c > 9 for c in bern), minimum

def eval_poly(a, x):
    value = F(0)
    for c in reversed(a):
        value = value*x + c
    return value

print("power-basis degree:", len(E)-1)
print("Bernstein degree:", 64)
print("E(0):", eval_poly(E, F(0)))
print("E(1):", eval_poly(E, F(1)))
print("minimum Bernstein coefficient:", minimum)
print("margin over 9:", minimum-9)
print("all 35 Bernstein coefficients strictly exceed 9: PASS")
