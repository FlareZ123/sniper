#!/usr/bin/env python3
"""Exact sharp partial-center envelope, including marked pair colors.

Agent14, 2026-12-04. Standard library only. Proves
v >= 3a/4-a^2/3+7a^3/108 for three full triangle rows with no common color,
and a partial fourth row of mass 0<=a<=1, with no genuine private color.
Uses the analytic marked-singleton variance lemma stated in the proof.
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
    terms = []
    relevant = tuple(s for s in supports if s & target)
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
    out = defaultdict(int)
    for coefficient, poly in terms:
        for m, c in poly.items():
            out[m] += coefficient*c
    return {m: c for m, c in sorted(out.items()) if c}


def multiply(p, q):
    out = defaultdict(int)
    for m, c in p.items():
        for n, d in q.items():
            out[tuple(sorted(m+n))] += c*d
    return {m: c for m, c in sorted(out.items()) if c}


def certificate_system():
    # Bits 0,1,2 are the full triangle; bit 3 is the partial center.
    # The variable at mask8 is only slack 1-a, not an actual color support.
    supports = (1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14)
    actual = tuple(s for s in supports if s != 8)
    group = [{s: (s & 8) | union(1 << pi[i] for i in range(3) if s >> i & 1)
              for s in supports} for pi in permutations(range(3))]
    orbit, reps = {}, []
    for degree in range(5):
        for m in combinations_with_replacement(supports, degree):
            if m not in orbit:
                index = len(reps)
                reps.append(m)
                for g in group:
                    orbit[tuple(sorted(g[s] for s in m))] = index

    def row(poly, multiplier=()):
        out = defaultdict(int)
        for m, c in poly.items():
            out[orbit[tuple(sorted(multiplier+m))]] += c
        return tuple(sorted((i, c) for i, c in out.items() if c))

    one = {(): 1}
    equations = [add((1, {(s,): 1 for s in supports if s >> i & 1}), (-1, one))
                 for i in range(4)]
    inequalities = [add((4, covers(actual, J)), (-3, one)) for J in (3, 5, 6)]
    inequalities.append(add((16, covers(actual, 7)), (-11, one)))

    # Unmark all marked-pair colors. This leaves marked singletons b_i and
    # opposite pair masses Q_i=r_i+p_i in a valid three-full-row family.
    bs = [{(9,): 1}, {(10,): 1}, {(12,): 1}]
    qs = [{(6,): 1, (14,): 1}, {(5,): 1, (13,): 1}, {(3,): 1, (11,): 1}]
    B = add(*[(1, b) for b in bs])
    B2 = multiply(B, B)
    B3 = multiply(B, B2)
    avoid = one
    for b in bs:
        avoid = multiply(avoid, add((1, one), (-1, b)))
    v0 = add((1, one), (-1, avoid),
             *[(1, multiply(b, add((1, multiply(q, q)), (-1, q))))
               for b, q in zip(bs, qs)])
    e2 = add(*[(1, multiply(bs[i], bs[j])) for i, j in combinations(range(3), 2)])
    variance = add((1, B2), (-3, e2))
    factor = add((36, one), (-28, B))
    # Analytic premise: v0 >= V1(B)+(1-7B/9)*(B^2/3-e2(b)).
    inequalities.append(add((108, v0), (-81, B), (36, B2), (-7, B3),
                            (-1, multiply(factor, variance))))
    for s in supports:
        inequalities.append({(s, s): 4, (s,): -4, (): 1})
    for s, t in combinations(supports, 2):
        inequalities.append({(s, s): 1, (t, t): 1, (s, t): -2})
        inequalities.append({(s, s): 4, (t, t): 4, (s, t): 8,
                             (s,): -4, (t,): -4, (): 1})

    def lift(polynomials):
        out = {}
        for poly in polynomials:
            degree = max(map(len, poly))
            for m in reps:
                if len(m)+degree > 4:
                    break
                out[row(poly, m)] = None
        return list(out)

    E = [((0, 1),)] + lift(equations)
    I = lift(inequalities)
    a = {(s,): 1 for s in actual if s & 8}
    a2 = multiply(a, a)
    a3 = multiply(a, a2)
    objective = add((108, covers(actual, 15)), (-81, a), (36, a2), (-7, a3))
    f = [0]*len(reps)
    for i, c in row(objective):
        f[i] = c
    assert (len(f), len(E), len(I)) == (511, 457, 3448)
    certificate_system.representatives = tuple(reps)
    return f, E, I


def verify(data, certificate):
    objective, equations, inequalities = data
    assert isinstance(certificate, list) and len(certificate) == 3
    denominator, q, h = certificate
    assert type(denominator) is int and denominator > 0
    residual = [denominator*c for c in objective]
    for rows, multipliers, nonnegative in ((equations, q, False), (inequalities, h, True)):
        assert len({i for i, c in multipliers}) == len(multipliers)
        for i, c in multipliers:
            assert type(i) is int and type(c) is int and 0 <= i < len(rows)
            assert not nonnegative or c >= 0
            if rows is equations and i == 0:
                assert c == 0
            for j, value in rows[i]:
                residual[j] -= c*value
    # An exact nonnegative identity, not a floating-point or negative-error bound.
    assert min(residual) >= 0, min(residual)
    # These four positive orbit coefficients force the sharp equality profile.
    for witness in ((11, 11, 13, 13), (9, 14, 14), (3, 12, 13), (1, 10, 10, 10)):
        assert residual[certificate_system.representatives.index(witness)] > 0
    return sum(c > 0 for c in residual)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--certificate', type=Path,
                   default=Path(__file__).resolve().parent.parent/'certs/partial-center-sharp-agent14.json')
    args = p.parse_args()
    data = certificate_system()
    certificate = json.loads(args.certificate.read_text())
    positive = verify(data, certificate)
    print('PASS sharp partial-center system: 511 orbit variables, 457 equations, 3448 inequalities')
    print('PASS exact nonnegative residual identity:', positive, 'positive orbit coefficients')
    print('PASS four strictly positive residual orbits enforcing the equality profile')
    print('PASS all 0<=a<=1: v >= 3a/4-a^2/3+7a^3/108, including marked pairs')


if __name__ == '__main__':
    main()
