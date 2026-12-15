#!/usr/bin/env python3
"""Independent direct-sum verification of Agent 87's finite Krawtchouk base.

Unlike prime_krawtchouk87.py, this uses the binomial coefficient definition
K_j^d(i) = sum_h (-1)^h C(i,h) C(d-i,j-h), not the argument recurrence.
Pascal rows are precomputed so the exhaustive independent check stays fast.
"""
from math import comb

C = [[comb(n, k) for k in range(n + 1)] for n in range(256)]
pairs = inequalities = checks = 0
for d in range(4, 256):
    row = C[d]
    for j in range(d // 2 + 1):
        D = d - 2 * j
        if D * D < 2 * d:
            continue
        vals = []
        for i in range(d // 2 + 1):
            Ci, Cdi = C[i], C[d - i]
            lo, hi = max(0, j - (d - i)), min(i, j)
            value = 0
            for h in range(lo, hi + 1):
                term = Ci[h] * Cdi[j - h]
                value += -term if h & 1 else term
            vals.append(value)
        assert vals[2] > 0, (d, j, vals[2])
        for i in range(2, d // 2 + 1):
            assert abs(vals[i]) <= vals[2], (d, j, i, vals[i], vals[2])
            inequalities += 1
        expected = (
            row[j],
            D * row[j] // d,
            (D * D - d) * row[j] // (d * (d - 1)),
        )
        assert tuple(vals[:3]) == expected, (d, j, tuple(vals[:3]), expected)
        pairs += 1
        checks += 1

assert pairs == 14523, pairs
assert inequalities == 1232451, inequalities
print(
    f"PASS: direct binomial-sum base; {pairs} admissible (d,j) pairs, "
    f"{inequalities} inequalities, {checks} closed-form checks"
)
