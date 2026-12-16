#!/usr/bin/env python3
"""Optional exact symbolic Taylor replay; requires SymPy (tested with 1.14.0).

Truncated power-series arithmetic derives the coefficients from the original
profile formulas. It does not call floating-point limits or assume the final
coefficient formulas. The manuscript proves uniformity on compact domains.
"""

import sympy as S

ORDER = 4
alpha, beta, f = S.symbols("alpha beta f")


def scalar(x):
    return [S.sympify(x)] + [S.Integer(0)] * (ORDER - 1)


def add(a, b):
    return [S.cancel(x + y) for x, y in zip(a, b)]


def scale(a, k):
    return [S.cancel(k * x) for x in a]


def sub(a, b):
    return add(a, scale(b, -1))


def mul(a, b):
    return [S.cancel(sum(a[j] * b[i-j] for j in range(i+1)))
            for i in range(ORDER)]


def inv(a):
    assert a[0] != 0
    b = [S.cancel(1 / a[0])]
    for i in range(1, ORDER):
        b.append(S.cancel(-sum(a[j] * b[i-j] for j in range(1, i+1)) / a[0]))
    return b


def div(a, b):
    return mul(a, inv(b))


def times_n(a):
    return [S.Integer(0)] + a[:-1]


one = scalar(1)
n = times_n(one)
h = beta / (alpha + beta)
p = 1 + alpha
u = sub(one, scale(n, f + 1))
q = add(scalar(beta), n)
t = scale(n, h)
w = times_n(inv(sub(scalar(p), scale(n, f))))
v = div(mul(w, u), q)
eta = div(mul(w, u), add(scale(u, h), scale(q, 1-h)))
Gi = inv(sub(sub(one, t), w))
ci = inv(sub(one, scale(w, 2)))
c = inv(sub(sub(one, w), v))
nL = add(add(times_n(Gi), ci), scale(c, alpha))
invL = times_n(inv(nL))
eta_fraction = div(eta, add(one, eta))
D = mul(sub(sub(one, t), w),
        sub(add(w, t), scale(mul(t, eta_fraction), 2)))
U = add(div(mul(sub(one, scale(t, 2)), t), add(one, eta)),
        mul(sub(w, t), sub(w, t)))
Q = mul(sub(sub(one, t), w),
        add(scalar(h), scale(div(w, sub(one, t)), 1-h)))
# Only A coefficients through n^2 are needed: U is known through n^3.
A = [S.cancel(Q[i] - U[i+1]) for i in range(ORDER-1)] + [S.Integer(0)]
delta = sub(D, U)
dstar = sub(invL, A)
s0 = sub(sub(delta, A), scale(mul(ci, mul(invL, invL)), f))
s1 = sub(s0, mul(sub(one, scale(n, 2)), dstar))

for name, series in (("dstar", dstar), ("s0", s0), ("s1", s1)):
    assert S.cancel(series[0]) == 0
    assert S.cancel(series[1]) == 0
    print(name, "coefficient of n^2:", S.factor(series[2]))

den = beta * (alpha + beta) * (1 + alpha) ** 4
assert S.cancel(dstar[2] - alpha ** 2 * (1-beta) ** 2 / den) == 0
assert S.cancel(s0[2] - alpha * (1-beta) * (alpha ** 2 + 2*alpha + beta) / den) == 0
assert S.cancel(s1[2] - alpha * (1-beta) / (beta * (1+alpha) ** 3)) == 0
assert S.cancel(dstar[2] / s1[2] - alpha * (1-beta) / ((1+alpha) * (alpha+beta))) == 0
print("PASS: universal fixed-f profile asymptotics by exact series arithmetic")
