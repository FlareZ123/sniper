#!/usr/bin/env python3
"""Exact sparse Laurent-Riccati certificate for a four-frequency potential.

All coefficients are integers in Z[A,D]; no floating-point arithmetic or
symbolic-algebra dependency is used.
"""
from collections import defaultdict
from itertools import product


def clean(p):
    return {k: v for k, v in p.items() if v}


def add(p, q, sign=1):
    r = defaultdict(int, p)
    for key, value in q.items():
        r[key] += sign * value
    return clean(r)


def mul(p, q):
    r = defaultdict(int)
    for (e, a, d), c in p.items():
        for (f, b, g), h in q.items():
            r[(e + f, a + b, d + g)] += c * h
    return clean(r)


def deriv(p):
    return clean({(e, a, d): e * c for (e, a, d), c in p.items()})


def mean(p):
    return {(a, d): c for (e, a, d), c in p.items() if e == 0}


# V(z) = A z^-7 + z^-3 + z + D z^5.
V = {(-7, 1, 0): 1, (-3, 0, 0): 1, (1, 0, 0): 1, (5, 0, 1): 1}
# u_1=-V; u_(j+1)=delta(u_j)+sum_(a+b=j)u_a*u_b.
u = [None, {key: -value for key, value in V.items()}]
for j in range(1, 11):
    nxt = deriv(u[j])
    for a in range(1, j):
        nxt = add(nxt, mul(u[a], u[j-a]))
    u.append(nxt)

expected = {
    1: {}, 2: {}, 3: {}, 4: {}, 5: {}, 6: {},
    7: {(1, 2): 60, (1, 1): 60, (0, 1): 60, (0, 0): 20},
    8: {},
    9: {(1, 2): 7560, (1, 1): 5320, (0, 1): 3080, (0, 0): 280},
    10: {},
    11: {(1, 2): 778932, (1, 1): 360948, (0, 1): 125748, (0, 0): 2940},
}
for j, target in expected.items():
    assert mean(u[j]) == target, (j, mean(u[j]), target)


# Exact arithmetic in Z[T]/(T^2+3), with T=i*sqrt(3).
def qadd(x, y):
    return (x[0] + y[0], x[1] + y[1])


def qmul(x, y):
    return (x[0]*y[0] - 3*x[1]*y[1], x[0]*y[1] + x[1]*y[0])


def qscale(n, x):
    return (n*x[0], n*x[1])


def qpow(x, n):
    out = (1, 0)
    for _ in range(n):
        out = qmul(out, x)
    return out


A6, D6 = (-3, 3), (-3, 1)  # 6A and 6D.


def eval_scaled(poly):
    """Return 216*P(A,D); every displayed P has total degree <=3."""
    out = (0, 0)
    for (a, d), c in poly.items():
        term = qmul(qpow(A6, a), qpow(D6, d))
        term = qscale(c * 6**(3-a-d), term)
        out = qadd(out, term)
    return out


for j in (7, 9):
    assert eval_scaled(expected[j]) == (0, 0)
assert eval_scaled(expected[11]) == (15_095_808, 6_580_224)
assert (84 * 179712) % 216 == 0 and (84 * 78336) % 216 == 0
u11 = (84 * 179712 // 216, 84 * 78336 // 216)
assert u11 == (69888, 30464)
assert A6 != (0, 0) and D6 != (0, 0)


# For counts (x,y,z,t), zero sum gives z=7x+3y-5t and
# L=x+y+z+t=4(2x+y-t). Verify the four shortest words explicitly.
for length in (1, 2, 3, 5, 6, 7):
    solutions = [v for v in product(range(length+1), repeat=4)
                 if sum(v) == length and
                 -7*v[0]-3*v[1]+v[2]+5*v[3] == 0]
    assert not solutions, (length, solutions)
minimum = [v for v in product(range(5), repeat=4)
           if sum(v) == 4 and
           -7*v[0]-3*v[1]+v[2]+5*v[3] == 0]
assert minimum == [
    (0, 1, 3, 0), (0, 2, 1, 1),
    (1, 0, 2, 1), (1, 1, 0, 2),
]

print("PASS: exact u_j means for j=1..11")
for j in (7, 9, 11):
    print(f"u_{j} polynomial: {expected[j]}")
print("PASS: u_7(A,D)=u_9(A,D)=0")
print(f"u_11(A,D) = {u11[0]} + {u11[1]}*i*sqrt(3) != 0")
print("PASS: shortest zero-sum length 4; exactly four shortest multisets")
