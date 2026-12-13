#!/usr/bin/env python3
"""Exact counts and finite tests for Kim--Park Conjecture 4.2.

For fixed m, write Z_i(x) for the cycle index of S_i evaluated at
F_m(x), F_m(x^2), ... . The complete-homogeneous cycle-index recurrence is

    i Z_i(x) = sum_{j=1}^i F_m(x^j) Z_{i-j}(x),   Z_0(x)=1.

Then T_m(x)=x Z_m(x). The forest series is the Euler transform

    F_m(x) = exp(sum_{k>=1} T_m(x^k)/k),

whose coefficient recurrence is

    n f_n = sum_{j=1}^n (sum_{d|j} d t_d) f_{n-j}.

All arithmetic is exact integer arithmetic. No floating-point decisions occur.
"""
from fractions import Fraction


def exact_counts(m, maximum_n):
    """Return F[n]=f_n^(m), T[n]=t_n^(m), 0<=n<=maximum_n."""
    forest = [0] * (maximum_n + 1)
    tree = [0] * (maximum_n + 1)
    forest[0] = 1

    # Z[i][d] is [x^d] Z(S_i; F(x), F(x^2), ...).
    # Only degrees < maximum_n are needed for T through maximum_n.
    cycle_index = [[0] * maximum_n for _ in range(m + 1)]
    cycle_index[0][0] = 1

    for n in range(1, maximum_n + 1):
        degree = n - 1
        # Compute the new x^degree coefficient in Z_1,...,Z_m.
        # The recurrence is triangular in i, since Z_{i-j} has smaller index.
        for i in range(1, m + 1):
            total = 0
            for cycle_length in range(1, i + 1):
                for k in range(degree // cycle_length + 1):
                    total += (
                        forest[k]
                        * cycle_index[i - cycle_length][degree - cycle_length * k]
                    )
            assert total % i == 0, (m, n, i, total)
            cycle_index[i][degree] = total // i

        tree[n] = cycle_index[m][degree]

        # Euler-transform recurrence for f_n.
        total = 0
        for j in range(1, n + 1):
            divisor_sum = sum(
                d * tree[d] for d in range(1, j + 1) if j % d == 0
            )
            total += divisor_sum * forest[n - j]
        assert total % n == 0, (m, n, total)
        forest[n] = total // n

    return forest, tree


def verify(maximum_n=120):
    data = {m: exact_counts(m, maximum_n) for m in range(2, maximum_n + 1)}

    for m in range(3, maximum_n + 1):
        forest, tree = data[m]
        for n in range(1, maximum_n + 1):
            assert tree[n] < 3 * forest[n - 1], ("upper", m, n)
            if n >= 12:
                assert 2 * forest[n - 1] < tree[n], ("lower", m, n)

        ratios = [None] + [Fraction(tree[n], forest[n - 1]) for n in range(1, maximum_n + 1)]
        assert all(
            ratios[n] <= ratios[n + 1] for n in range(12, maximum_n)
        ), ("order-monotonicity", m)

    for n in range(2, maximum_n + 1):
        ratios = [
            Fraction(data[m][1][n], data[m][0][n - 1])
            for m in range(2, n)
        ]
        assert all(
            ratios[i] <= ratios[i + 1] for i in range(len(ratios) - 1)
        ), ("colour-monotonicity", n)

    # Check the first published m=3 coefficients against the paper.
    f3, t3 = data[3]
    assert f3[:10] == [1, 1, 2, 5, 14, 41, 129, 421, 1418, 4891]
    assert t3[1:10] == [1, 1, 3, 8, 24, 73, 241, 801, 2760]
    assert t3[12] == 123998 and f3[11] == 61403

    print(
        f"PASS: bounds for 3<=m<={maximum_n}, 1<=n<={maximum_n} "
        f"(lower bound n>=12); order-monotonicity for m<=N, n=12..N; "
        f"colour-monotonicity for n=2..N, m=2..n-1, N={maximum_n}."
    )
    for m in sorted(set([3, 4, 5, 10, 20, maximum_n - 1, maximum_n])):
        forest, tree = data[m]
        r12 = Fraction(tree[12], forest[11])
        rN = Fraction(tree[maximum_n], forest[maximum_n - 1])
        print(f"m={m}: R_12={float(r12):.10f}, R_N={float(rN):.10f}")
    print(
        "first lower-bound case: "
        f"t_12^(3)={t3[12]}, f_11^(3)={f3[11]}, "
        f"margin={t3[12] - 2 * f3[11]}"
    )


if __name__ == "__main__":
    verify()
