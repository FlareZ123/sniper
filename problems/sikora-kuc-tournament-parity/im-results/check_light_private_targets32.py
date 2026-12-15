#!/usr/bin/env python3
"""Exact finite checks for the private-target minority-mass budget."""
from fractions import Fraction
from itertools import product
import random

def check_instance(core_signs, core_weights, representative, target_weights, m, R):
    total_core = sum(map(sum, core_weights))
    total_target = sum(target_weights)
    light = [Fraction(0) for _ in target_weights]
    row_discrepancies = []
    for i, labels in enumerate(core_signs):
        wi = core_weights[i]
        rep = labels[representative[i]]
        row_discrepancies.extend(
            sum((Fraction(target_weights[y], total_target)
                 for y, sign in enumerate(row) if sign != rep[y]), Fraction(0))
            for row in labels)
        for y in range(len(target_weights)):
            plus = sum(wi[z] for z, row in enumerate(labels) if row[y])
            minus = sum(wi[z] for z, row in enumerate(labels) if not row[y])
            minority = min(plus, minus)
            disagree = minus if rep[y] else plus
            assert minority <= disagree
            light[y] += Fraction(m * minority, total_core)
    assert all(d <= Fraction(R, m) for d in row_discrepancies)
    light_mean = sum((Fraction(target_weights[y], total_target) * light[y]
                      for y in range(len(target_weights))), Fraction(0))
    assert light_mean <= R
    for B in range(1, R + 2):
        heavy_mass = sum((Fraction(target_weights[y], total_target)
                          for y in range(len(target_weights)) if light[y] > B),
                         Fraction(0))
        assert B * heavy_mass <= light_mean
    return light_mean

def exhaustive_small():
    cases = 0
    for nlabels in range(1, 4):
        for ntargets in range(1, 4):
            for bits in product((False, True), repeat=nlabels * ntargets):
                rows = [list(bits[z * ntargets:(z + 1) * ntargets])
                        for z in range(nlabels)]
                for rep in range(nlabels):
                    check_instance([rows], [[1] * nlabels], [rep],
                                   [1] * ntargets, m=3, R=3)
                    cases += 1
    return cases

def random_weighted():
    rng = random.Random(32061215)
    cases = 0
    for _ in range(20000):
        ncores, ntargets = rng.randint(1, 8), rng.randint(1, 12)
        signs, weights, reps = [], [], []
        for _i in range(ncores):
            nlabels = rng.randint(1, 8)
            w = [rng.randint(1, 7) for _ in range(nlabels)]
            rows = [[bool(rng.getrandbits(1)) for _ in range(ntargets)]
                    for _ in range(nlabels)]
            signs.append(rows); weights.append(w); reps.append(rng.randrange(nlabels))
        target_weights = [rng.randint(1, 9) for _ in range(ntargets)]
        m, Q = rng.randint(3, 31), sum(target_weights)
        rowmax = max(sum(target_weights[y] for y, sign in enumerate(row)
                         if sign != signs[i][reps[i]][y])
                     for i, core in enumerate(signs) for row in core)
        R = (m * rowmax + Q - 1) // Q
        check_instance(signs, weights, reps, target_weights, m, R)
        cases += 1
    return cases

if __name__ == "__main__":
    print(f"PASS exhaustive={exhaustive_small()} weighted_random={random_weighted()} seed=32061215")
