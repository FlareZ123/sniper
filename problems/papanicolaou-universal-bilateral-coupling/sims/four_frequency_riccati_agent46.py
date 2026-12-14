#!/usr/bin/env python3
"""Exact sparse Laurent-Riccati certificate for support {-7,-3,1,5}.

The recurrence is computed over Z[a,b,c,d]. No floating point, SymPy, or
other symbolic-algebra dependency is used.
"""
from collections import defaultdict
from itertools import product


def clean(p):
    return {k: v for k, v in p.items() if v}


def add(p, q):
    r = defaultdict(int, p)
    for key, value in q.items():
        r[key] += value
    return clean(r)


def mul(p, q):
    r = defaultdict(int)
    for x, c0 in p.items():
        for y, d0 in q.items():
            r[tuple(i + j for i, j in zip(x, y))] += c0 * d0
    return clean(r)


def deriv(p):
    return clean({(e, *powers): e * c0
                  for (e, *powers), c0 in p.items()})


def mean(p):
    return {tuple(powers): c0 for (e, *powers), c0 in p.items() if e == 0}


# V(z) = a z^-7 + b z^-3 + c z + d z^5.
V = {
    (-7, 1, 0, 0, 0): 1,
    (-3, 0, 1, 0, 0): 1,
    (1, 0, 0, 1, 0): 1,
    (5, 0, 0, 0, 1): 1,
}
# u_1=-V; u_(j+1)=delta(u_j)+sum_(r+s=j)u_r*u_s.
u = [None, {key: -value for key, value in V.items()}]
for j in range(1, 11):
    nxt = deriv(u[j])
    for r in range(1, j):
        nxt = add(nxt, mul(u[r], u[j-r]))
    u.append(nxt)

expected = {
    1: {}, 2: {}, 3: {}, 4: {}, 5: {}, 6: {},
    7: {(1, 1, 0, 2): 60, (1, 0, 2, 1): 60,
        (0, 2, 1, 1): 60, (0, 1, 3, 0): 20},
    8: {},
    9: {(1, 1, 0, 2): 7560, (1, 0, 2, 1): 5320,
        (0, 2, 1, 1): 3080, (0, 1, 3, 0): 280},
    10: {},
    11: {(1, 1, 0, 2): 778932, (1, 0, 2, 1): 360948,
         (0, 2, 1, 1): 125748, (0, 1, 3, 0): 2940},
}
for j, target in expected.items():
    assert mean(u[j]) == target, (j, mean(u[j]), target)

# Normalize the coefficient polynomials with b=c=1.
normalized = {
    j: {(powers[0], powers[3]): coeff for powers, coeff in poly.items()}
    for j, poly in expected.items()
}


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
    """Return 216*P(A,D); every displayed normalized P has degree <=3."""
    out = (0, 0)
    for (a0, d0), coeff in poly.items():
        term = qmul(qpow(A6, a0), qpow(D6, d0))
        term = qscale(coeff * 6**(3-a0-d0), term)
        out = qadd(out, term)
    return out


for j in (7, 9):
    assert eval_scaled(normalized[j]) == (0, 0)
assert eval_scaled(normalized[11]) == (15_095_808, 6_580_224)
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

print("PASS: exact general coefficient polynomials for H_1,...,H_11")
for j in (7, 9, 11):
    print(f"H_{j} polynomial: {expected[j]}")
print("PASS: normalized H_7 and H_9 vanish at A6/6,D6/6")
print(f"Normalized H_11 = {u11[0]} + {u11[1]}*i*sqrt(3) != 0")
print("PASS: shortest zero-sum length 4; exactly four shortest multisets")
