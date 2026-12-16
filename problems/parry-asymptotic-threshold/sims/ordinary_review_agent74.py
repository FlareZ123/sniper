"""Independent exact finite-to-infinite certificate for the ordinary threshold.

A_n is evaluated by the separated-subset binomial formula, not by the
author's length recurrence. All comparisons are integer or Fraction exact.
The universal m>=50 argument and residue tails are proved in the review.
"""
from fractions import Fraction as Q
from math import comb
import json


def length(m, n):
    # k selected positions in [n], consecutive gaps at least m.
    return sum(comb(n - (m - 1) * (k - 1), k)
               for k in range((n + m - 1) // m + 1))


def extra(m, n):
    return sum(length(m, n - j * (m - 1))
               for j in range(1, n // (m - 1) + 1))


def first_block(m):
    a = 1
    while a * (a + 1) < 2 * m:
        a += 1
    return a, Q(2 * a, 2 * m + a * (a - 1))


def verify():
    rows = []
    small = {6: (Q(1851, 4639), 36, 45),
             7: (Q(32, 93), 26, 28),
             8: (Q(59, 194), 30, 32),
             9: (Q(37, 134), 22, 26),
             10: (Q(46, 181), 25, 28)}
    for m in range(6, 50):
        if m in small:
            c, peak, start = small[m]
        else:
            a, c = first_block(m)
            peak = m - 2 + a
            start = {11: 30, 12: 31}.get(m, 2 * (m - 1))
        stop = start + m - 1
        A = [length(m, n) for n in range(stop + 1)]
        S = [extra(m, n) for n in range(stop + 1)]
        # Verify the recurrences independently on every needed finite row.
        for n in range(m, stop + 1):
            assert A[n] == A[n - 1] + A[n - m]
            assert S[n] - S[n - 1] - S[n - m] == 1 + (n % (m - 1) == 0)
        p, q = c.numerator, c.denominator
        D = [p * a - q * s for a, s in zip(A, S)]
        assert min(D) >= 0 and D[peak] == 0
        assert min(D[start:]) >= 2 * q
        # These m values are an inductive tail certificate, not a scan cutoff.
        if m <= 10:
            y = 1 + c
            assert y ** (-((m - 1) // 2)) + y ** (-(m - 1)) > c
        rows.append(dict(m=m, excess=str(c), peak=peak,
                         tail_start=start, tail_end=stop,
                         minimum_scaled_slack=min(D[start:]), denominator=q))

    low = []
    for m, stop, x in [(4, 49, Q(138027756, 100000000)),
                       (5, 19, Q(13247, 10000))]:
        assert x ** (m - 1) * (x - 1) < 1
        values = [Q(extra(m, n), length(m, n)) for n in range(stop + 1)]
        assert max(values) < (x - 1) / (2 - x)
        low.append(dict(m=m, last_finite_index=stop,
                        exact_max=str(max(values)),
                        maximizing_indices=[n for n, v in enumerate(values) if v == max(values)]))
    assert 4 * Q(24, 25) ** 50 < 1
    assert 2 * Q(9, 10) ** 20 < Q(1, 3)
    # Rational endpoint ingredients of the analytic residue estimates.
    assert Q(69, 50) ** 3 * (Q(69, 50) - 1) < 1 < Q(7, 5) ** 3 * (Q(7, 5) - 1)
    assert Q(4, 5) ** 3 * (Q(4, 5) + 1) < 1 < Q(9, 10) ** 3 * (Q(9, 10) + 1)
    assert Q(69, 50) * Q(4, 5) > Q(25, 24) ** 2
    assert Q(13, 10) ** 3 - Q(13, 10) - 1 < 0 < Q(7, 5) ** 3 - Q(7, 5) - 1
    assert Q(13, 10) > Q(10, 9) ** 2
    return dict(status="PASS", finite_maximum_orders=len(rows),
                exact_rows=rows, small_equalities=low,
                proof_boundary="Recurrence induction certifies every later index; m>=50 is analytic.")


if __name__ == "__main__":
    print(json.dumps(verify(), indent=2))
