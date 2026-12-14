#!/usr/bin/env python3
"""Exploratory root finder for four equal fixed-edge perimeter minima.

This solves eight fixed-contact stationarity equations plus three equal-cost
equations. It is not an exhaustive root enumeration or proof. For the
nonsmooth global minima, see support_normal_perimeter_agent148.py.
"""
from __future__ import annotations

import argparse
import json
import math
import numpy as np
from scipy.optimize import least_squares

from support_normal_perimeter_agent148 import ccw_vertices, one_flush_costs


def normalized_shape(vertices: list[list[float]]) -> tuple[np.ndarray, float]:
    v = ccw_vertices(vertices)
    origin = v[0]
    edge = v[1] - origin
    scale = float(np.linalg.norm(edge))
    angle = math.atan2(edge[1], edge[0])
    c, s = math.cos(angle), math.sin(angle)
    rot = np.array([[c, s], [-s, c]]) / scale
    q = (v - origin) @ rot.T
    return q, float(q[2, 0])


def geometry(shape: np.ndarray, xfix: float) -> np.ndarray | None:
    y, u, v = map(float, shape[:3])
    raw = np.array([[0.0, 0.0], [1.0, 0.0], [xfix, y], [u, v]])
    area2 = sum(
        raw[i, 0] * raw[(i + 1) % 4, 1]
        - raw[(i + 1) % 4, 0] * raw[i, 1] for i in range(4)
    )
    if area2 <= 1e-8:
        return None
    edges = np.roll(raw, -1, axis=0) - raw
    turns = [np.cross(edges[i], edges[(i + 1) % 4]) for i in range(4)]
    if min(turns) <= 1e-8:
        return None
    return raw - raw.mean(axis=0)


def branch_data(v: np.ndarray, i: int, p: float, r: float):
    e = v[(i + 1) % 4] - v[i]
    n0 = np.array([e[1], -e[0]]) / np.linalg.norm(e)
    phi = math.atan2(n0[1], n0[0])
    x, y = math.exp(p), math.exp(r - p)
    if r <= 0:
        raise ValueError("tan(alpha)tan(beta) must exceed one")
    z = (x + y) / (math.exp(r) - 1.0)
    alpha, beta = math.atan(x), math.atan(y)
    n1 = np.array([math.cos(phi + 2 * alpha), math.sin(phi + 2 * alpha)])
    n2 = np.array([math.cos(phi + 2 * alpha + 2 * beta),
                   math.sin(phi + 2 * alpha + 2 * beta)])
    t1 = np.array([-n1[1], n1[0]])
    t2 = np.array([-n2[1], n2[0]])
    h0 = float(n0 @ v[i])
    h1 = float(n1 @ v[(i + 2) % 4])
    h2 = float(n2 @ v[(i + 3) % 4])
    sx, sy, sz = 1 + x*x, 1 + y*y, 1 + z*z
    value = h0*(x+z) + h1*(x+y) + h2*(y+z)
    h1p = 2 * float(v[(i + 2) % 4] @ t1)
    h2p = 2 * float(v[(i + 3) % 4] @ t2)
    da = h0*(sx-sz) + h1p*(x+y) + h1*sx + h2p*(y+z) - h2*sz
    db = -h0*sz + h1*sy + h2p*(y+z) + h2*(sy-sz)
    d1 = v @ n1
    d2 = v @ n2
    supported = (
        d1[(i + 2) % 4] >= max(d1) - 1e-7
        and d2[(i + 3) % 4] >= max(d2) - 1e-7
    )
    return value, da, db, supported


def residual(z: np.ndarray, xfix: float) -> np.ndarray:
    v = geometry(z[:3], xfix)
    if v is None:
        return np.full(11, 1e3)
    values = []
    for i in range(4):
        p, r = z[3 + 2*i:5 + 2*i]
        if r <= 0:
            return np.full(11, 1e3)
        values.append(branch_data(v, i, float(p), float(r)))
    costs = np.array([item[0] for item in values])
    derivatives = np.array([[item[1], item[2]] for item in values]).ravel()
    return np.r_[derivatives, costs[1:] - costs[0]]


def solve(vertices: list[list[float]], seed: int = 0) -> dict:
    q, xfix = normalized_shape(vertices)
    initial = one_flush_costs(q.tolist(), seed=seed, maxiter=300)
    z = [float(q[2, 1]), float(q[3, 0]), float(q[3, 1])]
    for item in initial:
        x, y, _ = item["tan_half_gaps"]
        z.extend([math.log(x), math.log(x*y)])
    z = np.asarray(z)
    lower = np.array([1e-4, -10.0, 1e-4] + [-8.0, 1e-5]*4)
    upper = np.array([10.0, 10.0, 10.0] + [8.0, 8.0]*4)
    fit = least_squares(
        residual, z, args=(xfix,), bounds=(lower, upper),
        max_nfev=10000, xtol=1e-12, ftol=1e-12, gtol=1e-12
    )
    v = geometry(fit.x[:3], xfix)
    branches = []
    if v is not None:
        for i in range(4):
            p, r = fit.x[3 + 2*i:5 + 2*i]
            branches.append(branch_data(v, i, float(p), float(r)))
    lengths = []
    if v is not None:
        lengths = np.linalg.norm(np.roll(v, -1, axis=0) - v, axis=1).tolist()
    return {
        "success": bool(fit.success),
        "residual_norm": float(np.linalg.norm(fit.fun)),
        "fixed_V2_x": xfix,
        "vertices_centered": None if v is None else v.tolist(),
        "side_lengths": lengths,
        "branches": [
            {"perimeter": float(b[0]), "d_alpha": float(b[1]),
             "d_beta": float(b[2]), "support_assignment_valid": bool(b[3])}
            for b in branches
        ]
    }


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("vertices", help="JSON array of four [x,y] pairs")
    ap.add_argument("--seed", type=int, default=0)
    args = ap.parse_args()
    print(json.dumps(solve(json.loads(args.vertices), args.seed), indent=2))
