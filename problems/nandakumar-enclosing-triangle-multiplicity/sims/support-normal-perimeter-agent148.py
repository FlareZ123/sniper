#!/usr/bin/env python3
"""Numerical support-normal search for one-flush enclosing triangles.

This is exploratory, not a certificate.  For a CCW quadrilateral, fix one
outward normal to a polygon edge and optimize the other two triangle normals.
If the successive half-gaps are alpha,beta,gamma in (0,pi/2), then
tan(alpha)*tan(beta)*tan(gamma)=tan(alpha)+tan(beta)+tan(gamma).
Writing x=tan(alpha), y=tan(beta), z=(x+y)/(x*y-1) enforces this constraint.

For support numbers h0,h1,h2, the triangle perimeter is
  h0*(x+z) + h1*(x+y) + h2*(y+z).
The support function is evaluated exactly over the four vertices; the
nonsmooth active-vertex changes are handled by differential evolution.
"""
from __future__ import annotations

import argparse
import json
import math
import numpy as np
from scipy.optimize import differential_evolution


def ccw_vertices(vertices: list[list[float]]) -> np.ndarray:
    v = np.asarray(vertices, dtype=float)
    if v.shape != (4, 2):
        raise ValueError("expected four planar vertices")
    area2 = float(sum(
        v[i, 0] * v[(i + 1) % 4, 1] - v[(i + 1) % 4, 0] * v[i, 1]
        for i in range(4)
    ))
    if abs(area2) < 1e-10:
        raise ValueError("degenerate quadrilateral")
    if area2 < 0:
        v = v[::-1]
    edges = np.roll(v, -1, axis=0) - v
    turns = np.array([
        np.cross(edges[i], edges[(i + 1) % 4]) for i in range(4)
    ])
    if np.min(turns) <= 1e-10:
        raise ValueError("quadrilateral must be strictly convex")
    return v


def one_flush_costs(vertices: list[list[float]], seed: int = 0,
                    maxiter: int = 400) -> list[dict]:
    """Return numerical minimum perimeters for the four fixed-base branches."""
    v = ccw_vertices(vertices)
    v = v - v.mean(axis=0)
    edges = np.roll(v, -1, axis=0) - v
    normals = np.column_stack((edges[:, 1], -edges[:, 0]))
    normals /= np.linalg.norm(normals, axis=1)[:, None]
    phi = np.arctan2(normals[:, 1], normals[:, 0])

    def support(angle: float) -> tuple[float, int]:
        n = np.array([math.cos(angle), math.sin(angle)])
        dots = v @ n
        idx = int(np.argmax(dots))
        return float(dots[idx]), idx

    output = []
    for i, base_angle in enumerate(phi):
        h0, j0 = support(float(base_angle))

        def objective(log_xy: np.ndarray) -> float:
            p, q = map(float, log_xy)
            if p + q <= 1e-9:
                return 1e6 + 1e5 * (1e-9 - p - q)
            x, y = math.exp(p), math.exp(q)
            z = (x + y) / (x * y - 1.0)
            alpha, beta = math.atan(x), math.atan(y)
            h1, _ = support(float(base_angle + 2.0 * alpha))
            h2, _ = support(float(base_angle + 2.0 * alpha + 2.0 * beta))
            return h0 * (x + z) + h1 * (x + y) + h2 * (y + z)

        result = differential_evolution(
            objective, [(-7.0, 7.0), (-7.0, 7.0)],
            seed=seed + i, popsize=18, maxiter=maxiter,
            tol=1e-9, polish=True, workers=1
        )
        p, q = map(float, result.x)
        x, y = math.exp(p), math.exp(q)
        z = (x + y) / (x * y - 1.0)
        alpha, beta, gamma = math.atan(x), math.atan(y), math.atan(z)
        angles = [
            float(base_angle),
            float(base_angle + 2.0 * alpha),
            float(base_angle + 2.0 * alpha + 2.0 * beta)
        ]
        supports = [support(a) for a in angles]
        output.append({
            "base_edge": i,
            "perimeter": float(result.fun),
            "half_gap_degrees": [math.degrees(alpha), math.degrees(beta),
                                 math.degrees(gamma)],
            "tan_half_gaps": [x, y, z],
            "active_vertices": [j0, supports[1][1], supports[2][1]],
            "success": bool(result.success),
            "optimizer_message": str(result.message)
        })
    return output


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("vertices", help="JSON array of four [x,y] pairs")
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--maxiter", type=int, default=400)
    args = parser.parse_args()
    vertices = json.loads(args.vertices)
    print(json.dumps(one_flush_costs(vertices, args.seed, args.maxiter),
                     indent=2))


if __name__ == "__main__":
    main()
