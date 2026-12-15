#!/usr/bin/env python3
"""Exact arithmetic replay of the f(3049)=2080 low-cut obstruction."""
from math import gcd, isqrt

P = 3049
K = 2080
U, V = 20, 52

def is_prime_by_trial_division(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

assert is_prime_by_trial_division(P)
assert P % 6 == 1
assert 4 * K <= 3 * (P + 1)
assert (3 * P - 2) == (3 * U - 1) * (3 * V - 1)
assert 2 * U * V + (U - 1) * (V - 1) == P
assert 2 * U * V == K
assert 2 * (U - 1) * (V - 1) > U * V

rows = []
for a in range((P + 3) // 3, (K - 1) // 2 + 1):
    if a % 2:
        continue
    r = P - 2 * a
    s = 3 * a - P - 1
    assert a % 2 == 0 and r % 2 == 1 and gcd(a, r) == 1
    assert s > 0 and r + 1 <= a
    allowed = [b for b in range(1, s + 1)
               if r // gcd(r, b) <= s - 1]
    assert not allowed, (a, r, s, allowed)
    largest_gcd = max(gcd(r, b) for b in range(1, s + 1))
    least_quotient = r // largest_gcd
    assert least_quotient > s - 1
    rows.append((a, r, s, largest_gcd, least_quotient, s - 1))

expected_a = list(range(1018, 1040, 2))
assert [row[0] for row in rows] == expected_a
assert len(rows) == 11
print("a,r,s,max_gcd,min(r/gcd),s-1")
for row in rows:
    print(",".join(map(str, row)))
print(f"PASS: {len(rows)} low-cut atom orders excluded; witness degree={P}, cut={K}.")
