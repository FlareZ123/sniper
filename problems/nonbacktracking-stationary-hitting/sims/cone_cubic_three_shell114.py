"""Exact three-shell exclusion of the remaining small-cut boundary cases.

This uses the rational constants and previously proved two-shell table in
cone_cubic_two_shell114.py.  It checks only the new cases (k,n)=(3,5),
(4,8),(5,9), with 61,143,345 abstract layer profiles respectively.
All comparisons are Fraction comparisons; the three test vectors are fixed.
"""

from fractions import Fraction as F

from cone_cubic_two_shell114 import X, Y, b, d, K, s0, q0, ell, NEW

kappa = K / s0
PARAMETERS = ((F(1, 4), F(1, 16)), (F(1, 4), F(1, 8)), (F(1, 4), F(1, 10)))


def outer_cut_lower(order):
    assert 0 < order < X // 2
    for k in range(1, len(NEW)):
        if order <= NEW[k]:
            return k
    return len(NEW)


def cut_weight_lower(order):
    """The inherited indicator Schur inequality, including integer variance."""
    mean = F(order * b, X)
    theta = mean - mean.numerator // mean.denominator
    return d * order * (1 - F(order, X)) + kappa * Y * theta * (1 - theta)


def shell_upper(n, k, s, e2, t, e3):
    """Upper bounds for w1+w2 and w2+w3, using only proved inequalities."""
    m2 = 3 * s - 2 * k - 2 * e2
    m3 = 3 * t - m2 - 2 * e3
    u2 = s - 2 * ell * e2
    u3 = t - 2 * ell * e3
    a0 = cut_weight_lower(n)
    a1 = cut_weight_lower(n + k)
    a3 = cut_weight_lower(n + k + s + t)
    v2 = min(u2, k - a0 + q0 * m2, k - a0 + u3 - a3)
    v3 = min(u3, q0 * (m2 + m3), u2 - a1 + q0 * m3,
             u2 - k + q0 * (k + m3))
    return v2, v3


def test_margin(n, k, s, t, v2, v3, beta, gamma):
    alpha = (1 - 2 * beta * gamma) / (2 * (1 - beta))
    h1 = (1 - alpha) ** 2
    h2 = beta**2 - 2 * beta * gamma
    h3 = gamma**2
    assert h2 >= 0
    assert (1 - alpha)**2 - (alpha - beta)**2 + (beta - gamma)**2 - gamma**2 == 0
    energy_upper = k * h1 + v2 * h2 + v3 * h3
    norm = n + alpha**2 * k + beta**2 * s + gamma**2 * t
    mass = n + alpha * k + beta * s + gamma * t
    return d * (norm - mass**2 / X) - energy_upper


def main():
    totals = []
    parameter_counts = [0, 0, 0]
    minimum = None
    for k, n, expected in ((3, 5, 61), (4, 8, 143), (5, 9, 345)):
        count = 0
        for s in range((2 * k + 2) // 3, 2 * k + 1):
            m2_lower = outer_cut_lower(n + k + s)
            e2_upper = min(s * (s - 1) // 2, (3 * s - 2 * k - m2_lower) // 2)
            for e2 in range(e2_upper + 1):
                m2 = 3 * s - 2 * k - 2 * e2
                assert m2 > 0
                for t in range((m2 + 2) // 3, m2 + 1):
                    m3_lower = outer_cut_lower(n + k + s + t)
                    e3_upper = min(t * (t - 1) // 2, (3 * t - m2 - m3_lower) // 2)
                    for e3 in range(e3_upper + 1):
                        v2, v3 = shell_upper(n, k, s, e2, t, e3)
                        count += 1
                        for index, (beta, gamma) in enumerate(PARAMETERS):
                            margin = test_margin(n, k, s, t, v2, v3, beta, gamma)
                            if margin > 0:
                                parameter_counts[index] += 1
                                minimum = margin if minimum is None else min(minimum, margin)
                                break
                        else:
                            raise AssertionError((k, n, s, e2, t, e3))
        assert count == expected, (k, n, count)
        totals.append(count)
        print(f"cut {k}, side {n}: {count} exact cases excluded")
    assert totals == [61, 143, 345]
    assert parameter_counts == [521, 27, 1]
    assert minimum > F(18, 100000)
    print("PASS: 549 strict rational inequalities; minimum margin > 0.00018")
    print("fixed-vector usage:", parameter_counts)
    print("minimum margin:", minimum)
    print("Consequence: smaller-side bounds k=3:3, k=4:6, k=5:7.")


if __name__ == "__main__":
    main()
