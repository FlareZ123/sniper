#!/usr/bin/env python3
"""Exact autocorrelation-transport spectral reduction at order 149.

The displayed duals were discovered by LP, but no LP solver or floating
point is used here. Every asserted majorant is checked with Fractions.
"""

from fractions import Fraction as F
from itertools import product
import json

from check_spectral_window129 import (
    certify, cos_interval, minimum_square_sum, moment_filter,
)

N = 149
LABELS = [0, 1, 3, 9, 36, 104]
DEN = 1_000_000
DUALS = [
    {"alpha": 13181000,
     "single": [[58, 22049], [64, 1159519]],
     "triple": [[[7, 16, 23], 344092], [[13, 16, 29], 416258],
                [[14, 17, 31], 98478], [[16, 16, 32], 222745],
                [[21, 64, 64], 61136], [[22, 28, 50], 405473],
                [[22, 61, 66], 951070], [[22, 63, 64], 352385],
                [[24, 61, 64], 171223]]},
    {"alpha": 13207800,
     "single": [[58, 146879], [64, 1096106]],
     "triple": [[[7, 16, 23], 241954], [[13, 16, 29], 377066],
                [[14, 17, 31], 226615], [[16, 16, 32], 244722],
                [[20, 20, 40], 126749], [[22, 28, 50], 233705],
                [[22, 61, 66], 853573], [[22, 63, 64], 407866],
                [[24, 61, 64], 246893]]},
    {"alpha": 13290800,
     "single": [[22, 125079], [58, 357745], [61, 66192], [64, 951026]],
     "triple": [[[13, 16, 29], 243036], [[14, 17, 31], 443044],
                [[16, 16, 32], 334158], [[20, 20, 40], 360214],
                [[22, 61, 66], 583384], [[22, 63, 64], 372449],
                [[24, 61, 64], 392431]]},
]


def expand_dual(dual):
    result = {}
    for h, beta in dual["single"]:
        result[h] = result.get(h, 0)+beta
    for shifts, gamma in dual["triple"]:
        for h in shifts:
            result[h] = result.get(h, 0)+gamma
    return result


def verify_duals():
    differences = [(s-t) % N for s in LABELS for t in LABELS if s != t]
    assert len(differences) == len(set(differences)) == 30
    cosine = [cos_interval(r, N) for r in range(N)]
    for dual in DUALS:
        assert all(beta > 0 for h, beta in dual["single"])
        for shifts, gamma in dual["triple"]:
            assert gamma > 0
            assert any(sum(s*h for s, h in zip(signs, shifts)) % N == 0
                       for signs in product([-1, 1], repeat=3))
        beta = expand_dual(dual)
        for j in range(1, N):
            square_upper = F(6)
            for i in range(6):
                for k in range(i):
                    square_upper += 2*cosine[j*(LABELS[i]-LABELS[k]) % N][1]
            lhs = square_upper+sum(F(b, DEN)*cosine[j*h % N][1]
                                   for h, b in beta.items())
            assert lhs < F(dual["alpha"], DEN), (dual, j)


def linear_block_bound(full, empty):
    if full == 0:
        return True
    return empty >= 4 and 4*full <= empty*((empty-1)//3)


def correlation_lower_bounds(x, y):
    feasible = []
    for qa in range(max(0, 2*x-N), x+1):
        ea = N-2*x+qa
        for qd in range(max(0, 2*y-N), y+1):
            ed = N-2*y+qd
            if linear_block_bound(qd, ea) and linear_block_bound(qa, ed):
                feasible.append((qa, qd))
    assert feasible
    return min(a for a, d in feasible), min(d for a, d in feasible)


def moment_upper(cardinality, correlation_lower, dual):
    d, lower = cardinality, correlation_lower
    alpha = F(dual["alpha"], DEN)
    beta_sum = F(sum(b for h, b in dual["single"]), DEN)
    gamma_sum = F(sum(g for hs, g in dual["triple"]), DEN)
    return (36*d*d+alpha*d*(N-d)+beta_sum*(d*d-N*lower)
            +gamma_sum*(3*d*d-N*(3*d-N)))/N


def monotone_cut(x, y, m, delta, dual):
    # 2W+sum_h beta_h Q_D(h) < RHS, scaled to integers.
    expanded = expand_dual(dual)
    rhs = (36*DEN*y*y+dual["alpha"]*y*(N-y)
           +sum(expanded.values())*y*y
           -N*DEN*(36*(N-x)-10*m+66*delta))
    return {"wedge_coefficient": 2*N*DEN,
            "correlation_coefficients": [[h, N*b] for h, b in sorted(expanded.items())],
            "integer_upper": rhs-1}


def main():
    base = certify(N, LABELS, F(4261, 1000))
    original = [r for r in moment_filter(base) if r["delta"] == 1]
    verify_duals()
    lowers = {x: correlation_lower_bounds(x, 150-x) for x in range(70, 76)}
    assert lowers == {70: (10, 24), 71: (11, 22), 72: (11, 20),
                      73: (13, 18), 74: (15, 18), 75: (17, 17)}
    survivors = []
    windows = []
    for row in original:
        x, y, m = row["x"], row["y"], row["m"]
        la, ld = lowers[x]
        upper_d = min(moment_upper(y, ld, d) for d in DUALS)
        upper_a = min(moment_upper(x, la, d) for d in DUALS)
        if (m+minimum_square_sum(N-x, 6*y-m) >= upper_d or
            m+minimum_square_sum(N-y, 6*x-m) >= upper_a):
            continue
        budgets = []
        for a, d, upper in [(x, y, upper_d), (y, x, upper_a)]:
            square_upper = (upper.numerator-1)//upper.denominator
            square_upper -= square_upper % 2
            complement_square_upper = square_upper-m+36*(N-a)-12*(6*d-m)
            budgets.append((complement_square_upper-(m-6))//2)
        survivors.append({"x": x, "y": y, "m": m,
            "complement_edges": m-6, "complement_wedges": budgets,
            "strict_moment_upper_left": str(upper_d),
            "strict_moment_upper_right": str(upper_a),
            "left_monotone_cuts": [monotone_cut(x, y, m, 1, d) for d in DUALS],
            "right_monotone_cuts": [monotone_cut(y, x, m, 1, d) for d in DUALS]})
    assert len(survivors) == 1
    assert (survivors[0]["x"], survivors[0]["y"], survivors[0]["m"]) == (75, 75, 75)
    assert survivors[0]["complement_wedges"] == [3, 3]
    for x, (la, ld) in lowers.items():
        y = 150-x
        windows.append({"x": x, "y": y, "q_A_lower": la, "q_D_lower": ld,
            "strict_moment_upper_left": str(min(moment_upper(y, ld, d) for d in DUALS)),
            "strict_moment_upper_right": str(min(moment_upper(x, la, d) for d in DUALS))})
    print(json.dumps({"status": "PASS", "N": N, "labels": LABELS,
        "dual_denominator": DEN, "duals": DUALS,
        "correlation_and_moment_windows": windows,
        "surplus_one_survivors": survivors}, indent=2))


if __name__ == "__main__":
    main()
