#!/usr/bin/env python3
"""Finite-dimensional exploratory test of the partial-trace alignment target.

This is NOT a proof. It truncates one-dimensional Fock space at degree M-1,
approximates the spatial integral by a trapezoidal rule, and samples random
lattice subsets. See the accompanying result note for the exact parameters.
"""
import math
import numpy as np
from scipy.linalg import orth


def coherent(z: complex, cutoff: int) -> np.ndarray:
    """Normalized Bargmann-Fock kernel coordinates in the monomial basis."""
    v = np.empty(cutoff, dtype=complex)
    v[0] = np.exp(-0.5 * abs(z) ** 2)
    for j in range(1, cutoff):
        v[j] = v[j - 1] * z / math.sqrt(j)
    return v


def partial_trace_projection(points, cutoff: int):
    """Partial trace over the second coordinate of the span projection."""
    columns = [
        np.kron(coherent(a / math.sqrt(2), cutoff),
                coherent(b / math.sqrt(2), cutoff))
        for a, b in points
    ]
    q = orth(np.column_stack(columns))
    rank = q.shape[1]
    q = q.reshape(cutoff, cutoff, rank)
    b = np.einsum("ikr,jkr->ij", q, q.conj())
    return b, rank


def restriction_operator(eta: float, cutoff: int, c: float = 1.0):
    """Trapezoidal approximation to A_{eta,0}."""
    y = np.linspace(-7.0, 7.0, 241)
    dy = y[1] - y[0]
    vectors = np.column_stack([
        coherent((t + 1j * eta) / math.sqrt(2), cutoff) for t in y
    ])
    weights = np.exp(-c * np.sqrt(np.abs(y))) * dy
    return (vectors * weights) @ vectors.conj().T


def run():
    rng = np.random.default_rng(20261214)
    cutoff = 24
    etas = [1.0, 2.0, 3.0, 4.0]
    operators = {eta: restriction_operator(eta, cutoff) for eta in etas}
    for kappa in [1, 2, 4, 6]:
        grid = np.arange(-2 * kappa, 2 * kappa + 1) / kappa
        ratios = []
        worst = (0.0, None)
        for n in [3, 6, 9, 12, 16]:
            for _ in range(20):
                indices = rng.choice(len(grid) ** 2, size=n, replace=False)
                points = [
                    (grid[i // len(grid)], grid[i % len(grid)])
                    for i in indices
                ]
                b, rank = partial_trace_projection(points, cutoff)
                for eta, operator in operators.items():
                    value = float(np.real(np.trace(b @ operator)))
                    ratio = value * (1 + eta) / n
                    ratios.append(ratio)
                    if ratio > worst[0]:
                        worst = (ratio, (n, points, eta, value, rank))
        print(
            f"kappa={kappa}: max_ratio={worst[0]:.4f}, "
            f"median_ratio={np.median(ratios):.4f}, "
            f"sample_count={len(ratios)}, worst_case={worst[1]}"
        )


if __name__ == "__main__":
    run()
