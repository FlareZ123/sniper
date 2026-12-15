#!/usr/bin/env python3
"""Exploratory search for the odd bipartite star-pivot minimax.

Requires numpy and scipy. This is evidence for a conjecture, not a proof.
Normalize sum_L y_i^2 = sum_R y_i^2 = 1 and sum_i x_i y_i = 1.
The objective is max min_j sum_{i != j} y_i sqrt(x_i^2+x_j^2),
with x_i,y_i > 0 and |L|=m, |R|=m+1.
"""
import argparse
import numpy as np
from scipy.optimize import minimize


def symmetric_candidate(r: int):
    """Two-class balanced-star candidate, normalized by sum x_i*y_i=1."""
    m = (r - 1) // 2
    n = m + 1

    def difference(a):
        u = np.sqrt(a)
        return ((m - 1) * np.sqrt(2 / m) * u
                + (np.sqrt(n) - np.sqrt(m)) * np.sqrt(a + 1)
                - (n - 1) * np.sqrt(2 / n))

    lo, hi = 1.0, n / m
    for _ in range(100):
        mid = (lo + hi) / 2
        if difference(mid) < 0:
            lo = mid
        else:
            hi = mid
    a = (lo + hi) / 2
    v = 1 / (np.sqrt(m * a) + np.sqrt(n))
    u = np.sqrt(a) * v
    y_left, y_right = 1 / np.sqrt(m), 1 / np.sqrt(n)
    f_left = ((m - 1) * y_left * np.sqrt(2) * u
              + n * y_right * np.sqrt(u*u + v*v))
    f_right = ((n - 1) * y_right * np.sqrt(2) * v
               + m * y_left * np.sqrt(u*u + v*v))
    return {"diagonal_ratio": a, "pivot": f_left,
            "squared_ratio": f_left*f_left, "other_pivot": f_right}


def solve(r: int, starts: int, seed: int, spread: float):
    m = (r - 1) // 2
    best = None

    def pivot(z, j):
        x, y = z[:r], z[r:2*r]
        return sum(y[i] * np.sqrt(x[i]**2 + x[j]**2)
                   for i in range(r) if i != j)

    for k in range(starts):
        rng = np.random.default_rng(seed + k)
        x = np.exp(rng.normal(0, spread, r))
        y = np.exp(rng.normal(0, spread, r))
        y[:m] /= np.sqrt(np.dot(y[:m], y[:m]))
        y[m:] /= np.sqrt(np.dot(y[m:], y[m:]))
        x /= np.dot(x, y)
        z0 = min(pivot(np.r_[x, y, 0.0], j) for j in range(r)) * 0.9
        z = np.r_[x, y, z0]

        constraints = [
            {"type": "eq", "fun": lambda z: np.dot(z[:r], z[r:2*r]) - 1},
            {"type": "eq", "fun": lambda z: np.dot(z[r:r+m], z[r:r+m]) - 1},
            {"type": "eq", "fun": lambda z: np.dot(z[r+m:2*r], z[r+m:2*r]) - 1},
        ]
        constraints += [
            {"type": "ineq", "fun": lambda z, j=j: pivot(z, j) - z[-1]}
            for j in range(r)
        ]
        result = minimize(
            lambda z: -z[-1], z, method="SLSQP",
            bounds=[(1e-7, 20.0)] * (2*r) + [(0.0, 10.0)],
            constraints=constraints,
            options={"maxiter": 2000, "ftol": 1e-11},
        )
        if result.success and (best is None or result.x[-1] > best[0]):
            best = (result.x[-1], result.x)

    if best is None:
        return {"r": r, "success": False}
    value, z = best
    x, y = z[:r], z[r:2*r]
    return {
        "r": r, "success": True, "min_pivot": float(value),
        "squared_ratio": float(value**2),
        "x_left": x[:m].tolist(), "x_right": x[m:].tolist(),
        "y_left": y[:m].tolist(), "y_right": y[m:].tolist(),
        "pivot_values": [float(pivot(z, j)) for j in range(r)],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--r", type=int, nargs="+", default=[5, 7, 9, 11])
    parser.add_argument("--starts", type=int, default=10)
    parser.add_argument("--seed", type=int, default=11029)
    parser.add_argument("--spread", type=float, default=0.35)
    args = parser.parse_args()
    for r in args.r:
        if r < 5 or r % 2 == 0:
            raise SystemExit("r must be odd and at least 5")
        print({"candidate": symmetric_candidate(r),
               "search": solve(r, args.starts, args.seed + 100*r, args.spread)})


if __name__ == "__main__":
    main()
