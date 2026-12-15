# Uses exact Fraction arithmetic; CI uses the repository-pinned Lean action.
from fractions import Fraction
from math import comb
from itertools import product


def is_log_concave(values):
    return all(
        values[i] * values[i] >= values[i - 1] * values[i + 1]
        for i in range(1, len(values) - 1)
    )


def weighted_maximum_distribution(weights, total):
    masses = {}
    for vector in product(*(range(total + 1) for _ in weights)):
        if sum(vector) != total:
            continue
        maximum = max(vector)
        weight = 1
        for i, value in enumerate(vector):
            weight *= weights[i][value]
        masses[maximum] = masses.get(maximum, 0) + weight
    return masses


def test_heterogeneous_log_concave_counterexamples():
    f1 = [1, 2, 3, 3, 3, 3]
    f2 = [3, 3, 3, 3, 2, 1]
    assert is_log_concave(f1)
    assert is_log_concave(f2)
    masses = weighted_maximum_distribution([f1, f2], 5)
    assert masses == {3: 18, 4: 13, 5: 10}, masses
    assert masses[4] ** 2 == 169
    assert masses[3] * masses[5] == 180
    assert masses[4] ** 2 < masses[3] * masses[5]

    g1 = [1, 2, 4, 4, 2, 1]
    g2 = [1, 2, 4, 4, 4, 4]
    ratio = [Fraction(a, b) for a, b in zip(g1, g2)]
    assert is_log_concave(g1)
    assert is_log_concave(g2)
    assert is_log_concave(ratio)
    assert all(ratio[i] >= ratio[i + 1] for i in range(len(ratio) - 1))
    second = weighted_maximum_distribution([g1, g2], 5)
    assert second == {3: 32, 4: 12, 5: 5}, second
    assert second[4] ** 2 == 144
    assert second[3] * second[5] == 160
    assert second[4] ** 2 < second[3] * second[5]

    # A pure exponential tilt gives an infinite algebraic family.
    valley_f = [1, 2, 3, 4, 4, 4]
    valley_g = [6, 5, 4, 3, 2, 1]
    assert is_log_concave(valley_f) and is_log_concave(valley_g)
    valley = weighted_maximum_distribution([valley_f, valley_g], 5)
    assert valley == {3: 25, 4: 24, 5: 25}, valley
    assert valley[4] < valley[3] and valley[4] < valley[5]

    # The strict valley persists in higher dimensions with a controlled
    # positive geometric perturbation of the extra coordinates.
    for dimension in range(3, 7):
        compositions = comb(dimension + 4, 5)
        epsilon = Fraction(1, 48 * compositions)
        geometric = [epsilon ** j for j in range(6)]
        higher = weighted_maximum_distribution(
            [valley_f, valley_g] + [geometric] * (dimension - 2), 5
        )
        assert higher[3] > higher[4] and higher[5] > higher[4], higher

    for q in range(2, 8):
        for total in range(5, 21):
            k = total // 2 + 2
            mass = lambda j: q ** j + q ** (total - j)
            a = q ** (k - 1)
            b = q ** (total - k - 1)
            assert mass(k - 1) * mass(k + 1) - mass(k) ** 2 == a * b * (q * q - 1) ** 2
            assert mass(k - 1) * mass(k + 1) > mass(k) ** 2


if __name__ == "__main__":
    test_heterogeneous_log_concave_counterexamples()
    print("PASS: exact heterogeneous-weight counterexamples")
