#!/usr/bin/env python3
"""Exact all-degree conditional-cap certificate for q=4 short-cycle repair."""
from fractions import Fraction as F

p, u, v, lam = F(77, 500), F(8, 25), F(61, 250), F(97, 1000)
s = 1 - p

def f1(c):
    return 1 - s**c

def f2(c):
    return f1(c) - c*p*s**(c-1)

def B(c, ell, z):
    return z**c * s**ell * (1 + c*(1-z)/z + ell*p/s)

def gain(d, c, r):
    U = v if r else u
    if c == d:
        return min(f2(c), U*f2(c)/f2(c-1))
    if c == d-1:
        return min(f1(c)/2, U*f1(c)/f1(c-1))
    return min(U, f1(c)/2)

def value(d, c, r):
    t = int(d == 3 and c == 2)
    z = v if t else u
    return p + s*B(c, d-c, z) - gain(d, c, r) - lam*(r-2*t)

def types(d):
    for c in range(d//2+1, d+1):
        for r in (0, 1):
            if r or d-c < 2:
                yield c, r

def w(d):
    return max(value(d, c, r) for c, r in types(d))

weights = [w(d) for d in range(3, 10)]
expected = [
    F(508079227, 976562500),
    F(4186868923, 31250000000),
    F(57792826341, 3906250000000),
    F(-207678789629289, 3125000000000000),
    F(-6489963257854207, 48828125000000000),
    F(-3167725097301263, 19073486328125000),
    F(-403015620197524339, 2384185791015625000),
]
assert weights == expected
assert weights[5] <= p-u and weights[6] <= p-u
assert all(weights[i] >= p-u for i in (2, 3, 4))

q = u/s
A0 = lambda c: s*q**(c-2)*(u+c*(1-u))/(p*p*(c-1))
A1 = lambda c: q**(c-2)*(s*(u+c*(1-u))+u*p)/p
assert q*F(3, 2) < 1
assert A0(10) < 1 and A1(9) < 1
assert f2(9) > u and f1(8) > 2*u and f1(6)/2 > v
assert lam-(u-v) > s*B(6, 0, u)

# The exact ratio recurrences are bounded by 3q/2; check many instances too.
for c in range(10, 1000):
    r0 = q*(u+(c+1)*(1-u))/(u+c*(1-u))*F(c-1, c)
    r1 = q*(s*(u+(c+1)*(1-u))+u*p)/(s*(u+c*(1-u))+u*p)
    assert r0 <= q*F(3, 2) < 1
    assert r1 <= q*F(3, 2) < 1

# Finite diagnostic sweep (not used as the proof of the unbounded tail).
for d in range(10, 101):
    assert w(d) <= p-u

tail = p-u
signed_sum = sum(weights[:5]) + 3*tail
assert signed_sum == F(-11063969794894781, 390625000000000000)
charge = s*max(2*v, F(3, 2)*u)
assert charge == F(25803, 62500)
assert signed_sum + charge/16 < 0
assert signed_sum + charge*F(65, 1000) < 0
assert signed_sum + charge*F(68, 1000) < 0
exact_K_ratio = -signed_sum/charge
assert exact_K_ratio == F(11063969794894781, 161268750000000000)
assert F(68, 1000) > F(250, 4063)

print("PASS: all-degree conditional-cap dual")
print("weights d=3..9:", weights)
print("tail cap p-u:", tail)
print("signed degree-histogram margin:", signed_sum)
print("short-cycle charge:", charge)
print("exact K/M threshold:", exact_K_ratio)
print("clean sufficient condition: 1000*K <= 68*M (improves 4063*K <= 250*M)")
