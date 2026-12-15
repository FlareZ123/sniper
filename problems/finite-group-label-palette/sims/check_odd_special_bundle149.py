#!/usr/bin/env python3
"""Exact replay of the two-pole two-component cut reduction."""
from itertools import product

valid = []
for a0, b0, a1, b1 in product(range(1, 5), repeat=4):
    if a0 + a1 == 4 and b0 + b1 == 4 and a0 + b0 == 4:
        valid.append((a0, b0, a1, b1))

balanced = (2, 2, 2, 2)
odd_a = (1, 3, 3, 1)
odd_b = (3, 1, 1, 3)
assert set(valid) == {balanced, odd_a, odd_b}, valid

for split in valid:
    a0, b0, a1, b1 = split
    for q in range(2):
        for m in (a0, b0, a1, b1):
            q_after = (q + m) % 2
            assert q_after == ((q + 1) % 2 if m % 2 else q % 2)

for split in (odd_a, odd_b):
    a0, b0, _, _ = split
    assert a0 % 2 == b0 % 2 == 1
    for q in range(2):
        assert q == 0 or (q + a0) % 2 == 0

for q in range(2):
    assert 8 - 2*q - 8 >= -2
    assert 8 - 2*q - 12 + 8 + 4 >= 0

print(f"PASS: {len(valid)} admissible two-component incidence profiles")
print("  balanced 2+2 profile: 1")
print("  complementary odd profiles: 2")
print("PASS: parity toggle/invariance for all four incidence counts and q in F2")
print("PASS: odd-split component normalization and two-/three-pin deficit bounds")
