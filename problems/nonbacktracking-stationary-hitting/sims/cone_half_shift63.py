#!/usr/bin/env python3
"""Exact all-z >= 5062 half-density ray gate; standard library only."""

from fractions import Fraction as Q
from cone_signed_separator63 import RF, shift, exact_family_identity


def shifted_scalar():
    z = RF((0, 1))
    X = 4 * z + 4
    a = 2 * z - 1
    d, e = 6 * z, 3 * z
    t, w, v, h = 1 / (2 * X), 1 / d, 1 / e, RF(1, 2)
    eta = 1 / (h * d + (1 - h) * e)
    Gi, ci, c = 1 / (1 - t - w), 1 / (1 - 2 * w), 1 / (1 - w - v)
    L = Gi + X * ci + a * c
    D = (1 - t - w) * (w + t - 2 * t * eta / (1 + eta))
    U = (1 - 2 * t) * t / (1 + eta) + (w - t) ** 2
    row_sum = (1 - t - w) * (h + (1 - h) * w / (1 - t))
    A = row_sum - X * U
    ds = 1 / L - A
    s0 = D - U - A - 3 * ci / L ** 2
    s1 = s0 - (1 - 2 / X) * ds
    B0 = 216 * z ** 3 + 309 * z ** 2 + 73 * z - 32
    P = (-28672, 4064, 847892, 1303477, -5390887,
         -20533378, -28491955, -18085893, -2746044, 2436480, 933120)
    den = 36 * z ** 2 * (z + 1) ** 2 * (8 * z + 7) * (9 * z + 2) * B0 ** 2
    assert (2 * s1 - s0).same(RF(P) / den)
    assert shift(P, 3) == (
        19332296576, 136801400336, 278543129555, 288149581786,
        180630441593, 73903610327, 20298009044, 3728737371,
        440952516, 30430080, 933120)
    assert all(c > 0 for c in shift(P, 3))
    print("PASS: exact tau=2s1-s0 > 0 for all z >= 3")


def radial_cutoff():
    q = (10000, 9175, 7628, 5913, 4329, 3008, 1983,
         1236, 720, 384, 180, 68, 16)
    n = (1,) + tuple(3 * 2 ** (j - 1) for j in range(1, len(q)))
    N = sum(a * x * x for a, x in zip(n, q))
    S = sum(a * x for a, x in zip(n, q))
    A = 2 * sum(n[j] * q[j - 1] * q[j] for j in range(1, len(q)))
    E = 3 * N - A
    assert (N, S, A, E) == (3053969239, 1985281, 8447071968, 714835749)
    assert N - 4 * E == 194626243 > 0
    cutoff = Q(S * S, N - 4 * E)
    assert cutoff == Q(3941340648961, 194626243)
    assert 4 * 5061 + 4 <= cutoff < 4 * 5062 + 4
    assert Q(E) / (3 * (N - Q(S * S, 4 * 5062 + 4))) < Q(1, 12)
    print("PASS: exact positive radial gate excludes every z >= 5062")
    print("Exact X cutoff:", cutoff)


if __name__ == "__main__":
    exact_family_identity()
    shifted_scalar()
    radial_cutoff()
