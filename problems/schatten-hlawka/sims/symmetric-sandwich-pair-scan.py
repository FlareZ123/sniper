#!/usr/bin/env python3
"""Exploratory scan for the symmetric sandwich pair-alignment estimate.

Requires NumPy only. This is a counterexample search, not a proof of a
dimension-free bound. It checks K,H <= T by construction.
"""
from __future__ import annotations

import numpy as np


def psd_power(a: np.ndarray, exponent: float) -> np.ndarray:
    values, vectors = np.linalg.eigh((a + a.T) / 2)
    if exponent < 0 and np.min(values) <= 0:
        raise ValueError("negative power requires positive definiteness")
    powered = np.maximum(values, 0.0) ** exponent
    return (vectors * powered) @ vectors.T


def quadratic_q(tmat: np.ndarray, e: np.ndarray) -> float:
    values, vectors = np.linalg.eigh(tmat)
    coordinates = vectors.T @ e @ vectors
    denominator = values[:, None] + values[None, :]
    return float(np.sum(coordinates**2 / denominator))


def symmetric_filter(k: np.ndarray, tmat: np.ndarray, regularizer: float) -> np.ndarray:
    return (
        np.sqrt(1.0 + regularizer)
        * psd_power(k, 0.5)
        @ psd_power(k + regularizer * tmat, -0.5)
        @ psd_power(k, 0.5)
    )


def random_contraction(rng: np.random.Generator, n: int) -> np.ndarray:
    z = rng.normal(size=(n, n))
    vectors, _ = np.linalg.qr(z)
    eigenvalues = rng.random(n)
    return (vectors * eigenvalues) @ vectors.T


def run(seed: int = 20261130, samples: int = 1000) -> None:
    rng = np.random.default_rng(seed)
    for n in (2, 3, 5, 8):
        for regularizer in (1e-2, 1e-4, 1e-6):
            best = (-1.0, None)
            for _ in range(samples):
                z = rng.normal(size=(n, n))
                floor = 10.0 ** rng.uniform(-6.0, -2.0)
                tmat = z @ z.T + floor * np.eye(n)
                tmat /= np.linalg.eigvalsh(tmat)[-1]
                root_t = psd_power(tmat, 0.5)
                c = random_contraction(rng, n)
                d = random_contraction(rng, n)
                scale = regularizer if rng.random() < 0.7 else 1.0
                k = scale * root_t @ c @ root_t
                h = scale * root_t @ d @ root_t
                e = k - h
                q = quadratic_q(tmat, e)
                if q <= 1e-28:
                    continue
                fk = symmetric_filter(k, tmat, regularizer)
                fh = symmetric_filter(h, tmat, regularizer)
                ratio = regularizer * np.linalg.norm(fk - fh, "fro") ** 2 / q
                if ratio > best[0]:
                    best = (float(ratio), (floor, scale))
            print(f"n={n} t={regularizer:g} max_ratio={best[0]:.8g} params={best[1]}")


if __name__ == "__main__":
    run()
