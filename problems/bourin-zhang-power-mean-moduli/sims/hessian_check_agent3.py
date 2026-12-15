#!/usr/bin/env python3
"""Independent finite-difference audit of the full eight-real-dimensional Hessian.

This does not use a restricted matrix pencil: random directions occupy all
eight real coordinates of the Pauli model. The exact formula being checked is
the directional second derivative in the arithmetic-gauge manuscript.
"""
import math
import random


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def scale(a, s):
    return [s * x for x in a]


def add(a, b):
    return [x + y for x, y in zip(a, b)]


def norm(a):
    return math.sqrt(dot(a, a))


def matvec(q, a):
    return [sum(q[i][j] * a[j] for j in range(4)) for i in range(4)]


def householder_first_row(row):
    e = [1.0, 0.0, 0.0, 0.0]
    w = [e[i] - row[i] for i in range(4)]
    ww = dot(w, w)
    if ww < 1e-24:
        return [[1.0 if i == j else 0.0 for j in range(4)] for i in range(4)]
    return [[(1.0 if i == j else 0.0) - 2 * w[i] * w[j] / ww
             for j in range(4)] for i in range(4)]


def gauge(u, v, q):
    g11, g22, g12 = dot(u, u), dot(v, v), dot(u, v)
    disc = math.sqrt((g11 - g22) ** 2 + 4 * g12 * g12)
    h = math.sqrt(max(0.0, (g11 + g22 + disc) / 2))
    w = [u[0] * v[i] - v[0] * u[i] for i in range(4)]
    d = norm(w)
    t = d / (h * h) if h else 0.0
    f = ((1 + t) ** q + (1 - t) ** q) ** (1.0 / q)
    return h * f


def run(seed=49, samples=300):
    rng = random.Random(seed)
    worst = 0.0
    for n in range(samples):
        q = rng.choice([1.1, 1.25, 4 / 3, 1.5, 2.0, 3.0])
        s = rng.uniform(0.2, 0.95)
        c = rng.uniform(max(s, 0.15), 0.99)
        x = rng.choice([-1, 1]) * rng.uniform(0.15, 0.98)
        y = rng.choice([-1, 1]) * math.sqrt(1 - x * x)
        delta = math.sqrt(1 - c * c)
        basis = householder_first_row([c * x, c * y, delta, 0.0])
        u = [basis[i][0] for i in range(4)]
        v = [basis[i][1] for i in range(4)]
        U, V = u[:], scale(v, s)
        a, b, g, d1, e1, f1, j = [rng.uniform(-1.0, 1.0) for _ in range(7)]
        X = matvec(basis, [0.0, a, b, g])
        Y = matvec(basis, [d1, e1, f1, j])
        t = s * c
        F = ((1 + t) ** q + (1 - t) ** q) ** (1 / q)
        B = ((1 + t) ** (q - 1) - (1 - t) ** (q - 1)) / F ** (q - 1)
        C = 4 * (q - 1) * (1 - t * t) ** (q - 2) / F ** (2 * q - 1)
        A = F - 2 * t * B
        D = d1 + s * a
        R1 = s * y * b - x * f1
        R2 = s * x * delta * b + c * e1 + y * delta * f1
        L = c * x * j - s * c * y * g
        K = (-(c * a + delta * y * b) * D + s * c * a * a
             - s * delta * delta * b * b / c
             + delta * (a + delta * y * b / c) * R1
             + delta * x * b * R2 / c)
        h2 = a * a + b * b + g * g + D * D / (1 - s * s)
        d2 = (R1 * R1 + L * L) / t + 2 * K
        analytic = A * h2 + B * d2 + C * R2 * R2
        eps = 2e-4
        gp = gauge(add(U, scale(X, eps)), add(V, scale(Y, eps)), q)
        gm = gauge(add(U, scale(X, -eps)), add(V, scale(Y, -eps)), q)
        g0 = gauge(U, V, q)
        numeric = (gp + gm - 2 * g0) / (eps * eps)
        err = abs(analytic - numeric) / (1 + abs(analytic))
        worst = max(worst, err)
        if err > 2e-5:
            raise AssertionError((n, q, s, c, x, analytic, numeric, err))
    print("PASS", samples, "full 8D Hessian checks; worst relative error",
          f"{worst:.3e}")


if __name__ == "__main__":
    run()
