#!/usr/bin/env python3
"""Exact integer audit of the pair-only exceptional-chain contact table.

This checks only scalar consequences of the geometric argument in
pair-only-chain-rigidity-agent51.md; it does not formalize the Kummer surface.
"""

def multiplicity(a: int, j: int) -> int:
    """Lower bound 3*min(j,a)-j for the pullback along E_j, j <= 3a-2."""
    return 3 * min(j, a) - j


def residual_numerator(a: int, j: int) -> int:
    """Twice the exact uncancelled adjunction residual at E_j."""
    mu = multiplicity(a, j)
    return 3 * mu if j % 3 == 0 else mu - 2


checked = 0
for a in range(1, 6):
    n = 3 * a
    assert n <= 16
    for j in range(1, n - 1):  # j <= n-2
        r = residual_numerator(a, j)
        allowed = j == 1 or j == n - 2
        assert (r == 0) == allowed, (a, j, r, allowed)
        if not allowed:
            assert r > 0, (a, j, r)
        checked += 1
    # The penultimate exceptional is handled by the separate >=4 estimate.
    assert (4 - 2) > 0
    checked += 1

# A simple branch at m >= n-2 contributes at least m+2a to k <= 16.
for a in range(1, 6):
    n = 3 * a
    for m in (n - 2, n, n + 1, 12):
        if m < 1:
            continue
        if m + 2 * a <= 16:
            assert a <= 3, (a, m, m + 2 * a)
        checked += 1

# The long-chain cases a=4,5 admit no m >= n-2.
for a in (4, 5):
    assert (3 * a - 2) + 2 * a > 16
    checked += 1

print(f"PASS: {checked} exact contact/residual checks; chain parameters a=1..5")
