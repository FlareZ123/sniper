"""Exact rank-9 fixed-link slices of the A90 rank-56 witness.

For a chosen 28-set D, partition its 141-point complement in increasing
order into 47 consecutive triples and extend by each triple's maximum.
This is the pointwise-maximal fixed-link grouping for that D. The DP below
counts the source's 3-scaled weights on every 9-subset of D exactly.
"""
from collections import defaultdict
from math import comb

# Exact profile56 from formal/Witness56.lean; index 0 is unused by p56.
PROFILE = [
    3,2,4,3,5,4,6,5,7,6,
    5,7,6,8,7,6,8,7,9,8,
    7,9,8,10,9,8,10,9,8,10,
    9,8,10,9,11,10,9,11,10,9,
    11,10,9,11,10,12,11,10,12,11,
    10,12,11,10,12,11,10,12,11,10,
    12,11,13,12,11,13,12,11,13,12,
    11,13,12,11,13,12,11,13,12,11,
    13,12,11,13,12,11,13,12,11,13,
    12,11,13,12,11,13,12,11,13,12,
    11,13,12,11,13,12,11,13,12,11,
    13,12,11,13,12,11,13,12,11,13,
    12,11,13,12,11,10,12,11,10,12,
    11,10,12,11,10,12,11,10,12,11,
    10,9,11,10,9,11,10,9,8,10,
    9,8,10,9,8,7,9,8,7,9,
    8,7,6,8,7,6,5,4,3,2,
]
N, R_LOW = 169, 9
assert len(PROFILE) == N + 1

def projected_slice(D):
    D = set(D)
    assert len(D) == 28
    complement = [v for v in range(N) if v not in D]
    assert len(complement) == 141
    # The i-th triple is complement[3i:3i+3]; its maximum is complement[3i+2].
    C = {complement[j] for j in range(2, 141, 3)}
    assert len(C) == 47 and C.isdisjoint(D)

    # State: (chosen from D, total prefix count, all lower tests passed,
    #         at least one high hit, at least one allowed-set hit).
    states = {(0, 0, True, False, False): 1}
    for t in range(1, N + 1):
        v = t - 1
        choices = (1,) if v in C else ((0, 1) if v in D else (0,))
        nxt = defaultdict(int)
        p = PROFILE[t]
        for (d_count, total_count, lower_ok, high_hit, allowed), count in states.items():
            for take in choices:
                total2 = total_count + take
                d2 = d_count + (take if v in D else 0)
                lower2 = lower_ok and (1 - 2 * p <= 3 * total2 - t)
                high2 = high_hit or (3 * total2 - t >= p)
                allowed2 = allowed or (3 * total2 > t)
                nxt[(d2, total2, lower2, high2, allowed2)] += count
        states = nxt

    all_slices = sum(c for (q, _, _, _, _), c in states.items() if q == R_LOW)
    assert all_slices == comb(28, 9)
    H = sum(c for (q, _, lower_ok, high_hit, _), c in states.items()
            if q == R_LOW and lower_ok and high_hit)
    A = sum(c for (q, _, _, _, allowed), c in states.items()
            if q == R_LOW and allowed)
    assert H <= A
    scaled_objective = A + H  # weight 2 on H, 1 on A\\H, 0 otherwise
    U = comb(28, 9) - comb(26, 9)
    return all_slices, A, H, scaled_objective, 3 * U, sorted(C)

# Two extreme 28-sets; these are exact slices, not an optimization over D.
for name, D in (("first28", range(28)), ("last28", range(141, 169))):
    total, A, H, objective, target, C = projected_slice(D)
    print(name)
    print("  projected sets:", total)
    print("  A:", A, "H:", H)
    print("  scaled objective:", objective)
    print("  3*U(28,9):", target)
    print("  deficit:", objective - target)

    if name == "first28":
        assert (A, H, objective, target) == (6_216_210, 3_360_898, 9_577_108, 11_347_050)
        assert objective - target == -1_769_942
    else:
        assert (A, H, objective, target) == (6_216_210, 742_959, 6_959_169, 11_347_050)
        assert objective - target == -4_387_881
