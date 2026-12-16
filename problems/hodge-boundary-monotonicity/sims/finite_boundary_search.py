#!/usr/bin/env python3
"""Finite exploratory search for ||d_{k+1}|| <= ||d_k||.

Families of top-dimensional simplices are downward-closed to form complexes.
This is discovery evidence only, not a proof. Requires NumPy.
"""
from __future__ import annotations
import itertools
import random
import numpy as np


def boundary(columns, k):
    rows = sorted({face for simplex in columns
                   for face in itertools.combinations(simplex, k)})
    row_index = {face: i for i, face in enumerate(rows)}
    matrix = np.zeros((len(rows), len(columns)), dtype=np.int8)
    for j, simplex in enumerate(columns):
        for i in range(len(simplex)):
            face = simplex[:i] + simplex[i + 1:]
            matrix[row_index[face], j] = -1 if i % 2 else 1
    return matrix


def compare(top_faces, k):
    d_hi = boundary(top_faces, k + 1)
    k_faces = sorted({face for simplex in top_faces
                      for face in itertools.combinations(simplex, k + 1)})
    d_lo = boundary(k_faces, k)
    hi = float(np.linalg.eigvalsh(d_hi.T @ d_hi)[-1])
    lo = float(np.linalg.eigvalsh(d_lo.T @ d_lo)[-1])
    return hi, lo


def graph_check(n, edge_set):
    edges = sorted(edge_set)
    edge_index = {e: i for i, e in enumerate(edges)}
    triangles = [t for t in itertools.combinations(range(n), 3)
                 if all(tuple(sorted(e)) in edge_set
                        for e in itertools.combinations(t, 2))]
    if triangles:
        d2 = np.zeros((len(edges), len(triangles)), dtype=np.int8)
        for j, (a, b, c) in enumerate(triangles):
            d2[edge_index[(b, c)], j] = 1
            d2[edge_index[(a, c)], j] = -1
            d2[edge_index[(a, b)], j] = 1
        up = float(np.linalg.eigvalsh(d2.T @ d2)[-1])
    else:
        up = 0.0
    lap = np.zeros((n, n), dtype=np.int16)
    for a, b in edges:
        lap[a, a] += 1
        lap[b, b] += 1
        lap[a, b] -= 1
        lap[b, a] -= 1
    down = float(np.linalg.eigvalsh(lap)[-1])
    return up, down


def main():
    rng = random.Random(20261214)
    for k, n in [(1, 4), (1, 5), (1, 6),
                 (2, 5), (2, 6), (2, 7),
                 (3, 6), (3, 7), (3, 8)]:
        universe = list(itertools.combinations(range(n), k + 2))
        exhaustive = len(universe) <= 10
        masks = (range(1, 1 << len(universe)) if exhaustive else
                 (rng.getrandbits(len(universe)) for _ in range(5000)))
        worst = (-float('inf'), None, None, None)
        checked = 0
        for mask in masks:
            family = [s for j, s in enumerate(universe) if (mask >> j) & 1]
            hi, lo = compare(family, k)
            diff = hi - lo
            checked += 1
            if diff > worst[0]:
                worst = (diff, hi, lo, len(family))
            if diff > 1e-8:
                print(f"COUNTEREXAMPLE k={k} n={n} hi={hi} lo={lo} "
                      f"faces={family}")
                return 1
        mode = "exhaustive" if exhaustive else "seeded-random"
        print(f"k={k} n={n} cases={checked} mode={mode} "
              f"max(hi-lo)={worst[0]:.3e} at eigenvalues "
              f"({worst[1]:.12g}, {worst[2]:.12g}), "
              f"top_faces={worst[3]}")

    for n in (7, 8, 9):
        worst = (-float('inf'), None, None, None)
        for _ in range(1500):
            p = rng.choice((.1, .2, .3, .4, .5, .6, .7, .8, .9))
            edges = {e for e in itertools.combinations(range(n), 2)
                     if rng.random() < p}
            up, down = graph_check(n, edges)
            diff = up - down
            triangles = sum(all(tuple(sorted(e)) in edges
                                for e in itertools.combinations(t, 2))
                            for t in itertools.combinations(range(n), 3))
            if diff > worst[0]:
                worst = (diff, up, down, (p, len(edges), triangles))
            if diff > 1e-8:
                print(f"GRAPH COUNTEREXAMPLE n={n} p={p} up={up} "
                      f"down={down} edges={sorted(edges)}")
                return 1
        print(f"graph n={n} cases=1500 mode=seeded-random "
              f"max(up-down)={worst[0]:.3e} at eigenvalues "
              f"({worst[1]:.12g}, {worst[2]:.12g}), "
              f"(p,edges,triangles)={worst[3]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
