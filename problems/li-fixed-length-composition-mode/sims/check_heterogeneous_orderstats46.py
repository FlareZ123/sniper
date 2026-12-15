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


def test_heterogeneous_log_concave_counterexample():
    f1 = [1, 2, 3, 3, 3, 3]
    f2 = [3, 3, 3, 3, 2, 1]
    assert is_log_concave(f1)
    assert is_log_concave(f2)

    masses = weighted_maximum_distribution([f1, f2], 5)
    assert masses == {3: 18, 4: 13, 5: 10}, masses
    assert masses[4] ** 2 == 169
    assert masses[3] * masses[5] == 180
    assert masses[4] ** 2 < masses[3] * masses[5]


if __name__ == "__main__":
    test_heterogeneous_log_concave_counterexample()
    print("PASS: exact heterogeneous-weight counterexample; masses = {3: 18, 4: 13, 5: 10}")
