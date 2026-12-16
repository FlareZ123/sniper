#!/usr/bin/env python3
"""Exact Agent14 companion: the five-row compact minimum.

This standard-library checker verifies the new pair-only sublevel bounds,
conditional fixed-mean identity, and equality witness. The full compact
reduction also uses the five nonempty-domain inequalities pinned in the
companion proof; those earlier certificates are not regenerated here.
"""
import argparse
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations
from math import comb
import json
from pathlib import Path


def union(items):
    z = 0
    for s in items:
        z |= s
    return z


def add(*terms):
    z = defaultdict(int)
    for c, p in terms:
        for m, v in p.items():
            z[m] += c*v
    return {m: v for m, v in sorted(z.items()) if v}


def multiply(p, q):
    z = defaultdict(int)
    for m, c in p.items():
        for n, d in q.items():
            z[tuple(sorted(m+n))] += c*d
    return {m: v for m, v in sorted(z.items()) if v}


def covers(supports, target):
    """Enumerate all subsets and test both coverage and a private row."""
    relevant = tuple(s for s in supports if s & target)
    result = []
    for k in range(1, target.bit_count()+1):
        for selected in combinations(relevant, k):
            covered = repeated = 0
            for s in selected:
                repeated |= covered & s
                covered |= s
            if covered & target == target and all(s & target & ~repeated for s in selected):
                result.append(selected)
    return {m: 1 for m in sorted(result)}


class System:
    def __init__(self):
        self.supports = tuple(s for s in range(1, 32) if s.bit_count() <= 2)
        self.edges = tuple(s for s in self.supports if s.bit_count() == 2)
        group = [{s: union(1 << pi[i] for i in range(5) if s >> i & 1)
                  for s in self.supports} for pi in permutations(range(5))]
        self.orbit, self.reps = {}, []
        for d in range(6):
            for m in combinations_with_replacement(self.supports, d):
                if m in self.orbit:
                    continue
                q = len(self.reps)
                self.reps.append(m)
                for g in group:
                    self.orbit[tuple(sorted(g[s] for s in m))] = q
        assert len(self.orbit) == comb(20, 5)
        assert len(self.reps) == 299
        self.one = {(): 1}
        self.U = {(s,): 1 for s in self.supports if s.bit_count() == 1}
        self.W = {J: covers(self.supports, J) for J in range(1, 32)}
        self.lo = add((2, self.U), (-1, self.one))
        self.hi = add((7, self.one), (-4, self.U))
        equations = [add((1, {(s,): 1 for s in self.supports if s >> i & 1}),
                         (-1, self.one)) for i in range(5)]
        self.E = [((0, 1),)] + self.lift(equations)
        assert len(self.E) == 318

    def row(self, p, multiplier=()):
        z = defaultdict(int)
        for m, c in p.items():
            z[self.orbit[tuple(sorted(multiplier+m))]] += c
        return tuple(sorted((i, c) for i, c in z.items() if c))

    def lift(self, polynomials):
        result = {}
        for p in polynomials:
            degree = max(map(len, p))
            for m in self.reps:
                if len(m)+degree > 5:
                    break
                r = self.row(p, m)
                if r:
                    result[r] = None
        return list(result)

    def small_target_bounds(self):
        result = []
        for J in range(1, 32):
            if J.bit_count() == 2:
                result.append(add((4, self.W[J]), (-3, self.one)))
            if J.bit_count() == 3:
                result.append(add((16, self.W[J]), (-11, self.one)))
        return result

    def sublevel(self):
        p = self.small_target_bounds()
        for s in self.supports:
            p.append({(s, s): 4, (s,): -4, (): 1})
        for s, t in combinations(self.supports, 2):
            p.append({(s, s): 1, (t, t): 1, (s, t): -2})
            p.append({(s, s): 4, (t, t): 4, (s, t): 8,
                      (s,): -4, (t,): -4, (): 1})
        linear = add((1, self.U), (-1, self.one))
        p.append(multiply(linear, linear))
        p.append(add((1857, self.one), (-4000, self.W[31])))
        rows = self.lift(p)
        assert len(rows) == 2611
        return rows

    def fixed_mean(self, cuts):
        p = [self.lo, self.hi] + self.small_target_bounds()
        for s in self.supports:
            p.append({(s, s): 4, (s,): -4, (): 1})
        for s, t in combinations(self.supports, 2):
            sq = {(s, s): 1, (t, t): 1, (s, t): -2}
            p.append(sq)
            p.append({(s, s): 4, (t, t): 4, (s, t): 8,
                      (s,): -4, (t,): -4, (): 1})
            if s.bit_count() == t.bit_count():
                p.extend([multiply(self.lo, sq), multiply(self.hi, sq)])
        for i in range(5):
            incident = {(s,): 1 for s in self.edges if s >> i & 1}
            for e in self.edges:
                linear = add((4, {(e,): 1}), (-1, incident))
                sq = multiply(linear, linear)
                p.extend([sq, multiply(self.lo, sq), multiply(self.hi, sq)])
        rows = self.lift(p)
        assert len(rows) == 3744
        e0 = self.edges[0]
        basis = [{(e,): 1, (e0,): -1} for e in self.edges[1:]]
        for m in combinations_with_replacement(self.edges, 2):
            if m != (e0, e0):
                basis.append({m: 1, (e0, e0): -1})
        assert len(basis) == 63
        localizers = [self.one, {(1,): 1}, {(3,): 1}, self.lo, self.hi]
        assert len(cuts) == 19
        for cut in cuts:
            k, coefficients = cut['g'], cut['coeffs']
            assert type(k) is int and 0 <= k < len(localizers)
            assert len(coefficients) == len(basis)
            assert all(type(v) is int for v in coefficients)
            poly = add(*[(v, q) for v, q in zip(coefficients, basis) if v])
            assert poly
            rows.append(self.row(multiply(localizers[k], multiply(poly, poly))))
        assert len(rows) == 3763
        powers = [self.one]
        for _ in range(5):
            powers.append(multiply(powers[-1], self.U))
        objective = add((800000, self.W[31]), (-256, powers[5]),
                        (1175, powers[4]), (-500, powers[3]),
                        (-18750, powers[2]), (37500, powers[1]),
                        (-390625, self.one))
        return rows, self.row(objective)


def residual(system, objective, rows, denominator, q, h):
    assert type(denominator) is int and denominator > 0
    result = [0]*len(system.reps)
    for i, c in objective:
        result[i] = denominator*c
    constant = 0
    for matrix, multipliers, positive in ((system.E, q, False), (rows, h, True)):
        assert len({i for i, c in multipliers}) == len(multipliers)
        for i, c in multipliers:
            assert type(i) is int and type(c) is int and 0 <= i < len(matrix)
            assert not positive or c >= 0
            if not positive and i == 0:
                constant = c
            for j, v in matrix[i]:
                result[j] -= c*v
    return result, constant


def uni_mul(p, q):
    result = [F(0)]*(len(p)+len(q)-1)
    for i, c in enumerate(p):
        for j, d in enumerate(q):
            result[i+j] += c*d
    return result


def uni_eval(p, x):
    result = F(0)
    for c in reversed(p):
        result = result*x+c
    return result


def bernstein(p, left, right):
    n = len(p)-1
    power = [sum(p[k]*comb(k, j)*left**(k-j)*(right-left)**j
                 for k in range(j, n+1)) for j in range(n+1)]
    return [sum(power[j]*F(comb(k, j), comb(n, j)) for j in range(k+1))
            for k in range(n+1)]


def check_scalar(system):
    # Independently substitute the symmetric profile in the enumerated W.
    f = [F(0)]*6
    for monomial, coefficient in system.W[31].items():
        p = [F(coefficient)]
        for s in monomial:
            p = uni_mul(p, [F(0), F(1)] if s.bit_count() == 1 else [F(1, 4), F(-1, 4)])
        for i, c in enumerate(p):
            f[i] += c
    assert f == [F(v, 256) for v in (125, -60, 150, 20, -235, 256)]
    P = [F(v) for v in (-3, 15, 3, -47, 64)]
    assert [i*f[i] for i in range(1, 6)] == [F(5, 64)*v for v in P]
    derivative = [i*P[i] for i in range(1, 5)]
    assert bernstein(derivative, F(0), F(1, 2)) == [F(15), F(16), F(21, 4), F(59, 4)]
    assert bernstein(derivative, F(1, 2), F(1)) == [F(59, 4), F(97, 4), F(54), F(136)]
    assert uni_eval(P, F(0)) < 0 < uni_eval(P, F(1))
    lower = F(212300081909610514398719035096, 10**30)
    upper = lower+F(1, 10**30)
    assert uni_eval(P, lower) < 0 < uni_eval(P, upper)
    value_low = sum(c*(lower if c >= 0 else upper)**i for i, c in enumerate(f))
    value_high = sum(c*(upper if c >= 0 else lower)**i for i, c in enumerate(f))
    assert F(464246435636944303925230, 10**24) < value_low
    assert value_high < F(464246435636944303925231, 10**24)
    witness = uni_eval(f, F(2123, 10000))
    assert witness == F(742794297019116072613, 1600000000000000000000)
    assert witness < F(1857, 4000)
    # These are the five earlier pinned exact inequalities, not rederived here.
    prior = [F(4647165371, 10**10), F(941946141, 2000000000),
             F(952183273, 2000000000), F(60185179, 125000000),
             F(474747427, 10**9)]
    assert witness < min(prior)
    print('PASS scalar derivative, unique quartic root, and strict face-exclusion comparisons')
    print('PASS 0.464246435636944303925230 < F(u*) < 0.464246435636944303925231')


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--sublevel', type=Path, default=Path(__file__).with_name('pair-only-sublevel-agent14.json'))
    p.add_argument('--fixed-mean', type=Path, default=Path(__file__).with_name('pair-only-fixed-mean-agent14.json'))
    args = p.parse_args()
    system = System()
    packets = json.loads(args.sublevel.read_text())
    rows = system.sublevel()
    expected = {1: F(30566797, 50000000), -1: F(-172289959, 100000000)}
    for sign in (1, -1):
        packet = packets[str(sign)]
        denominator, q, h = packet['certificate']
        objective = tuple((i, sign*c) for i, c in system.row(system.U))
        r, constant = residual(system, objective, rows, denominator, q, h)
        bound = F(constant+sum(min(v, 0) for v in r), denominator)
        assert bound == F(*packet['bound']) == expected[sign]
        assert bound > (F(1, 2) if sign == 1 else F(-7, 4))
        print('PASS sublevel exact lower bound on', 'U' if sign == 1 else '-U', ':', bound)
    cert = json.loads(args.fixed_mean.read_text())
    rows, objective = system.fixed_mean(cert['cuts'])
    r, constant = residual(system, objective, rows, cert['den'], cert['q'], cert['h'])
    assert constant == 0 and not any(r)
    # The averaged positive term forces adjacent edge masses to agree whenever
    # all ten pair masses are positive, as established by the face reduction.
    equality_row = system.row({(3, 3): 1, (5, 5): 1, (3, 5): -2}, (3, 3, 5))
    equality_index = rows.index(equality_row)
    assert equality_index == 1456
    assert dict(cert['h'])[equality_index] > 0
    print('PASS exact conditional fixed-mean identity: 299 variables, 318 equations, 3763 inequalities')
    print('PASS every coefficient residual is exactly zero; all 58 inequality multipliers are nonnegative')
    assert len(cert['h']) == 58
    print('PASS positive x12^2*x13*(x12-x13)^2 orbit term proves the equality reduction')
    check_scalar(system)
    print('PASS new Agent14 pair-only exact-minimum companion; prior nonempty-domain bounds remain explicit premises')


if __name__ == '__main__':
    main()
