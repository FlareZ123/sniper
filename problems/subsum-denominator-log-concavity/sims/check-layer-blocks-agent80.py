#!/usr/bin/env python3
"""Exact finite diagnostics for bounded-layer LC; not an all-n proof."""

def polynomial(parts):
    a = [1]
    for part in parts:
        old = a
        a = old + [0] * part
        for index, value in enumerate(old):
            a[index + part] += value
    return a


def failures(a):
    return [k for k in range(1, len(a) - 1)
            if a[k] * a[k] < a[k - 1] * a[k + 1]]


def main():
    for layers in (4, 5, 6):
        cases = 0
        for n in range(2 ** (layers - 1), 81):
            a = polynomial(i for h in range(layers)
                           for i in range(1, (n >> h) + 1))
            bad = failures(a)
            assert not bad, (n, layers, bad[:5])
            cases += 1
        print(f"PASS B(n,{layers}), all coefficients, {cases} cases through n=80")
    for layers in (1, 2, 3):
        n = 3 * 2 ** (layers - 1)
        a = polynomial(i for h in range(layers)
                       for i in range(1, (n >> h) + 1))
        determinant = a[2] ** 2 - a[1] * a[3]
        assert 12 * determinant == layers ** 2 * (layers ** 2 - 13)
        assert determinant < 0
        print(f"SHARP LAYER OBSTRUCTION s={layers}: determinant={determinant}")
    a = polynomial(list(range(1, 7)) + [1] * 5)
    assert a[4:7] == [37, 49, 65]
    assert a[5] ** 2 < a[4] * a[6]
    print("Fixed-extra-ones counterexample: (1+x)^5 Q_6, index5, 49^2<37*65")
    print("No universal LC conclusion is claimed by this bounded diagnostic.")


if __name__ == "__main__":
    main()

