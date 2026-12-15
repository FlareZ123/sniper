#!/usr/bin/env python3
"""Exploratory continuation of reflection-symmetric FNNN stationary roots.

This is a numerical atlas, not an exhaustive root certificate.
"""
import math
import numpy as np
import mpmath as mp
from scipy.optimize import root

mp.mp.dps = 35


def M(mu, t, r):
    alpha = mp.sqrt(mu)
    ell = -mp.log(t * r)
    if ell < mp.mpf("1e-25"):
        return mp.mpf("0")
    return alpha * (mp.sqrt(r / t) - mp.cosh(alpha * ell)) / mp.sinh(alpha * ell)


def E(mu, t, r):
    alpha = mp.sqrt(mu)
    ell = -mp.log(t * r)
    if ell < mp.mpf("1e-25"):
        return mp.mpf("0")
    return alpha * ((t + r) * mp.coth(alpha * ell) - 2 * mp.sqrt(t * r) * mp.csch(alpha * ell))


def side(q, t, r, et, er):
    lam = 1 / q
    length = t + r
    A = t + et * (1 - t)
    B = er * (1 - r)
    return (length / 2 - t * t / 2 - lam * (B + r / 2)
            + (A + B) * length / 2 - lam * (A - B) ** 2 / (2 * length)
            + q * length ** 3 / 24)


def corner(q, t, r, kind):
    lam = 1 / q
    if kind == "N":
        return lam * (t + r) / 4 - lam * E(mp.mpf("0.25") - q, t, r) / 2
    if kind == "F":
        return (3 - 2 * (t + r) + (t * t + r * r) / 2
                + lam * (1 - (t + r) / 4)
                - lam * E(mp.mpf("0.25") + q, t, r) / 2)
    raise ValueError(kind)


def action(q, x, y, z, w):
    return (side(q, x, w, 1, 0) + side(q, z, y, 0, 0)
            + side(q, y, z, 0, 0) + side(q, w, x, 0, 1)
            + corner(q, x, x, "F") + corner(q, z, w, "N")
            + corner(q, y, y, "N") + corner(q, w, z, "N"))


def residuals(q, x, y, z, w):
    qn, qf = mp.mpf("0.25") - q, mp.mpf("0.25") + q
    L, L2 = x + w, z + y
    return np.array([
        float(1 / L - q * L / 2 - mp.mpf("0.5") + M(qf, x, x)),
        float(y / L2 - q * L2 / 2 - mp.mpf("0.5") - M(qn, y, y)),
        float(1 - 1 / L - q * L / 2 - mp.mpf("0.5") - M(qn, w, z)),
        float(z / L2 - q * L2 / 2 - mp.mpf("0.5") - M(qn, z, w)),
    ])


def solve_at(q, guess):
    def f(v):
        switches = 1 / (1 + np.exp(-np.clip(v, -40, 40)))
        return residuals(mp.mpf(q), *map(mp.mpf, switches))
    v0 = np.log(np.array(guess) / (1 - np.array(guess)))
    sol = root(f, v0, options={"maxfev": 3000})
    switches = 1 / (1 + np.exp(-np.clip(sol.x, -40, 40)))
    err = np.linalg.norm(f(sol.x), ord=np.inf)
    if err > 2e-8 or not np.all((switches > 0) & (switches < 1)):
        return None
    return switches, err


def polygon_area(x, y, z, w):
    # The eight support half-planes, ordered by side endpoints. The far
    # corner is the pair of switches x at indices 0 and 7.
    t = [x, w, z, y, y, z, w, x]
    far = [True, False, False, False, False, False, False, True]
    h = [
        (t[0], 1.0, 1.0 if far[0] else t[0]),
        (-t[1], 1.0, 1.0 - t[1] if far[1] else 0.0),
        (-1.0, t[2], 0.0 if far[2] else t[2] - 1.0),
        (-1.0, -t[3], -t[3] if far[3] else -1.0),
        (-t[4], -1.0, -t[4] if far[4] else -1.0),
        (t[5], -1.0, 0.0 if far[5] else t[5] - 1.0),
        (1.0, -t[6], 1.0 - t[6] if far[6] else 0.0),
        (1.0, t[7], 1.0 if far[7] else t[7]),
    ]
    poly = [(0.0, 0.0), (1.0, 0.0), (1.0, 1.0), (0.0, 1.0)]
    for a, b, c in h:
        out = []
        for i, p in enumerate(poly):
            r = poly[(i + 1) % len(poly)]
            fp = a * p[0] + b * p[1] - c
            fr = a * r[0] + b * r[1] - c
            inp, inr = fp >= -1e-12, fr >= -1e-12
            if inp:
                out.append(p)
            if inp != inr:
                u = fp / (fp - fr)
                out.append((p[0] + u * (r[0] - p[0]),
                            p[1] + u * (r[1] - p[1])))
        poly = out
        if len(poly) < 3:
            return 0.0
    return abs(sum(poly[i][0] * poly[(i + 1) % len(poly)][1]
                   - poly[i][1] * poly[(i + 1) % len(poly)][0]
                   for i in range(len(poly))) / 2)


def metrics(q, switches):
    x, y, z, w = map(mp.mpf, switches)
    area_deficit = q * q * mp.diff(lambda qq: action(qq, x, y, z, w), q)
    return float(1 - area_deficit), polygon_area(float(x), float(y),
                                                  float(z), float(w))


def continue_branch(q_values, seed):
    guess = np.array(seed, dtype=float)
    rows = []
    for q in q_values:
        solved = solve_at(float(q), guess)
        if solved is None:
            break
        guess, err = solved
        area, outer = metrics(mp.mpf(float(q)), guess)
        rows.append((float(q), *guess.tolist(), area, outer, err))
    return rows


def main():
    q0 = 0.04
    seeds = [
        [0.167942, 0.025777, 0.299574, 0.915869],
        [0.150240, 0.019530, 0.262140, 0.944150],
    ]
    all_rows = []
    for seed in seeds:
        all_rows.extend(continue_branch(np.linspace(q0, 0.001, 79), seed))
        all_rows.extend(continue_branch(np.linspace(q0, 0.060, 81), seed))
    if not all_rows:
        raise SystemExit("no stationary roots reconstructed")
    max_area = max(row[5] for row in all_rows)
    max_outer = max(row[6] for row in all_rows)
    max_q = max(row[0] for row in all_rows)
    print(f"roots={len(all_rows)} max_q_sampled={max_q:.6f}")
    print(f"max_body_area_sampled={max_area:.12f} threshold={1/30:.12f}")
    print(f"max_support_polygon_area_sampled={max_outer:.12f}")
    print("scope: reflection-symmetric FNNN stationary roots only")
    print("status: exploratory numerical continuation, not a completeness proof")
    if not (max_area < 1 / 30 and max_outer < 1 / 30):
        raise SystemExit("sampled one-far branch reached the 1/30 threshold")
    if max_q >= 0.060:
        raise SystemExit("continuation unexpectedly reached q >= 0.06")
    if any(row[-1] > 2e-8 for row in all_rows):
        raise SystemExit("stationary residual tolerance exceeded")


if __name__ == "__main__":
    main()
