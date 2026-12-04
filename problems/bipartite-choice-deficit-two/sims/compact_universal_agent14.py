#!/usr/bin/env python3
"""Exact universal five-list compact certificate: W > 6/13.

Agent14, 2026-12-04. Standard library only. All supports have size at most
three and no two positive supports cover all five rows. This permits one
S5-invariant compatible-moment proof, without the six-domain case split.
The saved proposal is checked only by exact integer arithmetic.
"""
import argparse
from collections import defaultdict
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, permutations
import json
from pathlib import Path


def union(items):
    out = 0
    for x in items:
        out |= x
    return out


def covers(supports, target):
    """Independent exhaustive-subset minimal-cover polynomial."""
    relevant = tuple(s for s in supports if s & target)
    terms = []
    for k in range(1, target.bit_count()+1):
        for selected in combinations(relevant, k):
            covered = repeated = 0
            for s in selected:
                repeated |= covered & s
                covered |= s
            if covered & target == target and all(s & target & ~repeated for s in selected):
                terms.append(selected)
    return {m: 1 for m in sorted(terms)}


def add(*terms):
    result = defaultdict(int)
    for coefficient, poly in terms:
        for m, value in poly.items():
            result[m] += coefficient*value
    return {m: c for m, c in sorted(result.items()) if c}


def multiply(p, q):
    result = defaultdict(int)
    for m, c in p.items():
        for n, d in q.items():
            result[tuple(sorted(m+n))] += c*d
    return {m: c for m, c in sorted(result.items()) if c}


def certificate_system():
    degree = 5
    supports = tuple(s for s in range(1, 32) if s.bit_count() <= 3)
    group = [{s: union(1 << pi[i] for i in range(5) if s >> i & 1)
              for s in supports} for pi in permutations(range(5))]
    orbit, representatives = {}, []
    for d in range(degree+1):
        for m in combinations_with_replacement(supports, d):
            if any(s | t == 31 for s, t in combinations(m, 2)) or m in orbit:
                continue
            index = len(representatives)
            representatives.append(m)
            for g in group:
                orbit[tuple(sorted(g[s] for s in m))] = index

    def row(poly, multiplier=()):
        result = defaultdict(int)
        for m, c in poly.items():
            index = orbit.get(tuple(sorted(multiplier+m)))
            if index is not None:
                result[index] += c
        return tuple(sorted((i, c) for i, c in result.items() if c))

    one = {(): 1}
    equations = [add((1, {(s,): 1 for s in supports if s >> i & 1}), (-1, one))
                 for i in range(5)]
    inequalities = []
    for target in range(1, 32):
        if target.bit_count() == 2:
            inequalities.append(add((4, covers(supports, target)), (-3, one)))
        if target.bit_count() == 3:
            triple = add((16, covers(supports, target)), (-11, one))
            # A positive support T covering the complement of target forces
            # its common target-support mass to zero.
            for T in supports:
                if T | target == 31:
                    inequalities.append(multiply({(T,): 1}, triple))
            # Remove common mass z; every remaining cover has degree <=3.
            # 16 W_target >= 16z + 11(1-z)^3.
            lower = {(): 11, (target,): -17,
                     (target, target): 33, (target, target, target): -11}
            inequalities.append(add((16, covers(supports, target)), (-1, lower)))
    for s in supports:
        inequalities.append({(s, s): 4, (s,): -4, (): 1})
    for s, t in combinations(supports, 2):
        inequalities.append({(s, s): 1, (t, t): 1, (s, t): -2})
    for s, t in combinations(supports, 2):
        inequalities.append({(s, s): 4, (t, t): 4, (s, t): 8,
                             (s,): -4, (t,): -4, (): 1})
    singletons = {(s,): 1 for s in supports if s.bit_count() == 1}
    linear = add((1, singletons), (-1, one))
    inequalities.append(multiply(linear, linear))
    linear = {(): 3} | {(s,): (1 if s.bit_count() == 3 else -1) for s in supports}
    inequalities.append(multiply(linear, linear))

    def lift(polynomials):
        result = {}
        for poly in polynomials:
            d = max(map(len, poly))
            for m in representatives:
                if len(m)+d > degree:
                    break
                r = row(poly, m)
                if r:
                    result[r] = None
        return list(result)

    E = [((0, 1),)] + lift(equations)
    I = lift(inequalities)
    objective = [0]*len(representatives)
    for i, c in row(covers(supports, 31)):
        objective[i] = c
    assert (len(objective), len(E), len(I)) == (1196, 1110, 14386)
    return objective, E, I


def verify(data, certificate):
    objective, equations, inequalities = data
    assert isinstance(certificate, list) and len(certificate) == 3
    denominator, q, h = certificate
    assert type(denominator) is int and denominator > 0
    residual = [denominator*c for c in objective]
    constant = 0
    for rows, multipliers, nonnegative in ((equations, q, False), (inequalities, h, True)):
        assert len({i for i, c in multipliers}) == len(multipliers)
        for i, c in multipliers:
            assert type(i) is int and type(c) is int and 0 <= i < len(rows)
            assert not nonnegative or c >= 0
            if rows is equations and i == 0:
                constant = c
            for j, value in rows[i]:
                residual[j] -= c*value
    return Fraction(constant+sum(min(c, 0) for c in residual), denominator)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--certificate', type=Path,
                   default=Path(__file__).resolve().parent.parent/'certs/compact-universal-agent14.json')
    args = p.parse_args()
    certificate = json.loads(args.certificate.read_text())
    data = certificate_system()
    bound = verify(data, certificate)
    assert bound == Fraction(4615727, 10000000), bound
    assert bound > Fraction(6, 13)
    print('PASS universal compact system: 1196 orbit variables, 1110 equations, 14386 inequalities')
    print('PASS exact residual lower bound:', bound)
    print('PASS five-row normalized minimal-cover weight > 6/13')


if __name__ == '__main__':
    main()
