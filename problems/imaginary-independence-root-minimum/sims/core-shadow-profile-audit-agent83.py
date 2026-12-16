#!/usr/bin/env python3
"""Audit the Agent23 (25,12) relaxation witness against Zykov rows and Agent83 cut."""
from importlib.util import module_from_spec, spec_from_file_location
from math import comb
from pathlib import Path

src = Path(__file__).with_name("core-intersection-profile-separation-agent23.py")
spec = spec_from_file_location("agent23_profile", src)
agent23 = module_from_spec(spec)
spec.loader.exec_module(agent23)
C = lambda n, k: comb(n, k) if 0 <= k <= n else 0


def turan(n, omega, j):
    if j == 0:
        return 1
    if n < j or omega < j or omega <= 0:
        return 0
    parts_count = min(n, omega)
    small, large_count = divmod(n, parts_count)
    parts = [small + 1] * large_count + [small] * (parts_count - large_count)
    dp = [0] * (j + 1)
    dp[0] = 1
    for x in parts:
        for z in range(j, 0, -1):
            dp[z] += x * dp[z - 1]
    return dp[j]


data = {
    (1, 9): 13, (2, 6): 18, (2, 7): 60, (3, 3): 6, (3, 4): 182,
    (3, 5): 54, (3, 6): 44, (4, 2): 16, (4, 4): 591, (4, 6): 108,
    (5, 0): 29, (5, 4): 1064, (5, 6): 194, (6, 0): 218, (6, 1): 14,
    (6, 3): 613, (6, 4): 613, (6, 6): 258, (7, 0): 1624, (7, 5): 92,
    (8, 0): 1224, (8, 1): 1, (8, 4): 62, (9, 0): 682, (9, 1): 1,
    (9, 3): 32, (10, 0): 273, (10, 1): 13, (11, 0): 78, (12, 0): 13,
}

n, r = 25, 12
m = n - r
sk, A, b = agent23.base_system(n, r)
x = [data.get(key, 0) for key in sk]
assert len(b) == 335 and len(x) == len(sk)
assert all(v >= 0 for v in x)
assert all(sum(a * v for a, v in zip(row, x)) <= rhs for row, rhs in zip(A, b))

# All 144 composition-sensitive Zykov rows: t=1..12, q=1..12.
checked = 0
for t in range(1, r + 1):
    for q in range(1, r + 1):
        lhs = sum(C(j, q) * v for (ss, j), v in data.items() if ss == t and j >= q)
        rhs = C(r, q) * turan(m, r - q, t)
        assert lhs <= rhs, (t, q, lhs, rhs)
        checked += 1


def profile(s, k=0):
    return sum(v for (ss, j), v in data.items() if ss == s and j >= k)


bad7 = profile(7, 0) - profile(7, 1)
bad5 = profile(5, 0) - profile(5, 4)
multiplicity = 3
extension = turan(m - 5, r - 5, 2)
assert (bad7, bad5, extension) == (1624, 29, 27)
violation = multiplicity * bad7 - extension * bad5
assert violation == 4089
print(f"PASS: {len(b)} base rows and {checked} composition-sensitive Zykov rows")
print(f"new combined cut: 3*{bad7} <= 27*{bad5}; violation={violation}")
print("The witness is a profile relaxation point, not a graph.")
