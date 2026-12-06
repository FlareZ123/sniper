#!/usr/bin/env python3
"""Exact rational checks for the weighted power-chord triangle formula.

These check phase selection, mass and moment identities, and the spectral
lower-bound witnesses. They supplement the analytic proof, not replace it.
"""
from fractions import Fraction as Q
from random import Random

rng = Random(271206)

def sample():
    return Q(rng.randrange(1, 21), rng.randrange(1, 8))

phases = {"spectral": 0, "A-moment": 0, "B-moment": 0, "infinite": 0}
for _ in range(100_000):
    alpha, beta, a, b, pstar = [sample() for _ in range(5)]
    mass = sample()
    A = mass * alpha * (alpha + 1) / (alpha + beta + 1)
    B = mass * alpha * beta / (alpha + beta + 1)
    C = mass * beta * (beta + 1) / (alpha + beta + 1)
    # Choose positive references making the spectral root exactly rational.
    Lstar = sample()
    U = (A + pstar * B) / Lstar
    V = (C + B / pstar) / Lstar
    assert (Lstar * U - A) * (Lstar * V - C) == B * B
    assert Lstar * (U + V * pstar**2) == A + 2 * B * pstar + C * pstar**2
    finite = alpha / a + beta / b >= 1
    pmin = max(Q(0), (a-alpha)/beta)
    pmax = alpha/(b-beta) if b > beta else None
    assert finite == (pmax is None or pmin <= pmax)
    if not finite:
        assert alpha + beta*a/b-a < 0
        phases["infinite"] += 1
        continue
    if pstar < pmin:
        p = pmin
        phase = "A-moment"
    elif pmax is not None and pstar > pmax:
        p = pmax
        phase = "B-moment"
    else:
        p = pstar
        phase = "spectral"
    phases[phase] += 1
    ea, eb = alpha+p*beta, beta+alpha/p
    assert ea >= a and eb >= b
    KA, KB = A+p*B, C+B/p
    assert KA/ea + KB/eb == mass
    assert KA/(ea+1) == mass*alpha/(alpha+beta+1)
    assert KB/(eb+1) == mass*beta/(alpha+beta+1)
    cap = max(KA/U, KB/V)
    lowerA = mass*alpha*(a+1)/((alpha+beta+1)*U)
    lowerB = mass*beta*(b+1)/((alpha+beta+1)*V)
    assert cap == max(Lstar, lowerA, lowerB)
    assert cap == {"spectral": Lstar, "A-moment": lowerA,
                   "B-moment": lowerB}[phase]
assert all(phases.values())
print("exact rational parameter checks:", sum(phases.values()), phases)
