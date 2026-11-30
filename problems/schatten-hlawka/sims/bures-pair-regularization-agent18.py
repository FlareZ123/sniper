#!/usr/bin/env python3
"""Finite-dimensional heuristic test of the Bures pairwise relative-fidelity conjecture.

This is not a proof. It tests
    2 ||K^(1/2) F_t(K,T)||_1 >= tr(F_t(K,T)^2) + q_t(K,T)
for random positive definite T and 0 <= K <= T.
Requires NumPy only.
"""
import numpy as np

SEED = 20261202
SAMPLES = 2000
rng = np.random.default_rng(SEED)


def psd(n):
    a = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
    return a @ a.conj().T


def root(a):
    values, vectors = np.linalg.eigh((a + a.conj().T) / 2)
    return (vectors * np.sqrt(np.maximum(values, 0))) @ vectors.conj().T


def run(t_low, t_high):
    for n in (2, 3, 4, 5):
        minimum = float("inf")
        witness = None
        tested = 0
        for _ in range(SAMPLES):
            tmat = psd(n)
            tmat /= np.linalg.norm(tmat, 2)
            bmat = psd(n)
            bmat /= np.linalg.norm(bmat, 2)
            values, vectors = np.linalg.eigh(bmat)
            contraction = vectors @ np.diag(10 ** rng.uniform(-8, 0, n)) @ vectors.conj().T
            kmat = root(tmat) @ contraction @ root(tmat)
            kmat = (kmat + kmat.conj().T) / 2

            t = 10 ** rng.uniform(t_low, t_high)
            c = np.sqrt(1 + t) - np.sqrt(t)
            smat = root(kmat + t * tmat)
            rmat = np.sqrt(t) * root(tmat)
            fmat = (smat - rmat) / c
            sk = root(kmat)
            fidelity = np.linalg.svd(sk @ fmat, compute_uv=False).sum()
            f2 = np.trace(fmat @ fmat).real

            g, ug = np.linalg.eigh(kmat)
            d, ud = np.linalg.eigh(tmat)
            overlaps = np.abs(ug.conj().T @ ud) ** 2
            q = 0.0
            for i, gi in enumerate(g):
                if gi <= 1e-18:
                    continue
                for j, dj in enumerate(d):
                    z = gi / dj
                    scalar = (np.sqrt(z + t) - np.sqrt(t)) / (c * np.sqrt(z))
                    q += gi * overlaps[i, j] * scalar

            denominator = f2 + q
            if denominator <= 1e-14:
                continue
            ratio = 2 * fidelity / denominator
            tested += 1
            if ratio < minimum:
                minimum = ratio
                witness = (t, fidelity, f2, q)
        print(
            f"n={n} tested={tested} min_ratio={minimum:.12g} "
            f"margin={minimum - 1:.4g} witness={witness}"
        )


if __name__ == "__main__":
    print("t in [1e-9, 1]")
    run(-9, 0)
    print("t in [1e-3, 1]")
    run(-3, 0)
