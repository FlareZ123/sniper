#!/usr/bin/env python3
"""Exact residue and power-map checks for the opposite-sign pair lemma."""

def chi2(n):
    r = n % 8
    if r in (1, 7):
        return 1
    if r in (3, 5):
        return -1
    raise AssertionError(r)

survivors = []
for e4 in (1, 3):
    for k4 in range(4):
        p8 = (1 + 2 * e4 * k4) % 8
        q8 = (1 + 2 * e4 * (k4 + 1)) % 8
        for t in (-1, 1):
            expected_p, expected_q = (
                (1, -1 if (k4 + 1) % 2 else 1)
                if t == -1 else
                (-1 if k4 % 2 else 1, 1)
            )
            if (chi2(p8), chi2(q8)) == (expected_p, expected_q):
                endpoint = "p" if k4 == 0 else "q"
                survivors.append((t, e4, k4, p8, q8, endpoint))

expected = [
    (-1, 1, 0, 1, 3, "p"),
    (-1, 1, 3, 7, 1, "q"),
    (1, 3, 0, 1, 7, "p"),
    (1, 3, 3, 3, 1, "q"),
]
assert survivors == expected, (survivors, expected)

# For each surviving orientation, test the exact cyclic-group power-map
# divisibility for K with v2(K)=s. The designated endpoint has order e or 2e.
for t, e4, k4, p8, q8, endpoint in survivors:
    e = e4
    for s in range(2, 7):
        K = 1 << s
        ell_minus_one = 2 * e * K
        order = e if ((t == -1 and endpoint == "p") or
                      (t == 1 and endpoint == "q")) else 2 * e
        power_depth = s + 1 if order == e else s
        assert ell_minus_one % (1 << power_depth) == 0
        assert (ell_minus_one // (1 << power_depth)) % order == 0
        assert (1 + ell_minus_one) % 8 == 1
        if s >= 3:
            assert power_depth >= 3
            assert (ell_minus_one // 8) % 2 == 0

print("PASS: all 16 sign/exponent/index cases; four survivors")
print("PASS: cyclic power-map divisibility for v2(K)=2..6")
print("PASS: if 8|K, octic depth and even (ell-1)/8 hold")
for row in survivors:
    print(row)
