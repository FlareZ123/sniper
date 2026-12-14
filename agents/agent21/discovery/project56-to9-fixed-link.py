"""Exact rank-9 fixed-link slice of the A90 rank-56 witness.

Delete the 47 consecutive triples {3i,3i+1,3i+2}, extending each by
its maximum 3i+2. The remaining 28 vertices are 141,...,168. This
computes the sum of the source's 3-scaled weights on all 9-subsets of
those 28 vertices by a prefix-state DP, with no floating point.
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
N, R, R_LOW = 169, 56, 9
assert len(PROFILE) == N + 1

fixed = {3 * i + 2 for i in range(47)}
free = set(range(141, 169))
assert len(fixed) == 47 and len(free) == 28 and fixed.isdisjoint(free)

# State: (number chosen from the 28 free vertices, total prefix count,
#         all lower-mask tests passed, at least one H-hit, allowed).
states = {(0, 0, True, False, False): 1}
for t in range(1, N + 1):
    v = t - 1
    choices = (1,) if v in fixed else ((0, 1) if v in free else (0,))
    nxt = defaultdict(int)
    p = PROFILE[t]
    for (free_count, total_count, lower_ok, hit, allowed), count in states.items():
        for take in choices:
            total2 = total_count + take
            free2 = free_count + (take if v in free else 0)
            lower2 = lower_ok and (1 - 2 * p <= 3 * total2 - t)
            hit2 = hit or (3 * total2 - t >= p)
            allowed2 = allowed or (3 * total2 > t)
            nxt[(free2, total2, lower2, hit2, allowed2)] += count
    states = nxt

all_slices = sum(c for (q, _, _, _, _), c in states.items() if q == R_LOW)
assert all_slices == comb(28, 9)
H = sum(c for (q, _, lower_ok, hit, _), c in states.items()
        if q == R_LOW and lower_ok and hit)
A = sum(c for (q, _, _, _, allowed), c in states.items()
        if q == R_LOW and allowed)
assert H <= A
scaled_objective = A + H  # weight 2 on H, 1 on A\H, 0 otherwise
U = comb(28, 9) - comb(26, 9)

assert H == 742_959
assert A == 6_216_210
assert scaled_objective == 6_959_169
assert U == 3_782_350
assert scaled_objective - 3 * U == -4_387_881

print(f"profile entries: {len(PROFILE)}")
print(f"projected 9-subsets: {all_slices}")
print(f"allowed A: {A}")
print(f"high H: {H}")
print(f"scaled projected objective: {scaled_objective}")
print(f"3*U(28,9): {3*U}")
print(f"deficit: {scaled_objective-3*U}")
