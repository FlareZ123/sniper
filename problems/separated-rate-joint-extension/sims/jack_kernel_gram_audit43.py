"""Basis-independent exact torus checks; no Jack hook products are used.

The reproducing-kernel constant is computed from the Gram matrix of ordinary
monomial symmetric functions. Two-variable rational-theta moments come from
the elementary circular beta integral. Integer-theta higher-dimensional
moments come from a Laurent-polynomial Vandermonde density.
"""

from fractions import Fraction as F
from itertools import permutations
from math import factorial
import json


def partitions(n, top, slots):
    if slots == 0:
        if n == 0:
            yield ()
        return
    for head in range(min(n, top), -1, -1):
        for tail in partitions(n - head, head, slots - 1):
            yield (head,) + tail


def solve(matrix, rhs):
    a = [list(row) + [entry] for row, entry in zip(matrix, rhs)]
    n = len(a)
    for j in range(n):
        # Gram matrices are positive definite; every Schur-complement pivot >0.
        pivot = a[j][j]
        assert pivot > 0
        a[j] = [x / pivot for x in a[j]]
        for i in range(n):
            if i != j:
                ratio = a[i][j]
                a[i] = [u - ratio * v for u, v in zip(a[i], a[j])]
    return [row[-1] for row in a]


def reproducing_kernel(d, n, moment):
    orbits = [sorted(set(permutations(p))) for p in partitions(n, n, d)]
    gram = [[sum((moment(tuple(y - x for x, y in zip(a, b)))
                  for a in left for b in right), F(0))
             for right in orbits] for left in orbits]
    evaluation = [F(len(orbit)) for orbit in orbits]
    coefficients = solve(gram, evaluation)
    return sum((a * b for a, b in zip(evaluation, coefficients)), F(0))


def rising(a, n):
    result = F(1)
    for k in range(n):
        result *= a + k
    return result


def circular_two_moments(theta, maximum):
    values = [F(1)]
    for k in range(maximum):
        values.append(-values[-1] * (theta - k) / (theta + k + 1))

    def moment(powers):
        assert len(powers) == 2 and sum(powers) == 0
        return values[abs(powers[0])]
    return moment


def vandermonde_laurent(d, theta):
    zero = (0,) * d
    weights = {zero: 1}
    for i in range(d):
        for j in range(i + 1, d):
            plus = tuple((1 if k == i else -1 if k == j else 0)
                         for k in range(d))
            minus = tuple(-x for x in plus)
            for _ in range(theta):
                result = {}
                for power, weight in weights.items():
                    for shift, coefficient in [(zero, 2), (plus, -1), (minus, -1)]:
                        exponent = tuple(a + b for a, b in zip(power, shift))
                        result[exponent] = result.get(exponent, 0) + weight * coefficient
                weights = {p: w for p, w in result.items() if w}
    normalizer = weights[zero]
    assert normalizer > 0

    def moment(powers):
        return F(weights.get(powers, 0), normalizer)
    return moment, normalizer


def main():
    rational_parameters = [F(1, 3), F(1, 2), F(1), F(3, 2), F(2), F(3), F(4)]
    two_cases = 0
    for theta in rational_parameters:
        for n in range(15):
            actual = reproducing_kernel(2, n, circular_two_moments(theta, n))
            gamma = 2 + 2 * theta
            assert actual == rising(gamma, n) / factorial(n)
            two_cases += 1

    higher_cases, normalizers = 0, {}
    for d, theta in [(3, 1), (3, 2), (3, 3), (4, 1), (4, 2)]:
        moment, normalizer = vandermonde_laurent(d, theta)
        normalizers[f"d{d}_theta{theta}"] = normalizer
        for n in range(7):
            actual = reproducing_kernel(d, n, moment)
            gamma = d + theta * d * (d - 1)
            assert actual == rising(gamma, n) / factorial(n)
            higher_cases += 1

    schur_orbits = 0
    for n in range(101):
        best = F(0)
        for k in range(n // 2 + 1):
            target = [F(0)] * (n + 1)
            target[k] = target[n - k] = F(1)
            evaluation = sum(target)
            remainder = target[:]
            weighted = F(0)
            for ell in range(n // 2 + 1):
                coefficient = remainder[ell]
                weighted += abs(coefficient) * (n - 2 * ell + 1)
                for j in range(ell, n - ell + 1):
                    remainder[j] -= coefficient
            assert not any(remainder)
            ratio = weighted / evaluation
            assert ratio <= max(1, n)
            if n >= 2:
                assert (ratio == n) == (k == 0)
            best = max(best, ratio)
            schur_orbits += 1
        assert best == max(1, n)
    print(json.dumps({
        "status": "PASS",
        "method": "ordinary symmetric-monomial Gram inverse; no Jack hook formulas",
        "two_variable_rational_theta_kernel_cases": two_cases,
        "rational_theta": [str(t) for t in rational_parameters],
        "higher_dimensional_integer_theta_kernel_cases": higher_cases,
        "direct_laurent_normalizers": normalizers,
        "schur_degrees": [0, 100],
        "schur_monomial_orbits": schur_orbits,
        "schur_optimal_factor": "max(1,N), unique maximizing orbit for N>=2",
    }, indent=2))


if __name__ == "__main__":
    main()
