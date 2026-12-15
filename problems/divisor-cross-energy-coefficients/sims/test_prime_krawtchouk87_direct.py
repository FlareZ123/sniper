#!/usr/bin/env python3
"""Independent direct-sum verification of Agent 87's finite Krawtchouk base.

Unlike prime_krawtchouk87.py, this uses the binomial coefficient definition
K_j^d(i) = sum_h (-1)^h C(i,h) C(d-i,j-h), not the argument recurrence.
All arithmetic is integral and every admissible (d,j,i) is checked.
"""
from math import comb

pairs = inequalities = recurrence_checks = 0
for d in range(4, 256):
    for j in range(d // 2 + 1):
        D = d - 2 * j
        if D * D < 2 * d:
            continue
        vals = []
        for i in range(d // 2 + 1):
            value = sum(
                (-1 if h & 1 else 1) * comb(i, h) * comb(d - i, j - h)
                for h in range(max(0, j - (d - i)), min(i, j) + 1)
            )
            vals.append(value)
        assert vals[2] > 0, (d, j, vals[2])
        for i in range(2, d // 2 + 1):
            assert abs(vals[i]) <= vals[2], (d, j, i, vals[i], vals[2])
            inequalities += 1
        # Independently verify the three closed-form values used in the proof.
        expected = (
            comb(d, j),
            D * comb(d, j) // d,
            (D * D - d) * comb(d, j) // (d * (d - 1)),
        )
        assert tuple(vals[:3]) == expected, (d, j, tuple(vals[:3]), expected)
        recurrence_checks += 1
        pairs += 1

assert pairs == 14523, pairs
assert inequalities == 1232451, inequalities
print(
    f"PASS: direct binomial-sum base; {pairs} admissible (d,j) pairs, "
    f"{inequalities} inequalities, {recurrence_checks} closed-form checks"
)
