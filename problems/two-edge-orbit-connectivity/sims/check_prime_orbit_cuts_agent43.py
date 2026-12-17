#!/usr/bin/env python3
"""Exact low-cut orbit obstruction for sixteen prime valencies.
Uses only integer arithmetic; no graph catalogue or numerical spectra.
"""
from math import gcd, isqrt

CASES = [
    (3049, 2080, 20, 52),
    (3229, 2200, 22, 50),
    (3517, 2392, 26, 46),
    (4441, 3016, 26, 58),
    (4483, 3040, 38, 40),
    (5119, 3472, 28, 62),
    (5209, 3528, 42, 42),
    (6619, 4480, 32, 70),
    (7459, 5040, 42, 60),
    (14821, 9976, 58, 86),
    (18097, 12168, 78, 78),
    (18301, 12312, 54, 114),
    (19687, 13248, 48, 138),
    (20029, 13464, 66, 102),
    (30241, 20296, 86, 118),
    (41761, 28000, 100, 140),
]

EXPECTED_MIN_GAPS = {
    3049: (4, 1030), 3229: (4, 1096), 3517: (46, 1192),
    4441: (14, 1492), 4483: (32, 1504), 5119: (10, 1730),
    5209: (10, 1752), 6619: (26, 2236), 7459: (6, 2504),
    14821: (20, 4962), 18097: (16, 6076), 18301: (12, 6128),
    19687: (4, 6594), 20029: (50, 6702), 30241: (4, 10118),
    41761: (6, 13982),
}

def prime_by_trial_division(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))

def audit(p, cut, u, v):
    assert prime_by_trial_division(p), p
    assert p % 6 == 1
    assert 4 * cut <= 3 * (p + 1)
    assert (3 * p - 2) == (3 * u - 1) * (3 * v - 1)
    atom_order = u * v
    atom_degree = (u - 1) * (v - 1)
    assert 2 * atom_order + atom_degree == p
    assert 2 * atom_order == cut
    assert 2 * atom_degree > atom_order
    assert (u - 2) * (v - 2) > 0
    assert 2 * atom_order + (u - 2) * (v - 2) > 2 * atom_degree

    lower = (p + 3) // 3
    upper = (cut - 1) // 2
    rows = []
    for a in range(lower, upper + 1):
        if a % 2:
            continue
        r = p - 2 * a
        s = 3 * a - p - 1
        assert s > 0 and r % 2 == 1 and gcd(a, r) == 1
        assert r + 1 <= a
        allowed = [b for b in range(1, s + 1)
                   if r // gcd(r, b) <= s - 1]
        assert not allowed, (p, a, r, s, allowed)
        divisor_witnesses = [d for d in range(1, s + 1)
                             if r % d == 0 and r // d <= s - 1]
        assert not divisor_witnesses, (p, a, r, s, divisor_witnesses)
        largest_gcd = max(gcd(r, b) for b in range(1, s + 1))
        least_quotient = r // largest_gcd
        assert least_quotient > s - 1
        rows.append((a, r, s, largest_gcd, least_quotient, s - 1))

    assert rows
    assert rows[0][0] % 2 == 0 and rows[-1][0] % 2 == 0
    assert all(rows[i + 1][0] - rows[i][0] == 2 for i in range(len(rows) - 1))
    assert rows[0][2] == 4
    assert all(row[2] == 4 + 6 * i for i, row in enumerate(rows))
    return rows

def main():
    total = 0
    for p, cut, u, v in CASES:
        rows = audit(p, cut, u, v)
        total += len(rows)
        min_gap, min_a = min((q - bound, a) for a, r, s, g, q, bound in rows)
        assert (min_gap, min_a) == EXPECTED_MIN_GAPS[p]
        print(f"p={p} f(p)={cut} witness=K_{u}xK_{v} low_orders={len(rows)} min_gap={min_gap} at_a={min_a}")
        for a, r, s, g, q, bound in rows:
            print(f"  a={a} r={r} s={s} max_gcd={g} min_r_over_gcd={q} required<={bound}")
    print(f"PASS: {len(CASES)} prime degrees and {total} low-cut atom orders checked exactly.")

if __name__ == "__main__":
    main()
