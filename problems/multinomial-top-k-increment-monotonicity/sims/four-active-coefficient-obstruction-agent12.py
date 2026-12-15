#!/usr/bin/env python3
"""Exact four-active-label coefficient and Muirhead certificate for MO515934."""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import factorial


def compositions(total, parts, prefix=()):
    if parts == 1:
        yield prefix + (total,)
        return
    for first in range(total + 1):
        yield from compositions(total - first, parts - 1, prefix + (first,))


def top_two(values):
    ordered = sorted(values, reverse=True)
    return ordered[0] + ordered[1]


def marked_polynomial(sample_size, threshold, categories, sign):
    """Exact coefficients of the active A or B numerator."""
    n = sample_size + 1
    facts = [factorial(i) for i in range(n + 1)]
    result = {}
    for z in compositions(n, categories):
        after_increment = top_two((threshold,) + z)
        marked_count = 0
        for i in range(categories):
            if z[i] == 0:
                continue
            previous = list(z)
            previous[i] -= 1
            delta = after_increment - top_two((threshold + 1,) + tuple(previous))
            if delta == sign:
                marked_count += z[i]
        if marked_count:
            denominator = 1
            for count in z:
                denominator *= facts[count]
            multinomial = facts[n] // denominator
            numerator = multinomial * marked_count
            assert numerator % n == 0
            result[z] = numerator // n
    return result


def multiply(left, right):
    result = defaultdict(int)
    for x, a in left.items():
        for y, b in right.items():
            result[tuple(i + j for i, j in zip(x, y))] += a * b
    return dict(result)


def subtract(left, right):
    return {key: left.get(key, 0) - right.get(key, 0)
            for key in left.keys() | right.keys()}


def evaluate(poly, weights):
    powers = [[weight ** exponent for exponent in range(18)]
              for weight in weights]
    return sum(coefficient * powers[0][exponents[0]]
               * powers[1][exponents[1]] * powers[2][exponents[2]]
               * powers[3][exponents[3]]
               for exponents, coefficient in poly.items())


def direct_ab(sample_size, threshold, weights):
    """Independent state-sum evaluation of the same numerator."""
    categories = len(weights)
    facts = [factorial(i) for i in range(sample_size + 1)]
    a_value = b_value = 0
    powers = [[weight ** exponent for exponent in range(sample_size + 1)]
              for weight in weights]
    for state in compositions(sample_size, categories):
        denominator = 1
        for count in state:
            denominator *= facts[count]
        mass = facts[sample_size] // denominator
        for i, count in enumerate(state):
            mass *= powers[i][count]
        base = top_two((threshold + 1,) + state)
        for i, weight in enumerate(weights):
            after = list(state)
            after[i] += 1
            delta = top_two((threshold,) + tuple(after)) - base
            if delta == 1:
                a_value += mass * weight
            elif delta == -1:
                b_value += mass * weight
    return a_value, b_value


def orbit_size(partition):
    size = factorial(len(partition))
    for multiplicity in Counter(partition).values():
        size //= factorial(multiplicity)
    return size


def majorizes(left, right):
    left = tuple(sorted(left, reverse=True))
    right = tuple(sorted(right, reverse=True))
    return (all(sum(left[:i]) >= sum(right[:i]) for i in range(1, 5))
            and sum(left) == sum(right))


def main():
    categories, threshold, sample_size = 4, 1, 7
    a_s = marked_polynomial(sample_size, threshold, categories, 1)
    b_s = marked_polynomial(sample_size, threshold, categories, -1)
    a_next = marked_polynomial(sample_size + 1, threshold, categories, 1)
    b_next = marked_polynomial(sample_size + 1, threshold, categories, -1)
    determinant = subtract(multiply(a_next, b_s), multiply(a_s, b_next))

    target = (1, 8, 4, 4)
    assert sum(target) == 2 * sample_size + 3
    assert determinant[target] == -13440
    negative = [(exponents, value) for exponents, value in determinant.items()
                if value < 0]
    assert len(negative) == 24

    # Group coefficients by exponent partitions. The polynomial is symmetric,
    # so every monomial in a partition orbit has one common coefficient.
    grouped = {}
    for exponents, coefficient in determinant.items():
        partition = tuple(sorted(exponents, reverse=True))
        if partition in grouped:
            assert grouped[partition] == coefficient
        else:
            grouped[partition] = coefficient
    assert len(grouped) == 66
    negative_partitions = {part: coeff for part, coeff in grouped.items() if coeff < 0}
    assert negative_partitions == {
        (8, 4, 4, 1): -13440,
        (9, 4, 4, 0): -5250,
    }
    assert sum(coeff > 0 for coeff in grouped.values()) == 64
    assert grouped[(8, 5, 4, 0)] == 10682
    assert grouped[(9, 5, 3, 0)] == 11410

    # Muirhead: for sorted exponent partitions lambda majorizing mu,
    # m_lambda/|Orb(lambda)| >= m_mu/|Orb(mu)|.
    assert majorizes((8, 5, 4, 0), (8, 4, 4, 1))
    assert majorizes((9, 5, 3, 0), (9, 4, 4, 0))
    assert orbit_size((8, 5, 4, 0)) == 24
    assert orbit_size((9, 5, 3, 0)) == 24
    assert orbit_size((8, 4, 4, 1)) == 12
    assert orbit_size((9, 4, 4, 0)) == 12
    residual_mu = 10682 * 24 // 12 - 13440
    residual_nu = 11410 * 24 // 12 - 5250
    assert (residual_mu, residual_nu) == (7924, 17570)

    # Cross-check polynomial evaluation against an independent state sum.
    for weights in ((1, 1, 1, 1), (1, 2, 3, 4), (1, 1, 2, 4)):
        assert evaluate(a_s, weights) == direct_ab(sample_size, threshold, weights)[0]
        assert evaluate(b_s, weights) == direct_ab(sample_size, threshold, weights)[1]
        assert evaluate(a_next, weights) == direct_ab(sample_size + 1, threshold, weights)[0]
        assert evaluate(b_next, weights) == direct_ab(sample_size + 1, threshold, weights)[1]

    # The finite grid is only a regression check; the Muirhead comparison
    # above is the proof of nonnegativity on the whole simplex.
    minimum = None
    checked = 0
    for weights in product(range(1, 9), repeat=categories):
        value = evaluate(determinant, weights)
        assert value > 0, (weights, value)
        checked += 1
        if minimum is None or value < minimum[0]:
            minimum = (value, weights)
    assert checked == 4096
    assert minimum == (76831776, (1, 1, 1, 1))

    print("PASS: exact four-active Muirhead certificate")
    print("parameters: n=4, k=2, r=1, s=7, p0=0")
    print("homogeneous determinant degree:", 2 * sample_size + 3)
    print("nonzero monomials / exponent partitions:", len(determinant), len(grouped))
    print("negative coefficients / negative partitions:", len(negative), len(negative_partitions))
    print("negative partitions:", negative_partitions)
    print("positive Muirhead majorizers:", grouped[(8, 5, 4, 0)], grouped[(9, 5, 3, 0)])
    print("residual lower-bound coefficients:", residual_mu, residual_nu)
    print("coefficient at p1*p2^8*p3^4*p4^4:", determinant[target])
    print("positive integer grid points checked:", checked)
    print("minimum grid value and weights:", minimum)
    print("PASS: Muirhead proves the full positive-simplex determinant inequality.")


if __name__ == "__main__":
    main()
