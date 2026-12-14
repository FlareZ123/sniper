#!/usr/bin/env python3
"""Exact parity-energy refinement for the cyclic order-146 target.

Run beside check_spectral_window129.py. All inequalities use Fractions.
"""

from fractions import Fraction as F
import json

from check_spectral_window129 import (
    certify, cos_interval, minimum_square_sum, moment_filter,
)

N = 146
LABELS = [0, 2, 18, 41, 87, 111]
ODD_CAP = F(526, 125)
EVEN_CAP = F(3911, 1000)


def moment_options(x, y, m, delta):
    # x is the size of the side on which degrees are measured; y is the
    # size of the occupied neighbor side, whose antipodal pairs are counted.
    lower = m+minimum_square_sum(N-x, 6*y-m)
    result = []
    for doubles in range(max(0, y-73), y//2+1):
        odd_energy = 73*(y-2*doubles)
        even_energy = y*(N-y)-odd_energy
        assert even_energy >= 0
        # Character 73 has eigenvalue zero. Its squared coefficient is
        # at least y mod 2, since it is an integer of the parity of y.
        upper = (36*y*y+EVEN_CAP**2*even_energy
                 +ODD_CAP**2*(odd_energy-y % 2))/N
        if lower >= upper:
            continue
        square_upper = (upper.numerator-1)//upper.denominator
        square_upper -= square_upper % 2
        complement_square_upper = (square_upper-m+36*(N-x)
                                   -12*(6*y-m))
        wedges = (complement_square_upper-(m-6*delta))//2
        assert wedges >= 0
        result.append({"double_pairs": doubles, "complement_wedges": wedges})
    return result


def two_sector_mixing(x, y, m, qa, qd):
    oa, od = 73*(x-2*qa), 73*(y-2*qd)
    ea, ed = x*(N-x)-oa, y*(N-y)-od
    u = ODD_CAP**2*(oa-x % 2)*(od-y % 2)
    v = EVEN_CAP**2*ea*ed
    gap = 6*x*y-N*m
    # gap <= sqrt(u)+sqrt(v) is necessary. Test its failure without
    # evaluating either square root.
    remainder = gap*gap-u-v
    return not (remainder > 0 and remainder*remainder > 4*u*v)


def main():
    base = certify(N, LABELS, ODD_CAP)
    cosines = [cos_interval(r, N) for r in range(N)]
    for j in range(2, N, 2):
        upper = F(6)
        for i in range(6):
            for k in range(i):
                upper += 2*cosines[j*(LABELS[i]-LABELS[k]) % N][1]
        assert upper < EVEN_CAP**2
    assert sum((-1)**s for s in LABELS) == 0
    result = []
    excluded = []
    for row in moment_filter(base):
        x, y, m, delta = row["x"], row["y"], row["m"], row["delta"]
        # q_A constrains the moments on the right, and conversely.
        qa_options = moment_options(y, x, m, delta)
        qd_options = moment_options(x, y, m, delta)
        pairs = []
        for a in qa_options:
            for d in qd_options:
                qa, qd = a["double_pairs"], d["double_pairs"]
                if two_sector_mixing(x, y, m, qa, qd):
                    pairs.append([qa, qd])
        short = {"delta": delta, "x": x, "y": y, "m": m}
        if not pairs:
            excluded.append(short)
            continue
        result.append({**short, "q_A_options_with_right_wedges": qa_options,
                       "q_D_options_with_left_wedges": qd_options,
                       "allowed_double_pair_counts": pairs})
    assert [(r["x"], r["y"], r["m"]) for r in excluded] == [
        (70, 77, 70), (71, 76, 70), (73, 75, 73)]
    print(json.dumps({"status": "PASS", "even_spectral_cap": str(EVEN_CAP),
        "odd_spectral_cap": str(ODD_CAP), "excluded_triples": excluded,
        "surviving_triples": result}, indent=2))


if __name__ == "__main__":
    main()
